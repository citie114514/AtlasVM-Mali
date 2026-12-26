# AtlasVM-Mali

> **在原版 AtlasVM 上只替换底层 GPU 后端，让 Mali GPU 手机跑出 Windows 7 Aero。**

<div align="center">

![Platform](https://img.shields.io/badge/platform-Android%20arm64-3DDC84?logo=android&logoColor=white)
![GPU](https://img.shields.io/badge/GPU-Mali%20%C2%B7%20panvk--kbase-orange)
![Base](https://img.shields.io/badge/base-AtlasVM%20%C2%B7%20closed%20source-blue)
![Source](https://img.shields.io/badge/source-open%20%C2%B7%20MIT-green)
![Status](https://img.shields.io/badge/Aero-Working-brightgreen)

</div>

> 实测设备：Redmi Note 11T Pro+（xagapro / 天玑 8100 / Mali-G610 MC6 / Android 15 / KernelSU 3.0.0）。
>
> **测试版 v1.2.0-beta 已发布**：① 自定义 QEMU 参数；② 多 CD-ROM（多 ISO）挂载；③ Vulkan 检测改为 Mali 专用（走 `icd/panvk_shim.json`，原版误查 `turnip.json`）；④ 入口内置进「虚拟机设置」页顶部的一条「Mali 高级设置」开关栏（点击文字打开编辑对话框，开关控制是否启用，重启虚拟机后生效）。
>
> v1.1.0-beta：修复输入法/软键盘 ASCII 输入（composing 增量发送 + 自研 ASCII→QEMU qnum 映射）；中文等非 ASCII 仍需手机输入法切英文后在 guest 内启用输入法。见 [Releases](https://github.com/citie114514/AtlasVM-Mali/releases)。

## 这是什么

[AtlasVM](https://www.bilibili.com/video/av117727603724752) 是一个在 Android 上通过 QEMU TCG 运行 Windows 的虚拟机应用，其原版 3D 路径依赖 **Turnip（Adreno/KGSL）**，所以在 Mali GPU 手机上无法启用 DXVK / Aero。

**AtlasVM-Mali 是 AtlasVM 的 Mali 二改版**：

- 保留原版 UI、`QemuDbusClient` 应用内显示通道、`QemuAudioPlayer` 音频、键鼠/文本输入、虚拟机配置与镜像管理；
- 只把底层 Vulkan 后端从 Turnip 换成面向 Mali 的 **panvk-kbase + panvk 兼容层（shim）**；
- 原版默认的 `nvidia-gtx-1060,vgamem_mb=128,dxvk=on` 假显卡参数保持不变，guest 内 DXVK 的 Direct3D 调用经 panvk-kbase 落到 `/dev/mali0`；
- guest 内配合改版 VM3D（改过 INF 的 VMware SVGA 3D 驱动）让 Windows 7 认出 NVIDIA GTX 1060，从而具备启用桌面窗口管理器（DWM）/ Aero 的条件。

**本项目已开源（MIT）**：本仓库除安装包与文档外，还包含全部改动的源码——Java 扩展、panvk 兼容层 C 源码、改过的 smali，以及把原版 APK 变成 Mali 版的补丁与一键构建脚本，见 [src/README.md](src/README.md)。原版 AtlasVM 本身闭源，仓库不分发原版 APK（构建时需自备），见下文「[开源与源码](#开源与源码)」。

## 实测状态

| 能力 | 状态 | 说明 |
|---|---|---|
| Windows 7 Aero / DWM（真 3D 合成） | ✅ 已启用 | 需 guest 内安装改版 VM3D 驱动并选择 Aero 主题后生效（本仓库不附截图） |
| DXVK（D3D9/D3D10/D3D11 → Vulkan） | ✅ 已启用 | 日志确认 `vkCreateDevice` 成功（DXVK 请求的 48 个扩展经 shim 过滤为 34 个） |
| 原版应用内显示（D-Bus Display） | ✅ | 原版 `QemuDbusClient` 未改动 |
| 原版音频通道（D-Bus Audio → AudioTrack） | ✅ 通路工作 | 原版 `QemuAudioPlayer` + intel-hda + dbus 音频 |
| 原版键鼠 / 文本输入 | ✅ 键鼠正常；v1.1.0-beta 修复 IME 文本 | 原版 `usb-kbd` / `usb-tablet` 未改；v1.1.0-beta 重写 ASCII/IME composing 输入路径 |
| 原版网络（e1000 + user NAT） | ✅ 未改动 | 使用原版默认网络配置与内置 DNS |
| 配置/镜像管理 / 部署运行时 | ✅ 原版功能 | 仅绕过 APK 内运行时压缩包的哈希校验以允许内置 Mali 运行时 |

## 完整技术栈

### 总览（渲染主链路）

```
Windows 7 x64 guest（Aero / DWM / 应用）
  │  Direct3D 9 / 10 / 11
  ▼
DXVK 3.1.1（AtlasVM 内置：libdxvk_d3d9 / d3d10core / d3d11 / dxgi / d3d8）
  │  Vulkan 调用（QEMU 进程内）
  ▼
Vulkan Loader（libvulkan.so.1）
  │  VK_ICD_FILENAMES / VK_DRIVER_FILES = icd/panvk_shim.json
  ▼
panvk_shim（libvulkan_panvk_shim.so，仅对 QEMU 进程 LD_PRELOAD）
  │  feature 应答增强；vkCreateDevice 时过滤扩展（48 个请求 → 34 个保留）与 pNext feature 节点
  ▼
panvk-kbase（libvulkan_panfrost_kbase.so；Mesa 26.2.0-devel；funnymdzz/mesa kbase-v0.1.2）
  │  Mali kbase ioctl
  ▼
/dev/mali0 → Mali-G610 MC6（Valhall，6 核）
```

### 1. 设备与系统层

| 项 | 实测值 / 要求 |
|---|---|
| 机型 | Redmi Note 11T Pro+（代号 `xagapro`，型号 `22041216UC`） |
| SoC / CPU | MediaTek Dimensity 8100（MT6895）；QEMU 日志显示 TCG 固定 guest 频率 2850 MHz（大核 Cortex-A78） |
| GPU | Mali-G610 MC6（Valhall 架构，6 核） |
| 内核驱动 | Mali **kbase**，设备节点 `/dev/mali0`（实测 `crw-rw-rw- system graphics`，major 10 / minor 113） |
| Android | Android 15（API 35，HyperOS 底层），arm64-v8a |
| Root | KernelSU 3.0.0（[KernelSU](https://github.com/tiann/KernelSU) / [SukiSU Nova](https://github.com/SukiSU-Nova/SukiSU-Nova) 管理器）；AtlasVM uid 10284，通过 `/system/bin/su -c` 以 uid 0 执行运行时与 QEMU |
| 内存 | 设备可见 7.6 GB；guest 分配 1 GB |
| Host 图形接口 | 不使用 Android EGL/Vulkan HAL；QEMU 直接在 glibc 进程内加载 `libvulkan.so.1` 与 glibc 版 panvk ICD |

### 2. Android 应用层（AtlasVM 原版闭源；本项目改动的源码见 [src/](src/README.md)）

| 组件 | 说明 |
|---|---|
| 包名 / 版本 | `com.luo.atlasvm.qemudbus`，`1.0.0 (10)`，minSdk 26，targetSdk 35 |
| UI | 原版 [Jetpack Compose](https://github.com/androidx/androidx) + Miuix 风格界面（主页/向导/配置/显示页） |
| 显示客户端 | `QemuDbusClient`：连接 QEMU 会话 D-Bus，作为 `org.qemu.Display1.Listener` 接收 `Scanout` / `Update` / `Disable` / `MouseSet` / `CursorDefine`，把原始 RGBA 帧缓冲画到应用内视图（**不是 VNC/SPICE**） |
| 音频客户端 | `QemuAudioPlayer`：作为 `org.qemu.Display1.AudioOutListener` 接收 PCM，`AudioTrack` 播放 |
| 输入 | 触摸/鼠标经 `QemuDbusClient` 输入方法送入 QEMU；显示页键盘图标 → `sendTextToGuest` / `dispatchGuestKeyEvent` 送入 guest |
| 环境管理 | `QemuEnvironment`：`deploy()` 解压内置运行时、`start()` / `stop()`、`validateVmImage()`、`loadVmModels()`、`detectVulkan()`；通过 `su -c` 执行 |
| 配置持久化 | `VmSetupConfig` → `files/vm-setup.properties`（schemaVersion=1、imagePath、startupArgs、licenseAccepted、complete）；启动时另写 `qemu-vm-image.path` 与 `qemu-start-args.conf` |
| 镜像导入 | `VmImageImporter`：SAF 选文件 → 校验 VMDK/VHD/qcow2/raw 头 → 复制到应用私有目录 `files/` |
| APK 内置运行时 | `assets/qemu-arm64-static.zip`（原版 175 个文件，二改版 +3 个 GPU 文件） |

### 3. 运行时与虚拟化层

| 组件 | 版本 / 配置 |
|---|---|
| QEMU | **11.1.93**（`QEMU emulator version 11.1.93 (v11.2.0-rc2-93-gfd780d5d30)`，AtlasVM 内置定制版，glibc aarch64）；上游：[qemu/qemu](https://github.com/qemu/qemu)（官方仓库 [GitLab](https://gitlab.com/qemu-project/qemu)） |
| 启动器 | `qemu-launcher`（aarch64 静态 ELF）→ exec `lib/ld-linux-aarch64.so.1 --library-path files/qemu/lib qemu-system-x86_64 …` |
| D-Bus 守护 | `dbus-daemon-android`（[D-Bus](https://github.com/d-bus/dbus) 参考实现的 Android 原生 ELF），配置 `qemu-session-bus.conf`，会话 socket：`cache/qemu-session-bus.sock`（`org.qemu.Display1.*`） |
| CPU 模拟 | `-accel tcg,thread=multi,split-wx=off,tlb-initial-entries=1024`；`-cpu Skylake-Client`；`-smp 6,cores=6,threads=1,sockets=1`（TCG 多线程，x86_64 指令由软件翻译） |
| 主板 / 固件 | `-machine asus-z170-a,vmport=on,usb=on`；`-name AtlasVM-QEMU`；`-boot menu=on,splash-time=5000`；附 `host-battery`、`vgabios` 等固件 |
| 内存 | `-m 1024`（1 GB），实际以 2× `mem-dimm,size=512M,slot=0/1,memory-type=ddr3,speed=2133` 呈现（Samsung / Micron SPD 信息） |
| 存储 | `-drive file=win7.vmdk,format=vmdk,if=none,id=disk0,cache=unsafe` + `-device ide-hd,drive=disk0,bus=ide.0`；实测镜像为动态 VMDK（文件 2.82 GB，虚拟容量 64 GB） |
| 显示后端 | `-display dbus,addr=unix:path=…/cache/qemu-session-bus.sock,audiodev=audio0`（由原版 `qemu-dbus-start.sh` 追加；禁用了 `-vnc` / `-spice` / `-daemonize`） |
| 电源管理 | `-global ICH9-LPC.disable_s3=1`、`-global ICH9-LPC.disable_s4=1`（禁用 S3/S4） |
| 监控口 | `-monitor tcp:127.0.0.1:4444,server,nowait`（HMP，仅本机） |
| 运行时环境变量 | `VK_ICD_FILENAMES` / `VK_DRIVER_FILES = $QEMU_HOME/icd/panvk_shim.json`；`MESA_VK_WSI_HEADLESS_SWAPCHAIN=1`；`XDG_CACHE_HOME=$QEMU_HOME/.cache`；`SLIRP_RESOLV_CONF=$QEMU_HOME/resolv.conf`；仅 qemu-launcher 调用行带 `LD_PRELOAD=$QEMU_HOME/lib/libvulkan_panvk_shim.so` |
| 运行时基础库 | glibc（[bminor/glibc](https://github.com/bminor/glibc)）、libstdc++ / libgcc（[gcc-mirror/gcc](https://github.com/gcc-mirror/gcc)）、zlib（[madler/zlib](https://github.com/madler/zlib)）、libpng（[pnggroup/libpng](https://github.com/pnggroup/libpng)）、libjpeg-turbo（[libjpeg-turbo/libjpeg-turbo](https://github.com/libjpeg-turbo/libjpeg-turbo)）、libgcrypt（[gpg/libgcrypt](https://github.com/gpg/libgcrypt)）、expat（[libexpat/libexpat](https://github.com/libexpat/libexpat)）、Pixman（[freedesktop/pixman](https://gitlab.freedesktop.org/pixman/pixman)）等 |

### 4. GPU / 图形栈（Mali 二改核心）

| 层级 | 组件 | 说明 |
|---|---|---|
| Guest 系统 | Windows 7 x64（SP1） | 镜像由用户自备（本仓库不分发） |
| 虚拟显卡 | `nvidia-gtx-1060,vgamem_mb=128,dxvk=on`（`-vga none`） | 枚举为 NVIDIA GTX 1060，PCI ID **`10de:1c03`**；显存 128 MB；实际显示模型为 VMware SVGA 3D |
| Guest 显卡驱动 | **改版 VM3D**（改过 INF 的 VMware SVGA 3D 驱动） | `vm3d.inf` 加入 `PCI\VEN_10DE&DEV_1C03` 等 NVIDIA/AMD 假卡 ID；安装后设备管理器显示 GTX 1060，DWM/Aero 可用 Direct3D 9。**下载：[VM3D-modified-driver.zip](https://github.com/citie114514/AtlasVM-Mali/releases/download/v1.0.0-mali/VM3D-modified-driver.zip) · [VM3D-modified-driver.7z](https://github.com/citie114514/AtlasVM-Mali/releases/download/v1.0.0-mali/VM3D-modified-driver.7z)** |
| D3D → Vulkan | **DXVK 3.1.1**（AtlasVM 运行时内置） | [doitsujin/dxvk v3.1.1](https://github.com/doitsujin/dxvk/releases/tag/v3.1.1)；`libdxvk_d3d9.so.0`、`libdxvk_d3d10core.so.0`、`libdxvk_d3d11.so.0`、`libdxvk_dxgi.so.0`、`libdxvk_d3d8.so.0` |
| Vulkan Loader | `libvulkan.so.1`（AtlasVM 运行时内置，glibc） | [KhronosGroup/Vulkan-Loader](https://github.com/KhronosGroup/Vulkan-Loader)（头文件 [Vulkan-Headers](https://github.com/KhronosGroup/Vulkan-Headers)）；通过 ICD JSON 加载 `libvulkan_panvk_shim.so` |
| 兼容层（shim） | `libvulkan_panvk_shim.so` + `icd/panvk_shim.json`（本项目自研，MIT，源码 [`src/native/vk_shim.c`](src/native/vk_shim.c)） | 作为 ICD 时拦截 `vkGetPhysicalDeviceFeatures(2)`，把 DXVK 必选的 Vulkan feature / pNext 链节点填 `true`；同时以 `LD_PRELOAD` 拦 `vkCreateDevice`，只保留 panvk 实际支持的扩展（实测 DXVK 请求 48 个 → 保留 34 个）并清零 pNext feature 链 |
| 真实 Vulkan 驱动 | `libvulkan_panfrost_kbase.so` | Mesa panvk 的 **kbase 后端**；来自 **[funnymdzz/mesa release `kbase-v0.1.2`](https://github.com/funnymdzz/mesa/releases/tag/kbase-v0.1.2)**（`mesa-panvk-kbase-ubuntu2604_26.2.0.devel+git4e5323ef35dc-1_arm64.deb`，Mesa **26.2.0-devel**，glibc aarch64）；上游 [Mesa](https://gitlab.freedesktop.org/mesa/mesa)；`vulkaninfo --summary` 识别为 `Mali-G610 MC6 / DRIVER_ID_MESA_PANVK` |
| 内核接口 | `/dev/mali0`（Mali kbase ioctl） | `KBASE_IOCTL_MEM_EXEC_INIT` 返回 EPERM 仅告警，不影响运行 |
| 成功判据日志 | `[shim] real ICD loaded …` / `[shim] preload vkCreateDevice: asked 48 kept 34 -> 0` / `[shim] vkCreateDevice -> 0` | 记录在 `files/qemu/runtime/qemu.log` |

### 5. 显示链路

`QEMU 帧缓冲` → `-display dbus` → 会话 [D-Bus](https://github.com/d-bus/dbus) 上的 `org.qemu.Display1.Listener` → 原版 `QemuDbusClient`（Java）→ Android 应用内 View。显示页只有原版键盘图标，触摸/拖拽直接操作 guest。

### 6. 音频链路

Guest HDA（`-device intel-hda` + `-device hda-output,audiodev=audio0`）→ QEMU `-audiodev dbus,id=audio0,out.frequency=48000,out.channels=2,out.format=s16,nsamples=480` → D-Bus `org.qemu.Display1.AudioOutListener`（`Init` / `SetEnabled` / `SetVolume` / `Write` / `Fini`）→ 原版 `QemuAudioPlayer` → Android `AudioTrack` → 手机扬声器/蓝牙。

### 7. 输入链路

| 方向 | 实现 |
|---|---|
| 触摸 → 鼠标 | 应用触摸事件 → `QemuDbusClient` 输入方法（D-Bus Display 鼠标接口）→ QEMU → `usb-tablet,vendorid=0x046d,productid=0xc077`（Logitech USB Optical Mouse，绝对坐标）→ Windows 7 |
| 软键盘/文本 | 显示页键盘图标 → 原版文本/按键分发（`sendTextToGuest` / `dispatchGuestKeyEvent`）→ QEMU → `usb-kbd,vendorid=0x046d,productid=0xc31c`（Logitech USB Keyboard K120）→ Windows 7 |

### 8. 网络链路

Guest Intel `e1000`（Windows 7 自带驱动）→ QEMU（[qemu/qemu](https://github.com/qemu/qemu)）`-device e1000,netdev=net0,romfile=`（缺省用内置选项 ROM）→ `-netdev user,id=net0`（[libslirp](https://github.com/qemu/libslirp) 用户态 NAT）→ Android 网络。DNS 由运行时 `resolv.conf`（`223.5.5.5`、`119.29.29.29`）经 `SLIRP_RESOLV_CONF` 注入。未配置端口转发，guest 可访问外网；外部不能直接连入 guest。

### 9. 进程与文件布局

进程链（实测）：

```
AtlasVM 应用进程（uid 10284）
  └─ su (KernelSU 3.0.0)
       └─ /system/bin/sh files/qemu/qemu-dbus-start.sh
            ├─ dbus-daemon-android --config-file=…/qemu-session-bus.conf --nofork --nopidfile
            └─ qemu-launcher -L . … → exec ld-linux-aarch64.so.1 --library-path …/lib …/qemu-system-x86_64
                 └─ 加载 libvulkan.so.1 → panvk_shim → panvk-kbase → /dev/mali0
```

关键路径：

- App 私有目录：`/data/user/0/com.luo.atlasvm.qemudbus/files/`
  - `qemu/`：部署后的运行时（`qemu-system-x86_64`、`qemu-launcher`、`dbus-daemon-android`、`icd/`、`lib/`、固件、keymaps 等）
  - `qemu/icd/panvk_shim.json`、`qemu/lib/libvulkan_panvk_shim.so`、`qemu/lib/libvulkan_panfrost_kbase.so`（二改新增）
  - `qemu/runtime/`：`qemu.pid`、`dbus.pid`、`qemu.log`、`dbus.log`
  - `qemu/.apk-bundle.sha256`：运行时部署标记
  - `win7.vmdk`（示例文件名）：guest 磁盘镜像
  - `vm-setup.properties`：应用配置
- 会话 socket：`/data/user/0/com.luo.atlasvm.qemudbus/cache/qemu-session-bus.sock`

### 10. 相对原版的二改差异（摘要；逐项源码见 [src/README.md](src/README.md)）

**GPU 后端（v1.0.0）**

1. 内置运行时压缩包新增 3 个文件：`lib/libvulkan_panfrost_kbase.so`、`lib/libvulkan_panvk_shim.so`、`icd/panvk_shim.json`；
2. `qemu-dbus-start.sh`：ICD 从 `icd/turnip.json` 指向 `icd/panvk_shim.json`，并仅对 `qemu-launcher` 那一行加 `LD_PRELOAD`（不污染 `dbus-daemon-android`）；
3. `QemuEnvironment.deploy()` 的运行时压缩包哈希校验改为跳过（否则替换内置运行时会报「APK 内置 QEMU 压缩包校验失败」）；
4. 重新 `zipalign` 并使用开发密钥重新签名（v2/v3）。

**输入层（v1.1.0）**：`sendTextToGuest` 改为 ASCII→QEMU qnum（XT set1）映射；`setComposingText`/`commitText` 按 composing 公共前缀增量发送（`MaliInputHelper` + `classes5.dex`）。

**设置页扩展（v1.2.0）**：「虚拟机设置」页顶部注入「Mali 高级设置」开关栏——自定义 QEMU 参数、多 CD-ROM（多 ISO）列表、`mali-enabled` 总开关；`augmentStartupArgs()` 把参数与 ISO 追加到原版启动参数之后；VK 检测改走 `icd/panvk_shim.json`。

其余（AndroidManifest、resources、图标、其余 dex、其余运行时文件、显示/音频/网络/默认启动参数）保持原版。

## 安装与使用（简要）

完整步骤见 **[docs/INSTALL.md](docs/INSTALL.md)**，排障见 **[docs/FAQ.md](docs/FAQ.md)**。

### 要求

- **Android arm64 设备，Mali GPU**，且内核驱动为 **Mali kbase**（存在 `/dev/mali0`，可被 root 打开）；
- **Root**（KernelSU / SukiSU / Magisk / APatch，需支持 `su -c`；实测 KernelSU 3.0.0 / SukiSU Nova）；
- **建议 8 GB 内存**（实测设备总内存 7.6 GB，guest 分配 1 GB；内存太小容易杀后台导致虚拟机退出）；
- 自备 **Windows 7 x64 镜像**（VMDK / VHD / qcow2 / raw，由应用选择导入或放到应用私有目录）；本仓库**不提供 Windows 镜像**；
- **改版 VM3D 驱动**：本仓库 Release 已附带（`VM3D-modified-driver.zip` / `VM3D-modified-driver.7z`，见下方附件表）；
- 首次安装约占用 4 GB 以上存储（运行时 ~110 MB + APK ~63 MB + 镜像）。

### 发行版附件（v1.0.0-mali / v1.1.0-mali-beta / v1.2.0-mali-beta）

| 附件 | 大小 | SHA-256 | 说明 |
|---|---|---|---|
| [`AtlasVM-Mali-v1.2.0-beta.apk`](https://github.com/citie114514/AtlasVM-Mali/releases/download/v1.2.0-mali-beta/AtlasVM-Mali-v1.2.0-beta.apk) | 63,138,807 B | `bb0edc77e0cdbedbca261830e3bce0644b8b282913ab107ae76f2ea51bd740b1` | **测试版**：自定义 QEMU 参数 + 多 CD-ROM（`classes5.dex` / `MaliExtras`）+ Vulkan 检测修复（Mali panvk ICD）；入口在「虚拟机设置」顶部「Mali 高级设置」开关栏；内部版本号沿用 `1.0.0 (10)` |
| [`AtlasVM-Mali-v1.1.0-beta.apk`](https://github.com/citie114514/AtlasVM-Mali/releases/download/v1.1.0-mali-beta/AtlasVM-Mali-v1.1.0-beta.apk) | 63,134,711 B | `f468b8d24d5232b297f968623a625b20a686ba120aba8506f2ce29d051a4a56f` | **测试版**：输入层修复——IME `setComposingText`/`commitText` 增量发送 + 自研 ASCII→QEMU qnum 键位映射（新增 `classes5.dex` / `MaliInputHelper`）；英文/数字/符号软键盘可输入 guest；中文等非 ASCII 仍需 guest 内输入法；内部版本号沿用 `1.0.0 (10)` |
| [`AtlasVM-Mali-v1.0.0.apk`](https://github.com/citie114514/AtlasVM-Mali/releases/download/v1.0.0-mali/AtlasVM-Mali-v1.0.0.apk) | 63,134,653 B | `d2cf4b5676b53cae4d7c0953106b75d522db2ec087a93f4d9c51ae80bc361a48` | Mali 二改版安装包 |
| [`VM3D-modified-driver.zip`](https://github.com/citie114514/AtlasVM-Mali/releases/download/v1.0.0-mali/VM3D-modified-driver.zip) | 55,973,418 B | `15c1f2b2911ccc2a545a406465b548089490ba7dbc180c37806a2d9d4c5bd60b` | 改版 VM3D 驱动（改过 INF 的 VMware SVGA 3D 驱动，`vm3d.inf` 含 `PCI\VEN_10DE&DEV_1C03`；`VM3D/W64` 供 Win7 x64 使用）；ZIP 便于 Win7 直接解压 |
| [`VM3D-modified-driver.7z`](https://github.com/citie114514/AtlasVM-Mali/releases/download/v1.0.0-mali/VM3D-modified-driver.7z) | 32,786,337 B | `426c30ba018beadde093bfaa8d98a1824296a0bd6977aa6b90450209ef6c7765` | 同上驱动（原始 7z 包，同样 82 个文件），体积更小 |

### 三步启动

1. **下载**：到 [Releases](https://github.com/citie114514/AtlasVM-Mali/releases) 下载 APK（最新测试版 [`AtlasVM-Mali-v1.2.0-beta.apk`](https://github.com/citie114514/AtlasVM-Mali/releases/download/v1.2.0-mali-beta/AtlasVM-Mali-v1.2.0-beta.apk)，或 v1.1.0-beta / 稳定版 `AtlasVM-Mali-v1.0.0.apk`）与 `VM3D-modified-driver.zip`；仓库内也在 `release/` 放有同名文件，SHA-256 见 [`release/SHA256SUMS.txt`](release/SHA256SUMS.txt)。安装 APK；若手机已装官方版 AtlasVM，因签名不同需先卸载官方版。
2. **授予 root**：打开 AtlasVM，在 SukiSU Nova / KernelSU / Magisk 的「超级用户」中允许 AtlasVM 的 root 请求（实测需在 SukiSU Nova 里手动打开它的「超级用户」开关）；首次可能需要在应用内完成「部署环境」并选择/导入 Windows 镜像。
3. **启动**：保持原版默认启动参数，主页点「启动虚拟机」→ 等待 Windows 7 启动 → 点「进入」查看桌面。输入法图标在显示页角落，点开可向 guest 发送文本。

> guest 内还需要安装**改版 VM3D 驱动**（见 [docs/INSTALL.md](docs/INSTALL.md#3-guest-内安装改版-vm3d-驱动)），否则 Windows 7 只会把假显卡当成「标准 VGA」，Aero 不会启用。

### Mali 高级设置（v1.2.0-beta 起，位于「虚拟机设置」内）

主页 →「虚拟机设置」打开原版「虚拟机配置」页，页顶会叠加一条深色开关栏 **「Mali 高级设置：自定义 QEMU 参数 / 多 CD-ROM」**：

- **右侧开关**：总开关（默认开）；关闭后会忽略下面两项配置，按原版启动参数启动。状态保存在 `files/mali-enabled`，重启虚拟机后生效。
- **点击文字**：打开「AtlasVM-Mali 高级设置」对话框：
  - **自定义 QEMU 参数**：每行一个参数（按 `qemu-start-args.conf` 的逐行 argv 格式，例如 `-monitor` 换行 `none`），追加到原版启动参数末尾；`#` 开头为注释。
  - **CD-ROM ISO 路径**：每行一个 ISO（可挂多个；`查找并添加 ISO...` 会列出 `/sdcard`、`/storage`、`/data/local/tmp` 下的 `*.iso` 并追加到列表）。第 1 个挂 IDE 副通道主设备（`if=ide,index=2,media=cdrom`），第 2 个挂从设备（`index=3`），第 3 个及以后自动添加 `ich9-ahci` 控制器并以 `ide-cd,bus=mali_ahci.N` 挂载（最多再挂 6 个）；路径中的逗号自动转义为 `,,`。
  - 「保存」写入 `files/mali-extra-args.conf` / `files/mali-cdrom.path`，重启虚拟机后生效；「清空」清空两项配置。
- 生成后的完整启动参数最终写入 `/data/user/0/com.luo.atlasvm.qemudbus/files/qemu-start-args.conf`，可直接 `cat` 核对。

> 说明：该开关栏是用独立 Android 视图叠加在原版 Compose 页面顶部的（UI 风格与原版不统一），关闭「虚拟机设置」回到主页时自动移除。

## 适配范围：Mali 都能用吗？联发科站起来了吗？

**能复用的条件：**

1. 设备为 Android arm64，GPU 是 **Mali**；
2. SoC 内核使用 **Mali kbase**（`/dev/mali0` 存在且 root 可访问）；
3. 该 GPU 被当前使用的 **panvk-kbase** 驱动支持——**funnymdzz 只提供了 CSF v10 的驱动，对应 Mali-G610 与 Mali-G710**（并非所有 Mali，也并非所有天玑）；
4. Root 可用 `su -c`（AtlasVM 以 root 启动 QEMU 与 dbus-daemon），且内核 kbase 接口版本与该驱动兼容。

**已知限制：**

- **不是所有天玑都支持**：当前驱动覆盖的只有 **Mali-G610（如天玑 8100 / 8200）与 Mali-G710（如天玑 9000）**；天玑 9200 / 9300 / 9400 等采用 Immortalis-G715 / G720 / G925 的机型**不在当前 CSF v10 驱动支持范围**，不能套用本方案；
- 非 G610/G710 的 Mali（如老 Helio 的 Mali-G52/G57/G76、Immortalis 系列等）目前也不被该驱动支持；老 Utgard/Midgard、非 kbase 内核、被厂商禁用 `/dev/mali0` 的机型同样不行；
- 已实测：**天玑 8100（Mali-G610 MC6）**；其他 G610/G710 机型（如天玑 8200、天玑 9000、部分 Exynos/Tensor 的 G710 设备）属于同一 GPU 范围内的「理论可行、待验证」，还需内核 kbase 兼容；
- 因此准确说法是：**当前只支持 Mali-G610 / Mali-G710（CSF v10）+ kbase 的机型**，不是「全 Mali 通用」，更不是「联发科全系起飞」。

**关于「全网第一」**：Mali + panvk + DXVK 跑 Direct3D 并非我们首创（社区已有 DroidDeck Mali / Winlator 等基于 Mali 的显卡方案与探索，本项目也参考了 DroidDeck Mali 的发布形态）。本项目所做的是把 panvk-kbase 后端接到 **AtlasVM** 这个闭源应用上，并保留它的原版 UI、D-Bus 显示与音频链路。据我们所知，目前还没有公开的 AtlasVM Mali 二改版本；但「全网第一」无法严格核实，因此文档中不使用该表述。

## 已知问题 / 限制

- **性能**：CPU 仍是 QEMU TCG 软件模拟 x86_64，DXVK 再经 panvk 转译；能开 Aero 和运行老软件，但不要期待现代 3D 游戏帧率。性能取决于 SoC；
- **Vulkan 检测（v1.2.0-beta 修复）**：原版「设置 → VK 检测」写死检查 `icd/turnip.json` 并调用 Turnip `vulkaninfo`（Mali 上会提示找不到 Turnip Vulkan ICD）；v1.2.0-beta 改为 **Mali 专用检测**——使用 `icd/panvk_shim.json`（`VK_ICD_FILENAMES`/`VK_DRIVER_FILES` 均指向它），界面按钮文案改为「运行内置 Mali panvk Vulkan 摘要检测」。
- QEMU 日志中的 `MESA: warning: kbase: KBASE_IOCTL_MEM_EXEC_INIT failed: Operation not permitted` 在本次实测中不影响运行；
- 系统省电策略可能杀掉后台/虚拟机，建议：允许自启动、电池策略设为「无限制」、使用期间保持前台；
- 这是重签名二改包，**无法直接覆盖安装官方版 AtlasVM**；卸载重装后需重新授权 root；
- 仅支持 arm64 Android；Windows 镜像、Root 管理器等第三方组件不随本仓库分发（改版 VM3D 驱动见 Release 附件）。
- **键盘 / 输入法**：**v1.1.0-beta 已修复 ASCII/英文软键盘输入**——`setComposingText`/`commitText` 按 composing 差异增量发送、`sendTextToGuest` 直接做 ASCII→QEMU qnum 映射（实测讯飞输入法英文模式点 `a` 能输入 Win7「运行」框，硬件/ADB 按键与「键盘与快捷键」面板也正常）。**中文/表情等非 ASCII 字符仍不能通过手机输入法直接上屏**（无对应键位）：请把手机输入法切到英文、在 guest 内启用/安装中文输入法用拼音输入，或使用 guest 屏幕键盘。v1.0.0 稳定版仍是旧输入层（仅 `commitText`+KeyCharacterMap）。详见 [docs/LOGS.md](docs/LOGS.md#键盘--输入法问题实测结论)。

## 查看日志 / 启动失败排查

启动失败分两段看日志：**应用/部署阶段**在 logcat，**QEMU 运行阶段**在 `files/qemu/runtime/qemu.log`。

**一键收集（PC 上运行，需 adb 且设备 root 可用）**

```sh
bash scripts/collect-logs.sh
```

脚本会把 `qemu.log`、`dbus.log`、相关 logcat、crash buffer、进程、`/dev/mali0` 属性、运行时文件列表收集到 `atlasvm-mali-logs-<时间>/` 目录，并打印 `qemu.log` 末尾与关键 logcat。

**手动查看（不用脚本）**

```sh
# 1) QEMU / panvk / shim 日志（启动失败最关键；实时跟踪用 tail -f）
adb shell su -c 'tail -n 200 /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/qemu.log'

# 2) D-Bus 守护日志（显示/音频连接问题）
adb shell su -c 'cat /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/dbus.log'

# 3) 应用/部署阶段日志（先 adb logcat -c，再在手机上点启动）
adb logcat -d -v time | grep -E 'AtlasVM|QemuDbusClient|QemuAudioPlayer|QemuEnvironment|AndroidRuntime'

# 3b) Java 崩溃 / VerifyError
adb logcat -b crash -d -v time

# 4) 进程是否起来、镜像路径与启动参数
adb shell su -c 'ps -A -o PID,RSS,ARGS | grep -E "qemu-system|ld-linux|dbus-daemon-android"'
adb shell su -c 'cat /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/qemu-vm-image.path; echo; cat /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/qemu-start-args.conf'
```

**启动失败先看这几条**

| 日志 / 现象 | 含义 |
|---|---|
| 主页「环境状态未知」/ 点启动没反应 | AtlasVM 未获得 root：在 KernelSU / SukiSU Nova「超级用户」里打开它的开关 |
| `所选路径不是可读取的镜像文件` | 镜像不可读或放在别的 App 私有目录；用应用内「选镜像/导入」重新选择 |
| `qemu.log` 不存在或为空、`runtime/` 没有 | 没跑到 QEMU 阶段：看 logcat（多为 root 未授权、镜像校验失败、未部署运行时） |
| `QEMU 环境操作失败` + `IOException`（logcat） | 部署/启动阶段失败，看后面具体 message |
| `KBASE_IOCTL_MEM_EXEC_INIT failed: Operation not permitted` | 仅告警，实测不影响运行 |
| `[shim] preload vkCreateDevice: asked 48 kept 34 -> 0` + `[shim] vkCreateDevice -> 0` | 正常：DXVK 已在 panvk-kbase 上创建 Vulkan 设备 |
| `[shim] dlopen failed: libvulkan_panfrost_kbase.so` | 运行时缺 panvk 库；用本仓库 APK 重新部署运行时 |
| `[shim] vkCreateDevice -> -1/-3/-9` | Vulkan 设备创建失败：`/dev/mali0` 权限、GPU 支持或内核 kbase 不兼容 |
| `kb_ioctl` / `Unknown ioctl` / `failed to open /dev/mali0` | 可能不是 Mali kbase 或内核接口不兼容 |
| logcat `FATAL EXCEPTION` / `VerifyError` / `ClassNotFoundException` | APK 或运行时异常：从本仓库 Release 重新下载安装 |

完整说明、一键脚本、手动命令与 Issue 需附材料见 **[docs/LOGS.md](docs/LOGS.md)**。

## 开源与源码

本项目采用 **MIT 许可证**（见 [LICENSE](LICENSE)；许可证覆盖范围见 [NOTICE.md](NOTICE.md)）。仓库内容：

| 路径 | 内容 |
|---|---|
| [`src/java/`](src/java/) | `MaliInputHelper.java`（v1.1.0 输入修复）、`MaliExtras.java`（v1.2.0 高级设置/多 ISO/总开关）、`SmaliAssemble.java`（smali→dex 汇编工具）、编译期 stub |
| [`src/native/`](src/native/) | panvk 兼容层 `vk_shim.c` + 扩展白名单 `supported_exts.inc` |
| [`src/icd/`](src/icd/) | `panvk_shim.json`（兼容层 ICD 清单） |
| [`src/smali/`](src/smali/) | 改过的 4 个 smali（`MainActivity`、`MainActivity$KeyboardDisplayView$1`、`MiuixUiKt`、`QemuEnvironment`） |
| [`tools/patch_atlasvm_mali.py`](tools/patch_atlasvm_mali.py) | 运行时补丁：改 `qemu-dbus-start.sh`、把 panvk-kbase + shim 塞进 `assets/qemu-arm64-static.zip`、绕过 `deploy()` 的 zip 哈希校验 |
| [`tools/build_mali_apk.py`](tools/build_mali_apk.py) | 一键构建：补丁 → apktool 解包 → 覆盖 smali → javac/d8 → 汇编 classes3.dex → 重打包 → zipalign + 签名 |
| [`src/README.md`](src/README.md) | 每个文件改了什么、`runtime/` 目录结构、shim 编译方法、构建依赖与可复现性说明 |

**怎么构建**（需要 JDK、Android SDK build-tools、`apktool.jar`、自备的原版 AtlasVM APK，以及自备的 `runtime/` 目录）：

```bash
python tools/build_mali_apk.py \
    --orig    /path/to/AtlasVM-original.apk \
    --runtime runtime \
    --apktool /path/to/apktool.jar \
    --out     dist/AtlasVM-Mali.apk
```

用同一份原版 APK 与 runtime 构建，产物与 `release/AtlasVM-Mali-v1.2.0-beta.apk` 除签名外逐条目字节一致（详见 [src/README.md](src/README.md#可复现性)）。

**仓库不包含**（权利归各自作者）：AtlasVM 原版 APK 及其运行时/UI 代码（闭源，`src/smali/` 里只有本项目改动过的那 4 个文件的反编译副本，仅供学习研究与互操作性）；第三方二进制 panvk-kbase、QEMU、DXVK、Mesa、改版 VM3D 驱动（见 Releases 附件与各自来源）。由本源码构建出的 APK 再分发前请自行确认原版 AtlasVM 与第三方组件的授权条件。

## 文档

- [TCG 参数、VMVGA 原型与 Mali 验证方法](docs/09-tcg-x64-vmvga.md)
- [安装与首次使用](docs/INSTALL.md)
- [常见问题 FAQ](docs/FAQ.md)
- [兼容性与 Mali/联发科说明](docs/COMPATIBILITY.md)
- [工作原理（附源码索引）](docs/HOW-IT-WORKS.md)
- [源码说明与构建方法](src/README.md)
- 完整技术栈见上文 [完整技术栈](#完整技术栈)
- [更新日志](docs/CHANGELOG.md)
- [日志查看与启动失败排查](docs/LOGS.md)
- 一键抓日志脚本：[`scripts/collect-logs.sh`](scripts/collect-logs.sh)

## 致谢与声明

- **AtlasVM** 原作者 / 驱动作者：洛雪_QwQ；体验视频 UP：听书先生PC，[视频 av117727603724752](https://www.bilibili.com/video/av117727603724752)；
- **panvk-kbase / Mesa panvk**：funnymdzz 的 kbase 构建及 Mesa 上游项目；
- **改版 VM3D 驱动**：修改 INF 以适配 NVIDIA 假卡的 VMware SVGA 3D 驱动作者；
- **QEMU / DXVK / Mesa / Vulkan** 等上游项目。

本仓库中由本项目作者编写的源码以 MIT 许可证发布，详见 [LICENSE](LICENSE) 与 [NOTICE.md](NOTICE.md)（范围说明）。

本项目与 AtlasVM 原作者、Mesa、funnymdzz 等均无隶属或官方背书关系；安装包仅供学习、研究与个人体验使用，请勿用于商业分发。Windows 是 Microsoft 的商标，本项目不分发 Windows。
