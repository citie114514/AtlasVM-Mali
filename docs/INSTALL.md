# 安装与首次使用

本文以实测环境为准：**Redmi Note 11T Pro+（xagapro / 天玑 8100 / Mali-G610 MC6 / Android 15 / KernelSU 3.0.0「SukiSU Nova」）**。其他 Mali-G610 / Mali-G710（当前驱动仅支持这两款，CSF v10）且内核为 kbase 的机型流程类似，详见 [COMPATIBILITY.md](COMPATIBILITY.md)。

## 0. 前置条件

- Android arm64 手机，Mali GPU，root 可用（`su -c id` 返回 `uid=0`）；
- 建议 8 GB 内存；至少 4 GB 空闲存储（Windows 镜像越大占用越多）；
- 自备 Windows 7 x64 镜像（VMDK / VHD / qcow2 / raw 均可，由 AtlasVM 导入；本仓库**不包含** Windows 镜像）；
- 改版 VM3D 驱动（见下文第 3 节；**已放在本仓库 Release 附件**：`VM3D-modified-driver.zip` / `VM3D-modified-driver.7z`，直接下载即可）。

## 1. 安装 APK

1. 从 [Releases](https://github.com/citie114514/AtlasVM-Mali/releases) 下载 `AtlasVM-Mali-v1.0.0.apk`（或直接使用仓库内 `release/AtlasVM-Mali-v1.0.0.apk`，校验值见 `release/SHA256SUMS.txt`）。
2. 安装到手机（允许安装未知来源应用）。如用 adb：

   ```sh
   adb install -r AtlasVM-Mali-v1.0.0.apk
   ```

3. **如果手机上已经装了官方版 AtlasVM**：因为本包用不同签名重新签名，覆盖安装会失败。请先卸载官方版再安装本版（卸载会清掉官方版的应用数据）。卸载后应用名/包名依旧是 `com.luo.atlasvm.qemudbus`、版本 `1.0.0 (10)`。

## 2. 授予 root 权限

AtlasVM 通过 `/system/bin/su -c` 部署运行时和启动 QEMU，所以必须让 root 管理器放行 AtlasVM：

- **KernelSU / SukiSU Nova（实测）**：打开 root 管理器 → 「超级用户」→ 搜索 `AtlasVM` / `com.luo.atlasvm.qemudbus` → 点击进入 → 打开「超级用户」开关（也可先启动一次 AtlasVM 触发请求）。实测中主页最初显示「环境状态未知」就是未授权 root；授权后重启应用即变为「启动虚拟机」按钮。
- **Magisk / APatch**：首次启动时会弹 root 请求，选「永久允许」。
- 同时建议：系统设置 → 应用 → AtlasVM → 电池策略设为「无限制」，允许自启动/后台运行，避免虚拟机被省电策略杀掉。

> 小提示：MIUI/HyperOS 上 `adb shell input tap` 可能因权限不足失败，需要在 `su -c` 下执行输入注入；普通手机用户直接在手机上点即可。

## 3. Windows 7 镜像与改版 VM3D 驱动

### 3.1 准备 Windows 7 x64 镜像

AtlasVM 原版教程（B 站 av117727603724752，UP：听书先生PC）的做法：

1. 在 PC 上用 VirtualBox 安装 Windows 7 x64（建议 2 GB 内存、2 核、IDE 控制器，磁盘 25–40 GB 动态分配）；
2. 安装好系统与必要运行库后关机，用 `VBoxManage clonehd` 把虚拟磁盘导出为 **VMDK**；
3. 把 VMDK 传到手机（例如 `adb push windows7.vmdk /sdcard/Download/`）。

也可以使用现成的 Win7 x64 VMDK，但注意**不要装 VirtualBox Guest Additions 或原版 VMware Tools**，否则会干扰假显卡驱动。

### 3.2 导入镜像到 AtlasVM

- 打开 AtlasVM → 进入镜像选择/导入页面 → 选择 `Download/windows7.vmdk` 之类的文件 → 应用会把它复制到自己的私有目录并校验格式；
- 导入/复制 2–3 GB 镜像需要一些时间，请保持前台与亮屏。

> **镜像必须在 AtlasVM 自己可访问的位置。** 如果把镜像放在别的 App 私有目录（如 `/data/user/0/<其他包名>/files/`），在应用侧 root 的挂载命名空间里可能不可见，启动时会报「所选路径不是可读取的镜像文件」。用应用自己的导入流程最稳妥。

### 3.3 guest 内安装改版 VM3D 驱动

AtlasVM 的假显卡枚举为 **NVIDIA GeForce GTX 1060（PCI `10de:1c03`）**，但实际硬件模型是 VMware SVGA 3D。Windows 原版 VMware 驱动只匹配 `15ad:0405`，所以需要**改过 INF 的 VM3D 驱动**（社区作者改版，把 NVIDIA/AMD 假卡 ID 写进 `vm3d.inf`）。

**本仓库已在 [Release v1.0.0-mali](https://github.com/citie114514/AtlasVM-Mali/releases/tag/v1.0.0-mali) 的附件中提供该驱动**：

- [`VM3D-modified-driver.zip`](https://github.com/citie114514/AtlasVM-Mali/releases/download/v1.0.0-mali/VM3D-modified-driver.zip)（55.97 MB，Windows 7 可直接解压；SHA-256 `15c1f2b2911ccc2a545a406465b548089490ba7dbc180c37806a2d9d4c5bd60b`）
- [`VM3D-modified-driver.7z`](https://github.com/citie114514/AtlasVM-Mali/releases/download/v1.0.0-mali/VM3D-modified-driver.7z)（32.79 MB，原始 7z 包，内容相同；SHA-256 `426c30ba018beadde093bfaa8d98a1824296a0bd6977aa6b90450209ef6c7765`）
- 解压后得到 `VM3D/` 目录（共 82 个文件，含 `W32/` 与 `W64/`）；**Windows 7 x64 使用 `VM3D/W64/`**，其中 `vm3d.inf` 已包含 `PCI\VEN_10DE&DEV_1C03`（NVIDIA GTX 1060）等假卡 ID。

安装步骤：

1. 首次以默认参数启动 Windows 7（此时显示适配器通常是「标准 VGA 图形适配器」，Aero 不可用）；
2. 解压附件 `VM3D-modified-driver.zip`，把得到的 `VM3D` 文件夹（含 `vm3d.inf`、`vm3dmp.sys`、`vm3dum64.dll` 等）放进 guest：可拷到 U 盘/ISO 挂载、共享目录，或通过网盘/HTTP 下载到 guest 内；
3. guest 内：设备管理器 → 显示适配器 → 右键「标准 VGA 图形适配器」→ 更新驱动程序 → 浏览计算机以查找驱动程序 → 指向 `VM3D\W64`（含 `vm3d.inf` 的目录）→ 安装（如提示未签名，选「始终安装此驱动程序软件」）；
4. **重启 Windows 7**。设备管理器里显示适配器应显示为 NVIDIA GeForce GTX 1060（VM3D）；
5. 桌面右键 → 个性化 → 选择 Aero 主题（如 Windows 7 / 建筑 / 风景等），确认窗口边框呈现半透明玻璃效果；必要时在「系统 → 高级系统设置 → 性能」中勾选「启用 Aero Peek」等。

## 4. 启动虚拟机

1. 确保 root 已授权；打开 AtlasVM，主页环境状态正常后点 **「启动虚拟机」**；
2. 等待状态变为「正在运行」（TCG 软件模拟 x86_64，首次启动到桌面可能需要 1–3 分钟，取决于 CPU 性能）；
3. 点 **「进入」**：进入原版 D-Bus 显示页，画面直接由原版 `QemuDbusClient` 渲染在应用内（不需要也不应使用 `-vnc`）；
4. 点击画面角落的 **键盘图标** 可弹出输入区，向 guest 发送文字；触摸/鼠标操作由原版输入分发处理；
5. 返回主页有「关机 / 重启」按钮；关机请尽量走 Windows 开始菜单的正常关机，避免磁盘损坏。

### 自定义 QEMU 参数与多 CD-ROM（v1.2.0-beta）

1. 主页点 **「虚拟机设置」** → 原版「虚拟机配置」页顶部会出现一条深色开关栏 **「Mali 高级设置：自定义 QEMU 参数 / 多 CD-ROM」**；
2. 右侧 **Switch** 是总开关（默认开）；**点击文字**打开「AtlasVM-Mali 高级设置」对话框；
3. 上半区每行写一个追加的 QEMU 参数（如 `-monitor` 换行 `none`），下半区每行写一个 ISO 路径（可多个）；「查找并添加 ISO...」会搜索 `/sdcard`、`/storage`、`/data/local/tmp` 下的 `*.iso` 并追加；
4. 「保存」→ **重启虚拟机**生效。可在 root 下 `cat /data/user/0/com.luo.atlasvm.qemudbus/files/qemu-start-args.conf` 查看拼好的最终启动参数；
5. 挂载规则：第 1 个 ISO → `if=ide,index=2,media=cdrom,readonly=on`；第 2 个 → `if=ide,index=3`；第 3 个起自动加 `-device ich9-ahci,id=mali_ahci` 并以 `-device ide-cd,drive=mali_cdN,bus=mali_ahci.N` 挂载；路径里的逗号会自动转义为 `,,`；「清空」清掉全部自定义参数与 ISO 列表。

### 关于启动参数

保持 **原版默认启动参数** 即可（应用首次运行会自动填入）：

```
-name AtlasVM-QEMU
-machine asus-z170-a,vmport=on,usb=on
-device host-battery
-cpu Skylake-Client
-m 1024
-smp 6,cores=6,threads=1,sockets=1
-accel tcg,thread=multi,split-wx=off,tlb-initial-entries=1024
-audiodev dbus,id=audio0,out.frequency=48000,out.channels=2,out.format=s16,nsamples=480
-device intel-hda
-device hda-output,audiodev=audio0
-vga none
-device nvidia-gtx-1060,vgamem_mb=128,dxvk=on
-boot menu=on,splash-time=5000
-device mem-dimm,size=512M,slot=0,memory-type=ddr3,speed=2133,manufacturer=Samsung,serial=SAM-512M-0001
-device mem-dimm,size=512M,slot=1,memory-type=ddr3,speed=2133,manufacturer=Micron,serial=MIC-1G-0002
-device usb-kbd,vendorid=0x046d,productid=0xc31c,manufacturer=Logitech,product=USB Keyboard K120
-device usb-tablet,vendorid=0x046d,productid=0xc077,manufacturer=Logitech,product=USB Optical Mouse
-netdev user,id=net0
-device e1000,netdev=net0
-global ICH9-LPC.disable_s3=1
-global ICH9-LPC.disable_s4=1
-monitor tcp:127.0.0.1:4444,server,nowait
```

其中 `-device nvidia-gtx-1060,vgamem_mb=128,dxvk=on` 是 3D 关键；`-audiodev dbus,...` 与 `intel-hda` 为音频；`usb-kbd`/`usb-tablet` 为输入；`e1000` + `-netdev user` 为网络。

> 修改核心数 `-smp` 或内存 `-m` 时请量力而行：TCG 下更多 vCPU 不一定更快，内存不足可能被系统杀后台。

## 5. 验证 3D 是否真的生效

- 应用界面：Windows 7 桌面启用 Aero 主题后，窗口边框为半透明毛玻璃、任务栏透明；
- 运行时日志（root，需 adb/终端）：

  ```sh
  adb shell su -c 'tail -n 80 /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/qemu.log'
  ```

  应能看到：

  ```
  [shim] real ICD loaded gipa=0x...
  [shim] vkCreateDevice -> 0
  [shim] preload vkCreateDevice: asked 48 kept 34 -> 0
  ```

  以及可忽略的 `MESA: warning: kbase: KBASE_IOCTL_MEM_EXEC_INIT failed: Operation not permitted`。

- 进程状态：

  ```sh
  adb shell su -c 'ps -A -o PID,RSS,ARGS | grep -E "qemu-system|ld-linux|dbus-daemon-android"'
  ```

  正常时能看到 `dbus-daemon-android` 和 `ld-linux-aarch64.so.1 --library-path .../files/qemu/lib .../qemu-system-x86_64 ...`。

## 6. 卸载 / 更新

- 在系统设置中卸载 AtlasVM 即可，应用私有目录（含已导入的镜像）会一并删除；
- 更新到新版本 APK 时直接覆盖安装（`adb install -r` 或手机点安装）即可，应用数据（镜像、配置、已部署运行时）保留；
- 如果卸载重装：需重新部署运行时（应用内点部署）、重新选择/导入镜像、重新授予 root。

## 7. 可选：手动放置现成镜像（进阶）

如果已经有一份 `win7.vmdk`，可以先推到手机公共目录再在应用里选：

```sh
adb push win7.vmdk /sdcard/Download/win7.vmdk
```

然后在 AtlasVM 里选择镜像导入（推荐）。不要直接把镜像留在别的 App 的私有目录里——那会被应用侧的挂载命名空间隐藏，表现为「所选路径不是可读取的镜像文件」。
