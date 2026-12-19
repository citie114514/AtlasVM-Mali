# 查看日志与启动失败排查

AtlasVM-Mali 的启动分两段：**应用/部署阶段**（Java 层，日志进 logcat）与 **QEMU 运行阶段**（glibc 版 QEMU，日志进 `qemu.log`）。启动失败时先判断卡在哪一段，再看对应日志。

> 设备需已连接 adb，并且 `adb shell su -c id` 返回 `uid=0`（KernelSU / SukiSU / Magisk 已授权 shell；若应用本身未授权 root，先看 [FAQ Q2](FAQ.md#q2主页显示环境状态未知或者点启动虚拟机没反应--报错)）。

## 一键抓日志（推荐）

仓库自带脚本 [`scripts/collect-logs.sh`](../scripts/collect-logs.sh)，在 PC 上运行（bash / WSL / MSYS2 / Linux / macOS 均可）：

```sh
bash scripts/collect-logs.sh
# 或指定输出目录
bash scripts/collect-logs.sh ./my-atlasvm-logs
# 多设备时指定序列号
ANDROID_SERIAL=<设备序列号> bash scripts/collect-logs.sh
```

脚本会用 `adb` + `su` 收集以下内容到 `atlasvm-mali-logs-<时间>/` 目录，并打印汇总：

- `qemu.log` / `dbus.log`（运行时日志，启动失败最关键）
- `logcat-atlasvm.txt`（应用相关 logcat：`AtlasVM` / `QemuDbusClient` / `QemuAudioPlayer` / `AndroidRuntime`）
- `logcat-crash.txt`（crash buffer，Java 崩溃/VerifyError 等）
- `props.txt`（机型、SoC、Android 版本、`/dev/mali0` 权限）
- `processes.txt`（qemu / dbus-daemon / ld-linux 进程）
- `runtime-files.txt`（运行时目录、配置、部署标记）

把生成的整个目录压缩后附到 Issue 中（提交前请自行检查是否包含个人路径等信息）。

## 手动查看（不用脚本）

### 1. QEMU / GPU 日志（启动失败最重要）

```sh
adb shell su -c 'cat /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/qemu.log'
```

只看最后 200 行：

```sh
adb shell su -c 'tail -n 200 /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/qemu.log'
```

实时跟踪（在手机上启动虚拟机前先运行，Ctrl+C 结束）：

```sh
adb shell su -c 'tail -f /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/qemu.log'
```

### 2. D-Bus 守护日志（显示/音频连接失败时看）

```sh
adb shell su -c 'cat /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/dbus.log'
```

### 3. 应用 / 部署阶段日志（logcat）

先清空 logcat，再在手机上点一次「启动虚拟机」，然后抓取：

```sh
adb logcat -c
# ……在手机上操作……
adb logcat -d -v time | grep -E 'AtlasVM|QemuDbusClient|QemuAudioPlayer|QemuEnvironment|AndroidRuntime'
```

只看应用 tag（实时）：

```sh
adb logcat -s AtlasVM:V QemuDbusClient:V QemuAudioPlayer:V
```

Java 崩溃 / VerifyError / `FATAL EXCEPTION`：

```sh
adb logcat -b crash -d -v time
```

### 4. 进程与文件状态

```sh
# 进程是否起来了（正常会有 dbus-daemon-android 与 ld-linux/qemu-system-x86_64）
adb shell su -c 'ps -A -o PID,RSS,ARGS | grep -E "qemu-system|ld-linux|dbus-daemon-android"'

# 运行时目录 / 日志文件是否存在
adb shell su -c 'ls -la /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/ /data/user/0/com.luo.atlasvm.qemudbus/files/'

# 镜像路径与启动参数（应用写入的配置）
adb shell su -c 'cat /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/qemu-vm-image.path; echo; cat /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/qemu-start-args.conf'

# GPU 设备与机型
adb shell su -c 'ls -lZ /dev/mali0; getprop ro.product.model; getprop ro.board.platform; getprop ro.build.version.release'
```

### 5. 官方 AtlasVM 日志面板之外的方式

原版应用主页有「环境状态 / 报错 toast」，与 `qemu.log`、logcat 一起看即可定位。也可以把 `qemu.log` 实时跟踪开着，再点启动按钮。

## 常见启动失败与日志特征

| 现象 / 日志关键字 | 含义与处理 |
|---|---|
| 主页显示「环境状态未知」/ 点启动没反应 / logcat 里 `su` 相关失败 | AtlasVM **未获得 root**。到 KernelSU / SukiSU Nova「超级用户」中打开 AtlasVM 的「超级用户」开关，然后强停重开应用。 |
| `所选路径不是可读取的镜像文件` | 镜像不可读 / 放在其他 App 私有目录被挂载命名空间隐藏 / 镜像格式头不对。用应用内「选镜像/导入」重新选择，或把镜像放到 AtlasVM 自己的 `files/` 下并 chown。 |
| `请先部署 APK 内置 QEMU 环境` 或运行时不存在 | 还没部署运行时：在应用内点「部署」；或重装/清数据后重新部署。 |
| `APK 内置 QEMU 压缩包校验失败` | 正常二改版已跳过此校验；若仍出现，说明装的不是本仓库 Release 的 APK（或 APK 被改动/损坏），请重新下载并核对 `release/SHA256SUMS.txt`。 |
| `qemu.log` 不存在或为空，`runtime/` 目录不存在 | 启动脚本根本没跑到 QEMU：看 logcat；通常是 root 未授权、镜像校验失败或部署未完成。 |
| `QEMU 环境操作失败` + `IOException`（logcat） | 部署/启动阶段报错，展开后面几行看具体 message（如镜像不可读、root 命令失败）。 |
| `qemu.log` 里没有 `[shim]` 行、也没有 QEMU 启动输出 | `qemu-launcher` / `start.sh` 没执行成功，检查 runtime 目录权限、`qemu-system-x86_64` 与 `lib/` 是否完整、是否被 SELinux/系统拦截。 |
| `MESA: warning: kbase: KBASE_IOCTL_MEM_EXEC_INIT failed: Operation not permitted` | **仅告警**，实测不影响运行；继续看后面的 `[shim] vkCreateDevice -> 0`。 |
| `[shim] preload vkCreateDevice: asked 48 kept 34 -> 0` 与 `[shim] vkCreateDevice -> 0` | 正确日志：DXVK 已成功在 panvk-kbase 上创建 Vulkan 设备。 |
| `[shim] dlopen failed: libvulkan_panfrost_kbase.so...` | `lib/libvulkan_panfrost_kbase.so` 缺失或架构不对；重新部署运行时（用本仓库 Release 的 APK）。 |
| `[shim] vkCreateDevice -> -1` / `-9` / `-3`（即 `VK_ERROR_*`） | Vulkan 设备创建失败：确认 `/dev/mali0` 存在且 root 可访问、GPU 是否被 panvk-kbase 支持、内核 kbase 版本是否兼容。 |
| `KBASE_IOCTL_VERSION_CHECK` / `Unknown ioctl` / `kbase: failed to open /dev/mali0` | 你的机型可能不是 Mali kbase 驱动，或内核接口与 panvk-kbase 不兼容（见 README「适配范围」）。 |
| 进程里有 `qemu-system-x86_64` 但界面无画面 | 确认点过主页「进入」；确认启动参数含 `-display dbus` 且应用连接的是同一个会话 D-Bus（默认原版参数即可）；看 `dbus.log` / logcat。 |
| `dbus.log` 为空但 `qemu.log` 有 `Failed to connect to bus` 等 | D-Bus 守护未启动或 socket 权限/路径不对；停掉 VM 后重新启动一次；确认设备上有 `/data/user/0/com.luo.atlasvm.qemudbus/cache/qemu-session-bus.sock`。 |
| logcat 出现 `FATAL EXCEPTION` / `java.lang.VerifyError` / `ClassNotFoundException` | 应用本身启动失败或 APK 校验失败：请从本仓库 Release 重新下载安装（不要自行修改 dex/重打包）。 |
| `qemu-system-x86_64: -device nvidia-gtx-1060...` 相关 `Parameter 'driver' expects` / `unknown device` | 启动参数里的设备名或语法被改坏了：把启动配置恢复为原版默认参数（可删除 `vm-setup.properties` 或点恢复默认）。 |

## 提交 Issue 时请附上

1. 机型 / SoC / GPU / Android 版本 / root 管理器与版本；
2. 应用主页显示的报错文字或截图；
3. `bash scripts/collect-logs.sh` 生成的目录（尤其 `qemu.log`）；若不能运行脚本，至少给出 `qemu.log` 末尾 100 行与 logcat 相关片段；
4. `/dev/mali0` 是否存在：`adb shell su -c 'ls -lZ /dev/mali0'`。

> 提交前请自行检查日志里的个人路径/用户名，Windows 镜像里的个人数据无需提供。
