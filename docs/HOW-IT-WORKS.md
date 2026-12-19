# 工作原理（不含源码）

> 本仓库不公开源码、补丁脚本或构建流程。本文只做架构层面的说明，帮助使用者理解「为什么 Mali 上能开 Aero」以及出了问题该看哪里。

## 原版 AtlasVM 的渲染链路

```
Windows 7 guest
   │  Direct3D 9 / 10 / 11（Aero / DWM / 程序）
   ▼
AtlasVM 的假显卡 nvidia-gtx-1060（PCI 10de:1c03，vgamem_mb=128，dxvk=on）
   │  DXVK 把 D3D 调用翻译成 Vulkan
   ▼
Vulkan Loader（QEMU 进程内，glibc）
   │  VK_ICD_FILENAMES → icd/turnip.json
   ▼
Turnip（libvulkan_freedreno.so）── /dev/kgsl-3d0 ── Adreno GPU
```

- CPU 由 QEMU TCG 解释/编译执行 x86_64 指令（`-accel tcg,thread=multi,split-wx=off`），与 GPU 无关；
- 显示不是通过 VNC/SPICE，而是 QEMU 的 **D-Bus Display**（`-display dbus,addr=...,audiodev=audio0`）：应用里的 `QemuDbusClient` 连接到 QEMU 的会话 D-Bus，通过 `org.qemu.Display1.Listener` 的 `Scanout/Update` 方法把帧缓冲拉到 Java 层，再画到应用界面上；
- 音频通过同一条 D-Bus 的 `org.qemu.Display1.AudioOutListener` 推给应用内的 `QemuAudioPlayer` → `AudioTrack`，QEMU 侧是 `-audiodev dbus,...` 与 `intel-hda`/`hda-output`；
- 键鼠/文本输入由应用的输入分发转换为 QEMU 的键鼠事件，guest 侧是 `usb-kbd` 与 `usb-tablet`；
- 网络为 `-netdev user`（QEMU slirp）+ `e1000` 虚拟网卡，DNS 来自运行时自带的 `resolv.conf`；
- 运行时整体是一个内置的压缩包（glibc 版 QEMU、qemu-launcher、dbus-daemon-android、库、固件、DXVK、Turnip 等），由应用在首次部署时解压到自己的私有目录，以 root 运行。

## Mali 二改做了什么

只动了 GPU 这一层：

```
Vulkan Loader
   │  VK_ICD_FILENAMES → icd/panvk_shim.json
   ▼
panvk 兼容 shim（libvulkan_panvk_shim.so）
   ├─ 补齐/放宽 DXVK 向物理设备查询的 feature 应答
   ├─ 在 vkCreateDevice 时过滤 DXVK 请求的扩展，只保留 panvk 支持的子集
   └─ 转发到真正的驱动
   ▼
panvk-kbase（libvulkan_panfrost_kbase.so，Mesa panvk 的 kbase 后端）
   │  /dev/mali0（Mali kbase ioctl）
   ▼
Mali GPU（当前 panvk-kbase 驱动支持 CSF v10 的 Mali-G610 / G710；实测 Mali-G610 MC6）
```

同时：

- 启动脚本把 Vulkan ICD 环境变量指向 `panvk_shim.json`，并把 shim 仅预加载给 QEMU 进程（不污染 `dbus-daemon-android` 等 Android 组件）；
- 绕过了应用对「APK 内置运行时压缩包」的哈希校验（因为运行时里加入了 panvk 相关文件），其余运行时文件保持原版；
- 应用 UI、显示/音频/输入/网络逻辑、默认启动参数、配置与镜像管理全部保持原版，未做修改。

## guest 侧：为什么 Windows 7 能认出 GTX 1060 并开 Aero

- AtlasVM 的假显卡在 PCI 配置空间里枚举为 NVIDIA 设备（`10de:1c03`），内置 VBIOS 与寄存器模型兼容 VMware SVGA 3D（但原版 VMware 驱动只匹配 `15ad:0405`）；
- 社区改版 VM3D 驱动把 NVIDIA（以及 AMD）假卡 ID 加进 INF，让 Windows 7 愿意加载该驱动；
- 驱动加载后，Windows 7 的 DWM/Aero 使用 Direct3D 9 进行桌面合成；调用进入 DXVK → Vulkan → panvk-kbase → Mali，于是 Aero 玻璃效果在 Mali 上生效；
- 实测日志中 `[shim] preload vkCreateDevice: asked 48 kept 34 -> 0` 表示 DXVK 请求的 48 个设备扩展经 shim 过滤为 34 个 panvk 支持的扩展后，Vulkan 设备创建成功（`vkCreateDevice -> 0`）。

## 与 Adreno 原版路线的差异

| 环节 | 原版 AtlasVM（Adreno） | AtlasVM-Mali |
|---|---|---|
| Vulkan ICD | `icd/turnip.json`（Turnip/freedreno） | `icd/panvk_shim.json`（panvk-kbase + shim） |
| 内核设备 | `/dev/kgsl-3d0` | `/dev/mali0`（kbase） |
| 其余（UI/显示/音频/输入/网络/CPU 模拟） | 原版 | **相同，未改动** |

## 日志与排查位置

- 虚拟机运行日志（root）：`/data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/qemu.log`
  - panvk/shim 相关行：`[shim] ...`、`MESA: warning: kbase: ...`；
  - QEMU 报错也在这里。
- D-Bus 守护日志：`/data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/dbus.log`
- 应用日志（logcat）：`adb logcat | grep -E 'AtlasVM|QemuDbusClient'`
- 运行时目录：`/data/user/0/com.luo.atlasvm.qemudbus/files/qemu/`（含 `icd/`、`lib/`、`qemu-system-x86_64` 等）
- 会话配置：`/data/user/0/com.luo.atlasvm.qemudbus/files/vm-setup.properties`、`qemu-start-args.conf`（由应用写入；一般不需要手动改）
