# 更新日志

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
