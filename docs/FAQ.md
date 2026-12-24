# 常见问题 FAQ

## 安装与启动

### Q1：提示「应用未安装」/ 覆盖安装失败？

本仓库 APK 是为了二改重新签名的，与原版官方 AtlasVM 签名不同，不能覆盖安装。先卸载手机上的原版 AtlasVM（会清掉它的数据），再安装本版。

### Q2：主页显示「环境状态未知」，或者点「启动虚拟机」没反应 / 报错？

通常是 **AtlasVM 没有拿到 root**。打开 KernelSU / SukiSU Nova 的「超级用户」，搜索 AtlasVM（`com.luo.atlasvm.qemudbus`）并打开「超级用户」开关；Magisk/APatch 则允许它的 root 请求。授权后强停并重新打开 AtlasVM，主页应显示「启动虚拟机」。

### Q3：提示「所选路径不是可读取的镜像文件」？

- 镜像不在 AtlasVM 能访问的位置，或者没有读取权限。请用应用内的 **选镜像/导入** 功能重新选择镜像（应用会把镜像复制到自己的私有目录）；
- 如果你手动把镜像放到了**其他 App 的私有目录**（`/data/user/0/其他包名/files/...`），应用侧 root 可能因为挂载命名空间看不到它——请用应用导入，或把镜像挪到 AtlasVM 自己的目录并修正属主；
- 也可能是镜像格式校验失败（VMDK 文件头应为 `KDMV` 或 Disk DescriptorFile；VHD 尾部需有 `conectix` 标识）。请确认镜像本身没有被截断。

### Q4：提示「请先部署 APK 内置 QEMU 环境」/ 运行时不存在？

首次使用需要部署运行时：在应用内按提示点「部署」（或重装后重新部署），应用会从 APK 内置的运行时压缩包解压到 `/data/user/0/com.luo.atlasvm.qemudbus/files/qemu`。部署过程需要 root，并请保持前台、亮屏、电量充足。

### Q5：启动后一直卡在「启动中」或黑屏？

- TCG 软件模拟 x86_64 本来就慢，首次开机/首次进桌面可能需要 1–3 分钟甚至更久；看主页状态是否已变成「正在运行」；
- 变成「正在运行」后还需要点 **「进入」** 才进入显示页（不会自动切换）；
- 检查 root：`adb shell su -c 'tail -n 60 /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/qemu.log'` 和 `ps -A | grep qemu`；如果 qemu 进程不存在，查看日志中的错误；
- 内存不足会被系统杀后台：关掉其他大应用，电池设为无限制。

### Q6：能装官方版和本版共存吗？

不能，包名相同且签名不同；本版就是替换官方版。装了本版就不能同时装官方版。

## 3D / Aero

### Q7：能进桌面，但窗口没有 Aero 玻璃效果？

Aero 需要 guest 内正确识别显卡并启用 DWM：

