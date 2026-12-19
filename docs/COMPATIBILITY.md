# 兼容性说明（Mali / 联发科 / 其他 SoC）

> 重要：**不是所有 Mali / 天玑都支持**。当前使用的 panvk-kbase 驱动来自 funnymdzz，**只提供 CSF v10 的驱动，对应 Mali-G610 与 Mali-G710**。其他 GPU（包括 Immortalis-G715 / G720 / G925）当前不在支持范围内。

## 实测通过的设备

| 项目 | 值 |
|---|---|
| 机型 | Redmi Note 11T Pro+（代号 xagapro，型号 22041216UC） |
| SoC | MediaTek Dimensity 8100（MT6895） |
| GPU | Mali-G610 MC6（CSF v10） |
| 系统 | Android 15（HyperOS / MIUI 底层，API 35） |
| Root | KernelSU 3.0.0（SukiSU Nova 管理器），uid 10284 |
| 内存 | 7.6 GB 可见 |
| Guest | Windows 7 x64（VMDK，2.82 GB 动态磁盘），1 GB RAM |
| 结果 | DXVK → panvk-kbase `vkCreateDevice` 成功（`asked 48 kept 34 -> 0`）；原版界面内显示桌面；Aero 需 guest 内安装改版 VM3D 驱动并选择 Aero 主题后生效 |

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

3. **GPU 必须在当前 panvk-kbase 驱动的支持范围内**：funnymdzz 目前只发布了 **CSF v10** 的 kbase 构建，对应 **Mali-G610 与 Mali-G710**。其他 Mali GPU 需要等对应型号/CSF 版本的 panvk 构建（或自行移植驱动）。
4. **内核接口兼容**：不同厂商的 Mali 内核驱动版本/backport 不同，ioctl 版本不匹配时 panvk-kbase 可能初始化失败或只能部分工作。
5. **Root**：必须能通过 `su -c` 以 uid 0 执行（QEMU 与 dbus-daemon 由 AtlasVM 以 root 启动）。

## 哪些机型可能可以？

按 GPU 型号与内核条件推断（**仅天玑 8100 实测，其余未逐一验证**）：

- **Mali-G610**（CSF v10）：联发科天玑 8100（已实测）、天玑 8200 等；
- **Mali-G710**（CSF v10）：联发科天玑 9000 等；部分 Exynos / Google Tensor 若使用 Mali-G710 且内核为 kbase 也属于同一 GPU 范围；
- 以上机型都必须满足：Android arm64、内核为 Mali kbase（`/dev/mali0` 可访问）、root 可用、内核接口与驱动兼容。

## 哪些机型不行？

- **所有非 Mali-G610 / Mali-G710 的 GPU 目前都不在支持范围**，包括：
  - 联发科天玑 9200 / 9300 / 9400 等使用的 **Immortalis-G715 / G720 / G925**（比 CSF v10 新的架构/版本，当前驱动不支持）；
  - 老一代 GPU：Mali-G52 / G57 / G76（Helio G 系列等）、Utgard / Midgard 架构；
  - 非 Mali GPU：Adreno、PowerVR、Xclipse 等（Adreno 请用原版 AtlasVM + Turnip）。
- 内核不是 kbase、`/dev/mali0` 不存在或 root 无法访问的机型；
- 不提供 root、或 root 管理器不允许 `su -c` 的机型；
- 内存太小（≤4 GB）导致后台被杀、或存储不足的机型。

## 关于「联发科是不是站起来了」

- 实测：**天玑 8100（Mali-G610）可以跑通 DXVK/panvk-kbase 3D 路径**（`vkCreateDevice -> 0`，Aero 在安装改版 VM3D 驱动并启用主题后生效）；
- 但联发科跨度很大：同属 CSF v10 的 Mali-G610 / G710（如天玑 8200、天玑 9000）理论可复用，仍需验证内核对 kbase 的兼容性；天玑 9200 及之后使用的 Immortalis GPU **目前不支持**；
- 所以不能说「联发科全系起飞」；准确说法是：**仅搭载 Mali-G610 / Mali-G710 且满足 kbase + root 条件的天玑/其他机型可复用，8100 已实测**。

## 关于「全网第一」

据我们所知，尚未见到公开的 AtlasVM Mali 二改版本；但「全网第一」无法客观核实，本项目只陈述可复现的事实：**天玑 8100 / Mali-G610 上通过 panvk-kbase 成功创建 DXVK Vulkan 设备并显示 Windows 7 桌面**。
