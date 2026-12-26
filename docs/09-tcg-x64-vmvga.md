# x86_64 Windows 的 TCG 与 VMVGA 研究

在 ARM64 上，QEMU 用 TCG 执行 x86_64 指令。Windows 的图形命令通过 VM3D / SVGA3D 交给宿主进程内的 DXVK。两条路径可以分别验证。这里记录早期方案如何演变为 [AtlasVM-Mali 的实现](HOW-IT-WORKS.md)。

## 从原型到可用版本

| 层次 | 早期方案 | 已跑通的组合 |
|---|---|---|
| 宿主 ABI | 将 QEMU、DXVK 2.7 和驱动都编成 bionic | 保留定制 glibc QEMU 和内置 DXVK 3.1.1，配套 glibc Vulkan loader 和 PanVK-kbase |
| 显示设备 | `vmware-svga` 配合标准 VMware 驱动 | 保留 `nvidia-gtx-1060,vgamem_mb=128,dxvk=on`，在 Windows 7 中匹配修改过 INF 的 VM3D 驱动 |
| 图形后端 | 替换 Adreno 的 Turnip，逐项验证 Mali 功能 | shim 处理能力差异，PanVK-kbase 访问 Mali，D-Bus 将画面送回前端 |

关键在于同一进程中动态加载的库必须兼容。早期认为只能重编整套 bionic 的前提，随 glibc 版 ICD 可用而改变。显卡名称只用于设备匹配，不能据此安装 NVIDIA 原厂驱动。ARM64 Windows 的 virtio-gpu/WDDM 要单独验证。

## 分层验证

1. **宿主 Vulkan**。早期独立测试通过 41/41。CSF 接口版本 1.18，队列组和 tiler heap 布局分别为 32 和 16 字节。扩展分配接口不可用时普通分配成功。非一致性内存使用 uncached heap。以上结果仅覆盖当时的 PanVK 测试集。
2. **进程加载**。先确认 QEMU 实际加载的 loader、ICD 和依赖库。若加载失败，核对 ABI 和库搜索顺序。能枚举 GPU 后，再检查 DXVK 的设备创建结果。
3. **功能差异**。按实际 DXVK 版本核查维护扩展、robustness、BC 纹理、非实心填充、多视口、裁剪距离和双源混合。设备创建成功后仍需分别测试贴图、边缘、混合和多视口场景。功能降级可能改变画面或增加 CPU 开销。具体实现见[源码索引](../src/README.md)。
4. **来宾与显示**。检查 VM3D 驱动绑定，启用 Aero，确认窗口合成和连续刷新。若宿主已开始渲染却没有画面，分别检查显示提交和 D-Bus 前端。可参考[日志说明](LOGS.md)。

## TCG 参数如何比较

固定来宾、显示分辨率、vCPU 数和同一段工作负载，分别记录冷启动、二次运行和稳定帧时间。一次只改一个选项。

- `thread=multi` 控制多线程翻译执行，`tb-size` 调整翻译块缓存。过大的缓存会挤占宿主内存。
- `split-wx=off` 是历史构建中的选项。它涉及 JIT 内存权限，移植时保留目标构建默认策略。
- `tlb-initial-entries=1024` 出现在定制版中。先确认目标 QEMU 支持该参数，再比较初始 TLB 容量对启动阶段的影响。

## 原型来源

以下链接固定到迁移前的版本，便于复查当时的假设。原型脚本不用于构建当前发行版。

- [早期设计、测试判据及来宾驱动版本表](https://github.com/citie114514/xaga-windows-arm64-kvm/blob/45baa7db793a3d5f4bc010270916564b75bedfd6/docs/09-tcg-x64-vmvga.md)
- [TCG 参数与定制 QEMU 分析](https://github.com/citie114514/xaga-windows-arm64-kvm/blob/45baa7db793a3d5f4bc010270916564b75bedfd6/gpu/FINDING-atlasvm-tcg.md)
- [bionic 构建原型](https://github.com/citie114514/xaga-windows-arm64-kvm/blob/45baa7db793a3d5f4bc010270916564b75bedfd6/gpu/build/build-qemu-bionic-vmvga.sh) · [启动原型](https://github.com/citie114514/xaga-windows-arm64-kvm/blob/45baa7db793a3d5f4bc010270916564b75bedfd6/gpu/scripts/run-x64-vmvga.sh)
