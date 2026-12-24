# 源码说明（AtlasVM-Mali）

这里放的是 **AtlasVM-Mali 相对于原版 AtlasVM 的全部改动**：Java 扩展、panvk 兼容层 C 源码、
改过的 smali、以及把原版 APK 变成 Mali 版的补丁 / 构建脚本。

> 仓库**不附带**原版 AtlasVM APK（它是闭源软件，请自备，见 [README](../README.md#安装与使用简要) 里的原版获取方式）。
> 构建脚本的输入是「原版 APK + 本目录源码 + Mali 运行时」，输出是可直接安装的 AtlasVM-Mali APK。
> 仓库也不附带任何第三方二进制（panvk-kbase、QEMU、DXVK、VM3D 驱动），见下文「运行时」一节。
> 许可：本项目代码 MIT（[LICENSE](../LICENSE)），覆盖范围见 [NOTICE.md](../NOTICE.md)。

## 目录结构

```
src/
├─ java/
│  ├─ com/luo/atlasvm/qemudbus/
│  │  ├─ MaliInputHelper.java     v1.1.0 输入修复：ASCII → QEMU qnum（XT set1），IME composing 文本增量差分发送
│  │  └─ MaliExtras.java          v1.2.0 扩展：「虚拟机设置」页的 Mali 高级设置开关栏、自定义 QEMU 参数、
│  │                              多 CD-ROM ISO 列表、mali-enabled 总开关、augmentStartupArgs()
│  ├─ stub/com/luo/atlasvm/qemudbus/
│  │  └─ MainActivity.java        编译期 stub：只提供 KeyboardDisplayView / InputListener 的签名（不进 dex）
│  └─ SmaliAssemble.java          用 apktool 自带的 smali(dexlib2) 把整个 smali_classes3 重新汇编成 classes3.dex
├─ native/
│  ├─ vk_shim.c                   panvk 兼容层（ICD + LD_PRELOAD 拦 vkCreateDevice）
│  └─ supported_exts.inc          panvk-kbase 实际支持的 34 个扩展白名单
├─ icd/
│  └─ panvk_shim.json             兼容层的 Vulkan ICD 清单
└─ smali/smali_classes3/com/luo/atlasvm/qemudbus/
   ├─ MainActivity.smali
   ├─ MainActivity$KeyboardDisplayView$1.smali
   ├─ MiuixUiKt.smali
   └─ QemuEnvironment.smali
```

## 改了哪几个 smali

| 文件 | 改动 |
| --- | --- |
| `MainActivity.smali` | `sendTextToGuest()` 改为调用 `MaliInputHelper.charToKey()` 逐字符发键；`showHomePage()` 调 `MaliExtras.hideOverlay()`；进入「虚拟机设置」时调 `MaliExtras.onVmSettings()` 注入开关栏 |
| `MainActivity$KeyboardDisplayView$1.smali` | 新增字段 `lastComposing`；`setComposingText` / `commitText` 改为走 `MaliInputHelper.applyComposing()`（按公共前缀做增量：删后缀→Bksp，加后缀→字符） |
| `MiuixUiKt.smali` | VK 检测按钮文案：「运行内置 Turnip Vulkan 摘要检测」→「运行内置 Mali panvk Vulkan 摘要检测」 |
| `QemuEnvironment.smali` | `start()` 在 `normalizeStartupArgs()` 之后调用 `MaliExtras.augmentStartupArgs()`；`deploy()` 的 zip 哈希校验分支改为无条件 `goto`（否则运行时补丁后的 `qemu-arm64-static.zip` 过不了校验） |

## panvk 兼容层（`src/native/vk_shim.c`）

AtlasVM 的 DXVK 是按桌面/高通级 Vulkan 写的：创建设备时会要求一大堆可选 feature 与 48 个扩展。
panvk-kbase 只支持其中 34 个扩展、很多 feature 报 false，DXVK 会直接失败。兼容层做两件事：

1. **作为 ICD 被加载**（`icd/panvk_shim.json`）：`vkGetPhysicalDeviceFeatures` / `...Features2` 把
   `VkPhysicalDeviceFeatures` 与 pNext 链上的 feature 节点填 `true`（`fill_true()` 按栈上连续地址逐节点填）。
2. **`LD_PRELOAD` 拦截 loader 的 `vkCreateDevice`**：过滤 `enabledExtensionNames`（只留
   `supported_exts.inc` 里的 34 个），并清空 pNext feature 链，返回 `VK_SUCCESS`。

编译（需要 `aarch64-linux-gnu-gcc` 和 Vulkan 头文件）：

```bash
sudo apt install gcc-aarch64-linux-gnu libvulkan-dev
aarch64-linux-gnu-gcc -shared -fPIC -O2 -o libvulkan_panvk_shim.so vk_shim.c -ldl -lpthread
```

## 运行时目录 `runtime/`（不入库，自备）

构建脚本的 `--runtime` 指向一个目录，结构如下：

```
runtime/
├─ lib/
│  ├─ libvulkan_panfrost_kbase.so   panvk-kbase（来自 funnymdzz/mesa 的 kbase 构建，Mesa 26.2.0-devel）
│  └─ libvulkan_panvk_shim.so       由 src/native/vk_shim.c 编译得到（见上）
└─ icd/
   └─ panvk_shim.json               直接复制 src/icd/panvk_shim.json
```

- `libvulkan_panfrost_kbase.so` 需要自己从 funnymdzz/mesa 的 kbase 分支构建（或从其发布页获取），
  文件名必须是这个；它是 Mali kbase 内核驱动上的 panvk Vulkan ICD。
- `libvulkan_panvk_shim.so` 也可以直接用发布版 APK 里 `assets/qemu-arm64-static.zip` 中的同名文件
  （和从源码编译出来的是同一份东西）。
- `icd/panvk_shim.json` 里的 `library_path` 写的是 `libvulkan_panvk_shim.so`，靠 `LD_LIBRARY_PATH` 找到。

## 构建

### 依赖

| 工具 | 说明 |
| --- | --- |
| JDK 17+ | `java` / `javac` / `keytool` 在 PATH 里 |
| Android SDK | build-tools（`zipalign`、`lib/d8.jar`、`lib/apksigner.jar`）与任一 `platforms/*/android.jar`；脚本默认找 `%LOCALAPPDATA%\Android\Sdk`，也可 `--sdk` |
| Python 3.8+ | 只用到标准库 |
| apktool.jar | 自备，`--apktool` 指定（或放 `tools/apktool.jar`，或设环境变量 `APKTOOL_JAR`）。用 2.9+ 即可（开发时用的是 2.11.x） |
| 原版 AtlasVM APK | 自备，`--orig` 指定（项目 v1.2.0 构建时用的原版大小 71,769,521 字节） |

### 一条命令

```bash
# 1) 准备 runtime/（见上），例如先用开发机上的目录
#    runtime/lib/libvulkan_panfrost_kbase.so
#    runtime/lib/libvulkan_panvk_shim.so
#    runtime/icd/panvk_shim.json

python tools/build_mali_apk.py \
    --orig    /path/to/AtlasVM-original.apk \
    --runtime runtime \
    --apktool /path/to/apktool.jar \
    --out     dist/AtlasVM-Mali.apk
```

脚本会依次做：

1. `tools/patch_atlasvm_mali.py`：改 `assets/qemu-arm64-static.zip` 里的 `qemu-dbus-start.sh`
   （`VK_ICD_FILENAMES`/`VK_DRIVER_FILES` → `panvk_shim.json`，`LD_PRELOAD` → `libvulkan_panvk_shim.so`），
   把 `libvulkan_panfrost_kbase.so`、`libvulkan_panvk_shim.so`、`panvk_shim.json` 塞进 zip；
   并把 `QemuEnvironment.deploy()` 里的 zip 哈希校验改成 `goto` 跳过（所以 smali 那边也要改 `QemuEnvironment.smali`）。
2. `apktool d -f -r` 解包上一步的 APK（只解 smali）。
3. 用 `src/smali/` 的 4 个文件覆盖 `smali_classes3`。
4. `javac` + `d8` 编译 `MaliExtras` / `MaliInputHelper` → `classes5.dex`（stub `MainActivity` 只用于编译，不进 dex）。
5. `SmaliAssemble` 把整个 `smali_classes3` 重新汇编成 `classes3.dex`（355 个 smali）。
6. 以第 1 步的 APK 为底，替换 `classes3.dex`、追加 `classes5.dex`。
7. `zipalign` + `apksigner` 签名（不传 `--keystore` 时自动在 `build/debug.keystore` 生成调试签名）。

### 可复现性

用发布 v1.2.0-beta 时的同一份原版 APK 与 runtime 跑上面的命令，产出的 APK 与
`release/AtlasVM-Mali-v1.2.0-beta.apk` **除 `META-INF/` 签名外逐条目字节一致**
（`classes3.dex`、`classes5.dex`、`assets/qemu-arm64-static.zip` 等全部相同）；
签名不同只是因为 keystore 是新生成的。也就是说：发布版 APK 确实可以由这份源码构建出来。

## 开发/调试提示

- 改完 smali 或 Java 后直接重跑构建脚本即可；`--work build` 目录里有中间产物（解包目录、dex、对齐前的 APK）。
- 安装：`adb install -r dist/AtlasVM-Mali.apk`（与已装的 AtlasVM-Mali 同签名才能覆盖安装；换了 keystore 需先卸载）。
- 应用包名 / 应用内 uid 仍是原版的 `com.luo.atlasvm.qemudbus`，数据目录
  `/data/user/0/com.luo.atlasvm.qemudbus/files/`：`mali-enabled`、`mali-extra-args.conf`、`mali-cdrom.path`
  分别是总开关、自定义 QEMU 参数、ISO 列表（由 `MaliExtras` 读写）。
- 日志 tag：原版 `AtlasVM`，Mali 扩展 `MaliExtras`。
- 已知限制见 [FAQ](../docs/FAQ.md)；v1.2.0-beta 的功能清单见 [CHANGELOG](../docs/CHANGELOG.md)。
