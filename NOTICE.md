# NOTICE —— 许可证范围说明

本仓库根目录的 [LICENSE](LICENSE) 是 MIT 许可证，覆盖本项目中由本项目作者编写的部分：

- `src/java/`：`MaliExtras`、`MaliInputHelper`、`SmaliAssemble` 等 Java 源码
- `src/native/`：panvk 兼容层 `vk_shim.c` / `supported_exts.inc`
- `src/icd/`：`panvk_shim.json`
- `tools/`：`patch_atlasvm_mali.py`、`build_mali_apk.py`
- `scripts/`：使用脚本
- `docs/`、`README.md` 等文档

**不覆盖**（权利归各自作者）：

- **AtlasVM 原版应用**：闭源，本仓库不分发原版 APK，构建时需自备；
- **`src/smali/` 下的 smali**：由 apktool 反编译自 AtlasVM 原版，只有本项目改动过的那 4 个文件，
  随源码提供是为了让修改可复现、可审计，仅用于学习研究与互操作性，不构成对 AtlasVM 原版代码的任何授权；
- **第三方二进制与运行时**：panvk-kbase（funnymdzz/mesa）、QEMU、DXVK、Mesa、改版 VM3D 驱动等，
  均不在本仓库内，按各自作者 / 许可证分发。

再分发由本源码构建出的 APK 之前，请自行确认原版 AtlasVM 与第三方组件的授权条件。
