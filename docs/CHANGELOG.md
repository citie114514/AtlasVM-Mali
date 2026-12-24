# 更新日志

## 源码开源（2026-12-25）

- **仓库转为开源（MIT）**：新增 `src/`（`MaliExtras.java`、`MaliInputHelper.java`、`SmaliAssemble.java`、`vk_shim.c`、`supported_exts.inc`、`icd/panvk_shim.json`、改过的 4 个 smali）、`tools/patch_atlasvm_mali.py`、`tools/build_mali_apk.py`、`src/README.md`、`LICENSE`、`.gitignore`。
- **一键构建**：`python tools/build_mali_apk.py --orig <原版APK> --runtime <runtime目录> --apktool apktool.jar --out dist/AtlasVM-Mali.apk`（补丁 → apktool 解包 → 覆盖 smali → javac/d8 → 汇编 classes3.dex → 重打包 → zipalign + apksigner）。
- **可复现性**：用发布 v1.2.0-beta 时的同一份原版 APK 与 runtime 构建，产物除 `META-INF/` 签名外与 `release/AtlasVM-Mali-v1.2.0-beta.apk` 逐条目字节一致（`classes3.dex`、`classes5.dex`、`assets/qemu-arm64-static.zip` 等全部相同）。
- 文档：README（「开源与源码」一节、二改差异表、徽章）、[FAQ Q14](FAQ.md)、[HOW-IT-WORKS](HOW-IT-WORKS.md)（加源码索引）同步更新。
- 本条目**没有 APK 变更**，Releases 中的 v1.2.0-mali-beta 仍是最新安装包。

## v1.2.0-mali-beta（2026-12-19）测试版：高级设置 + Vulkan 检测修复

- **自定义 QEMU 参数**：在「虚拟机设置」页顶部新增「Mali 高级设置」开关栏；点击文字打开对话框，可编辑追加到原版启动参数末尾的自定义参数（逐行 argv，`#` 注释）。最终参数会写入 `files/qemu-start-args.conf`，重启虚拟机后生效。
- **多 CD-ROM（多 ISO）**：对话框内 CD-ROM ISO 改为多行列表（每行一个路径），「查找并添加 ISO...」扫描 `/sdcard`、`/storage`、`/data/local/tmp` 并追加。`augmentStartupArgs()` 生成：第 1 个 `if=ide,index=2,media=cdrom,readonly=on`，第 2 个 `index=3`，第 3 个起自动追加 `ich9-ahci,id=mali_ahci` 并以 `ide-cd,drive=mali_cdN,bus=mali_ahci.N` 挂载；路径逗号转义 `,,`；重复项去重。
- **总开关**：开关栏右侧 `Switch`，状态写 `files/mali-enabled`（默认开）；关闭时 `augmentStartupArgs` 直接返回原版参数。
- **Vulkan 检测修复（Mali 专用）**：`QemuEnvironment.detectVulkan()` 由写死的 `icd/turnip.json` 改为 `icd/panvk_shim.json`，并同时设置 `VK_ICD_FILENAMES` 与 `VK_DRIVER_FILES`；界面文案「运行内置 Turnip Vulkan 摘要检测」改为「运行内置 Mali panvk Vulkan 摘要检测」。
- 入口内置进原版「虚拟机设置」页（`onOpenVmConfigurationRequested` 调用 `MaliExtras.onVmSettings`）；离开页面回主页时 `showHomePage` 调用 `MaliExtras.hideOverlay` 移除开关栏。
- 新增/更新 `classes5.dex` 的 `MaliExtras`（开关栏、对话框、`buildAugmentedArgs`），并保留 `MaliInputHelper`（v1.1.0 输入修复）。
- 测试：MuMu 模拟器（Android 15 / x86_64 / root）上验证——「虚拟机设置」页出现开关栏（Switch checked=true）；点击文字弹出对话框；输入 `-smp`/`4` 与两行 ISO 保存后，`files/mali-extra-args.conf` 与 `files/mali-cdrom.path`（两行）正确写入；点开关后 `mali-enabled=false`；返回主页开关栏消失。`buildAugmentedArgs` 纯函数在 PC JVM 上验证输出（enabled/disabled、注释、重复、逗号转义、AHCI 追加）。
- 已知：`-drive … if=ide,index=3` 与 `ich9-ahci` 的挂载组合未在真机 Win7 上实测；若个别镜像不认 AHCI 光驱，可只用前两个 IDE 光驱。APK 内部 versionCode/versionName 仍沿用 `1.0.0 (10)`。