1. 确认启动参数里有 `-vga none` 与 `-device nvidia-gtx-1060,vgamem_mb=128,dxvk=on`；
2. 确认 Windows 7 内已安装 **改版 VM3D 驱动**（见 [Releases](https://github.com/citie114514/AtlasVM-Mali/releases/tag/v1.0.0-mali) 附件 `VM3D-modified-driver.zip` / `.7z`，解压后用 `VM3D\W64` 目录；设备管理器 → 显示适配器应显示为 NVIDIA GeForce GTX 1060，而不是「标准 VGA 图形适配器」）；
3. 安装驱动后需重启 Windows 7；然后桌面右键 → 个性化 → 选择 Aero 主题；
4. 确认没有装 VirtualBox Guest Additions / 原版 VMware Tools 抢占显示驱动。

### Q8：怎么确认 GPU 后端真的在工作？

运行日志里看到 `[shim] preload vkCreateDevice: asked 48 kept 34 -> 0` 与 `[shim] vkCreateDevice -> 0`，说明 DXVK 已通过 panvk-kbase 成功创建 Vulkan 设备。日志位置：

```sh
adb shell su -c 'tail -n 80 /data/user/0/com.luo.atlasvm.qemudbus/files/qemu/runtime/qemu.log'
```

日志里的 `MESA: warning: kbase: KBASE_IOCTL_MEM_EXEC_INIT failed: Operation not permitted` 在实测中不影响运行，可忽略。

### Q9：为什么应用里的「Vulkan 检测」页面显示失败或显示 Turnip？

原版应用的 Vulkan 检测页仍按 Turnip 探测（仅用于界面展示），不影响虚拟机启动——实际启动脚本走的是 panvk-kbase + shim。

### Q10：性能很卡 / 能玩 3D 游戏吗？

CPU 仍是 TCG 软件模拟，图形链路是 D3D → DXVK → 多层转译 → panvk-kbase → Mali。可以用 Aero 桌面、跑老软件/Direct3D 演示；现代游戏帧率不要期待。可以尝试减少 guest 分辨率、调整 `-smp`、关闭无用后台，但性能主要取决于手机 SoC。

## 音频 / 网络 / 输入

### Q11：没声音？

- 检查手机媒体音量、是否静音；
- 本版沿用原版 `QemuAudioPlayer`（D-Bus 音频 → Android AudioTrack）与 `intel-hda` / `hda-output`，启动参数不要删掉 `-audiodev dbus,...`；
- guest 内确认 Windows 音频输出设备为「扬声器（High Definition Audio）」且未被禁用；
- logcat 里可见 `AudioTrack` 相关日志（如 `setVolume(...)`）说明音频通道有活动。

### Q12：Windows 7 里上不了网？

- 启动参数保持原版 `-netdev user,id=net0` 与 `-device e1000,netdev=net0`；guest 设备管理器里应能看到 Intel 网卡（Win7 自带 e1000 驱动）；
- 原版使用 QEMU slirp 用户态网络与内置 DNS，一般开箱可用；若 Windows 网络显示「无 Internet 访问」，可在 guest 内把网络位置设为「家庭网络/工作网络」，或检查 DNS；
- 本版未改动原版网络实现；若你的网络环境需要代理，请在 guest 内自行配置。

### Q13：怎么在 guest 里打字？点击没反应？

进入显示页后，点击屏幕角落的键盘图标调出输入区，输入文本后发送（原版 `sendTextToGuest` 逻辑）。触摸与鼠标由原版 `usb-tablet` / 输入分发处理。请注意：本版没有修改原版输入代码，输入行为与原版 AtlasVM 一致。

## 其他

### Q13.5：手机输入法打字没反应 / 键盘不能用？

**v1.1.0-beta 已修复英文/ASCII 软键盘输入**（composing 增量 + ASCII→qnum 映射）；以下主要针对 v1.0.0 或中文输入法：先分清是输入法问题还是键盘链路问题（详细排查见 [LOGS.md](LOGS.md#键盘--输入法问题实测结论)）：

- `dbus.log` 为空是正常的，`dbus-daemon` 默认不记录正常调用；
- 点显示页右上角键盘图标打开「键盘与快捷键」面板，按 Esc / Bksp：若 guest 有反应（如关闭「运行」对话框、删除字符），说明 QEMU/guest 键盘链路正常，问题在 **AtlasVM 原版的 Android 输入法/文本输入路径**：
  - 只有输入法 `commitText`（上屏）才发送；组词/拼音 composing 中的内容不发送；
  - 中文等无法被 `KeyCharacterMap.getEvents` 映射的字符会被跳过（提示「有 N 个输入字符无法转换为 QEMU 键盘按键，已跳过」），所以中文输入法在 guest 里没有反应是原版限制，不是 Mali 补丁或键盘配置损坏；
- 另外请确认 guest 前台窗口确实有文本输入框（打开记事本或点中地址栏/搜索框）；停在「计算机/系统属性」窗口时打字本来就不会出现文字；
- 临时方案：用「键盘与快捷键」面板的按键，或在 guest 内用鼠标打开 Windows 屏幕键盘（运行 `osk.exe`）并用触摸/鼠标输入；若连面板按键也无反应，可尝试去掉启动参数里的 `usb-kbd` 两行，改用 QEMU 内置 PS/2 键盘后重启虚拟机。

### Q13.6：怎么自定义 QEMU 参数 / 挂多个 ISO？

v1.2.0-beta 起：主页 →「虚拟机设置」→ 页面顶部出现「Mali 高级设置：自定义 QEMU 参数 / 多 CD-ROM」开关栏：

- 右侧 Switch 是总开关（默认开），关闭后忽略自定义参数与光驱列表；
- 点文字打开对话框：上半部分每行一个自定义 QEMU 参数（追加到启动参数末尾），下半部分每行一个 ISO 路径（可多个，「查找并添加 ISO...」可扫描并追加）；
- 保存后**重启虚拟机**生效；可 `adb shell su -c 'cat /data/user/0/com.luo.atlasvm.qemudbus/files/qemu-start-args.conf'` 核对最终参数；
- 挂载顺序：第 1 个 ISO 走 IDE 副通道主设备（`index=2`），第 2 个走从设备（`index=3`），第 3 个及以后自动加 `ich9-ahci` 控制器。若 guest 不认 AHCI 光驱，只用前两个 IDE 光驱即可。

### Q13.7：VK 检测（设置 → VK 检测）还说找不到 Turnip Vulkan ICD？

v1.2.0-beta 已修复：检测改用 Mali 的 `icd/panvk_shim.json`（`VK_ICD_FILENAMES` 与 `VK_DRIVER_FILES` 同时设置），按钮文案为「运行内置 Mali panvk Vulkan 摘要检测」。若仍失败，请看返回的错误信息并附 `qemu.log`。

### Q14：能否提供源码 / 补丁 / 构建脚本？

能，本项目已开源（MIT）。全部改动都在仓库里：

- 源码说明与目录表：[src/README.md](../src/README.md)（Java 扩展、`vk_shim.c`、改过的 4 个 smali 等）；
- 运行时补丁：[tools/patch_atlasvm_mali.py](../tools/patch_atlasvm_mali.py)；
- 一键构建：[tools/build_mali_apk.py](../tools/build_mali_apk.py)（apktool → javac/d8 → 汇编 classes3.dex → 重打包 → zipalign/apksigner）。

仓库不附带原版 AtlasVM APK（原版闭源，请自备）与第三方二进制（panvk-kbase、QEMU、DXVK 等）；`src/smali/` 里只有本项目改动过的那 4 个文件的反编译副本，仅供学习研究与互操作性，权利归原版作者。

### Q15：提 Issue 需要提供什么？

请提供：机型 / SoC / GPU（`adb shell getprop ro.product.model`、`ro.board.platform`、`/dev/mali0` 是否存在）、Android 版本、root 管理器与版本、`qemu.log`（去掉敏感信息）、应用主页报错截图。推荐直接运行 `bash scripts/collect-logs.sh` 一键收集（详见 [LOGS.md](LOGS.md)），把生成的目录压缩后附上。注意不要公开自己 Windows 镜像里的个人数据。
