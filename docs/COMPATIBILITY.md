# 兼容性说明（Mali / 联发科 / 其他 SoC）

## 实测通过的设备

| 项目 | 值 |
|---|---|
| 机型 | Redmi Note 11T Pro+（代号 xagapro，型号 22041216UC） |
| SoC | MediaTek Dimensity 8100（MT6895） |
| GPU | Mali-G610 MC6（Valhall 系，panvk 支持） |
| 系统 | Android 15（HyperOS / MIUI 底层，API 35） |
| Root | KernelSU 3.0.0（SukiSU Nova 管理器），uid 10284 |
| 内存 | 7.6 GB 可见 |
| Guest | Windows 7 x64（VMDK，2.82 GB 动态磁盘），1 GB RAM |
| 结果 | **Aero 正常启用**；DXVK → panvk-kbase `vkCreateDevice` 成功；原版界面内显示桌面；音频/输入/网络走原版通道 |

本仓库不提供实机截图；3D 链路是否工作请以本机 `qemu.log` 与实机表现为准（见 README 的「完整技术栈」）。

## 方案复用的条件

AtlasVM-Mali 的 Mali 后端是 **Vulkan ICD（panvk-kbase）+ 兼容 shim**，它对设备的依赖是：

1. **架构**：Android arm64。
2. **内核驱动**：Mali **kbase** 驱动，设备节点 `/dev/mali0` 存在，root 可打开。可在手机终端或 adb 验证：

   ```sh
   adb shell su -c 'ls -lZ /dev/mali0'
   adb shell getprop ro.board.platform
   adb shell getprop ro.hardware.egl
   ```

3. **panvk-kbase 支持该 GPU**：当前 Mesa panvk 的 kbase 后端主要面向较新的 Mali（Valhall / CSF 架构，例如 Mali-G610、G710、G715 等）。具体涵盖范围以 funnymdzz 的 panvk-kbase 发布说明为准；本项目使用的驱动构建面向 Mali kbase。
4. **内核接口兼容**：不同厂商的 Mali 内核驱动版本/backport 不同，ioctl 版本不匹配时 panvk-kbase 可能初始化失败或只能部分工作（这类情况只能等驱动侧适配）。
5. **Root**：必须能通过 `su -c` 以 uid 0 执行（QEMU 与 dbus-daemon 由 AtlasVM 以 root 启动）。

## 哪些机型可能可以？

按条件推断（**均未经验证，仅作参考**）：

- 联发科天玑 8100 / 8200（Mali-G610 系）——8100 已实测，8200 理论接近；
- 联发科天玑 9000 / 9200 / 9300 等（Mali-G710 / G715 / Immortalis-G720 系）——取决于内核是否开放 kbase 及 panvk 是否支持该 GPU；
- 三星 Exynos、Google Tensor 等使用 Mali 的机型——理论同理，需满足 kbase 与 panvk 支持；
- 部分老一些的联发科 Helio G 系列（Mali-G52/G57/G76 等）——取决于内核 kbase 与 panvk 支持，成功率未验证。

## 哪些机型基本不行？

- 非 Mali GPU（Adreno / PowerVR / Xclipse 等）——请使用原版 AtlasVM（Adreno+Turnip）；
- 老 Utgard 架构 Mali，或内核里使用非 kbase 私有驱动的 Mali 机型；
- 不提供 root、或 root 管理器不允许 `su -c` 的机型；
- 内存太小（≤4 GB）导致后台被杀、或存储不足的机型。

## 关于「联发科是不是站起来了」

- 从实测看：**天玑 8100（Mali-G610）已经可以跑出 Windows 7 Aero**，这次验证确实证明联发科 Mali 机型不必再因为 Turnip 缺位而被排除在 AtlasVM 的 DXVK/3D 之外；
- 但联发科跨度很大（从 Helio 到天玑 9 系、各厂商内核差异），不能由一台机器推出「全系起飞」；准确表述是「**Mali kbase + panvk-kbase 支持的联发科机型具备可行性，8100 已实测**」。

## 关于「全网第一」

据我们所知，尚未见到公开的 AtlasVM Mali 二改版本；但「全网第一」无法客观核实，本项目只陈述可复现的实测事实：**Mali-G610（Dimensity 8100）上原版 AtlasVM 界面内启用 Windows 7 Aero**。