## v1.1.0-mali-beta（2026-12-19）测试版：输入层修复

- 重写 `MainActivity.sendTextToGuest`：不再依赖 `KeyCharacterMap.load(deviceId)`；直接按 ASCII → QEMU qnum（XT set1）映射发送，覆盖大小写字母（Shift=42）、数字、常用符号、空格、回车、Tab、退格；非 ASCII 字符跳过并在应用日志提示。
- 重写 `KeyboardDisplayView$1.setComposingText` / `commitText`：新增 `lastComposing` 跟踪输入法 composing 文本，按公共前缀做差异增量发送（删除后缀 → `Bksp`，新增后缀 → 字符）；组词/联想过程中即时同步到 guest，commit 后清空跟踪。
- 新增 `classes5.dex` / `com.luo.atlasvm.qemudbus.MaliInputHelper`：ASCII→键位映射与 composing diff 计算（保持输入类型为原版 `0x80001`，避免 MIUI 强制安全键盘）。
- 保留原版鼠标/USB 键盘/面板按键逻辑（`dispatchGuestKeyEvent`、`sendTap`）。
- 实测（xagapro / 天玑 8100 / Android 15）：ADB `input keyevent` 字母、AtlasVM「键盘与快捷键」面板 Esc/Bksp、讯飞输入法英文模式点击 `a` 均可把字符输入 Win7「运行」框（`naa`）。
- 已知限制：手机中文输入法选词后的中文/表情等非 ASCII 字符仍无法直接上屏（无键位映射）；请把手机输入法切英文并在 guest 内启用中文输入法（拼音输入），或用 guest 屏幕键盘。v1.1.0-beta 为测试版，APK 内部 versionCode/versionName 沿用 `1.0.0 (10)`。

## v1.0.0-mali（2026-12-19）

首个公开版本：AtlasVM 原版 APK 的 Mali 二改版，**只发布安装包与文档**。

### 新增

- Mali GPU 3D 后端：Vulkan ICD 从 Turnip 切换为 **panvk-kbase + panvk 兼容 shim**；
- 保留原版 AtlasVM 全部功能与交互：原版 UI、`QemuDbusClient` 应用内显示、`QemuAudioPlayer` 音频、键鼠/文本输入、网络、镜像导入与配置向导；
- 原版默认参数中的 `nvidia-gtx-1060,vgamem_mb=128,dxvk=on` 假显卡在 Mali 上可用，DXVK `vkCreateDevice` 成功；
- 实测环境：Redmi Note 11T Pro+（天玑 8100 / Mali-G610 MC6 / Android 15 / KernelSU 3.0.0）；Release 附件附带**改版 VM3D 驱动**（`VM3D-modified-driver.zip` / `.7z`，82 个文件，`vm3d.inf` 含 `10de:1c03`）。

### 兼容性

- 当前 panvk-kbase 驱动（funnymdzz CSF v10）仅支持 **Mali-G610 / Mali-G710**；已实测 Mali-G610（天玑 8100），其他 Mali/天玑（如 Immortalis-G715/G720/G925）不支持。详见 `docs/COMPATIBILITY.md`。

### 已知问题

- 原版「Vulkan 检测」页仍以 Turnip 为探测目标（仅展示，不影响启动）；
- QEMU 日志会出现 `KBASE_IOCTL_MEM_EXEC_INIT failed: Operation not permitted` 警告，实测不影响运行；
- TCG 性能有限；系统省电策略可能杀后台；
- 重签名包与官方版 AtlasVM 不能共存/覆盖安装。
- 原版 AtlasVM 的手机输入法/文本输入路径存在限制：中文等无法映射为键位的字符会被跳过、composing 中的内容不发送；实测「键盘与快捷键」面板的 Esc/Bksp 等可用。详见 `docs/LOGS.md`。
