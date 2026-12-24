#include <vulkan/vulkan.h>
#include <dlfcn.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

static void* g_real;
static PFN_vkGetInstanceProcAddr g_real_gipa;
static PFN_vkGetPhysicalDeviceFeatures g_real_gpdf;
static PFN_vkGetPhysicalDeviceFeatures2 g_real_gpdf2;

static void ensure_real(void) {
    if (g_real) return;
    g_real = dlopen("libvulkan_panfrost_kbase.so", RTLD_LAZY | RTLD_LOCAL);
    if (!g_real) { fprintf(stderr, "[shim] dlopen failed: %s\n", dlerror()); return; }
    g_real_gipa = (PFN_vkGetInstanceProcAddr)dlsym(g_real, "vk_icdGetInstanceProcAddr");
    fprintf(stderr, "[shim] real ICD loaded gipa=%p\n", (void*)g_real_gipa);
}

static void fill_true(void *, size_t);
static void patch_features(VkPhysicalDeviceFeatures *f) {
    /* 先全填 true，再按已知必需项补 */
    for (size_t i = 0; i < sizeof(*f) / 4; i++) ((unsigned int*)f)[i] = 1u;
    f->robustBufferAccess = VK_TRUE;
    f->fullDrawIndexUint32 = VK_TRUE;
    f->imageCubeArray = VK_TRUE;
    f->independentBlend = VK_TRUE;
    f->geometryShader = VK_TRUE;
    f->sampleRateShading = VK_TRUE;
    f->dualSrcBlend = VK_TRUE;
    f->multiViewport = VK_TRUE;
    f->depthClamp = VK_TRUE;
    f->depthBiasClamp = VK_TRUE;
    f->fillModeNonSolid = VK_TRUE;
    f->samplerAnisotropy = VK_TRUE;
    f->textureCompressionBC = VK_TRUE;
    f->occlusionQueryPrecise = VK_TRUE;
    f->shaderImageGatherExtended = VK_TRUE;
    f->shaderSampledImageArrayDynamicIndexing = VK_TRUE;
    f->shaderClipDistance = VK_TRUE;
    f->shaderCullDistance = VK_TRUE;
    f->shaderInt64 = VK_TRUE;
    f->multiDrawIndirect = VK_TRUE;
}

static void fill_true(void *base, size_t size) {
    for (size_t off = 16; off + 4 <= size; off += 4)
        *(unsigned int*)((char*)base + off) = 1u;
}
static void patch_pnext(void *pNext) {
    for (VkBaseOutStructure *s = (VkBaseOutStructure*)pNext; s; s = s->pNext) {
        switch (s->sType) {
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_1_FEATURES: {
            VkPhysicalDeviceVulkan11Features *p = (VkPhysicalDeviceVulkan11Features*)s;
            p->shaderDrawParameters = VK_TRUE;
            break; }
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_2_FEATURES: {
            VkPhysicalDeviceVulkan12Features *p = (VkPhysicalDeviceVulkan12Features*)s;
            p->bufferDeviceAddress = VK_TRUE;
            p->descriptorIndexing = VK_TRUE;
            p->descriptorBindingSampledImageUpdateAfterBind = VK_TRUE;
            p->descriptorBindingUpdateUnusedWhilePending = VK_TRUE;
            p->descriptorBindingPartiallyBound = VK_TRUE;
            p->hostQueryReset = VK_TRUE;
            p->runtimeDescriptorArray = VK_TRUE;
            p->samplerMirrorClampToEdge = VK_TRUE;
            p->timelineSemaphore = VK_TRUE;
            p->uniformBufferStandardLayout = VK_TRUE;
            p->vulkanMemoryModel = VK_TRUE;
            break; }
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_3_FEATURES: {
            VkPhysicalDeviceVulkan13Features *p = (VkPhysicalDeviceVulkan13Features*)s;
            p->dynamicRendering = VK_TRUE;
            p->maintenance4 = VK_TRUE;
            p->shaderDemoteToHelperInvocation = VK_TRUE;
            p->shaderZeroInitializeWorkgroupMemory = VK_TRUE;
            p->synchronization2 = VK_TRUE;
            break; }
#ifdef VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_ROBUSTNESS_2_FEATURES_EXT
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_ROBUSTNESS_2_FEATURES_EXT: {
            VkPhysicalDeviceRobustness2FeaturesEXT *p = (VkPhysicalDeviceRobustness2FeaturesEXT*)s;
            p->robustBufferAccess2 = VK_TRUE;
            p->nullDescriptor = VK_TRUE;
            break; }
#endif
#ifdef VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_5_FEATURES_KHR
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_5_FEATURES_KHR: {
            VkPhysicalDeviceMaintenance5FeaturesKHR *p = (VkPhysicalDeviceMaintenance5FeaturesKHR*)s;
            p->maintenance5 = VK_TRUE;
            break; }
#endif
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_6_FEATURES: {
            VkPhysicalDeviceMaintenance6Features *p = (VkPhysicalDeviceMaintenance6Features*)s;
            p->maintenance6 = VK_TRUE; break; }
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_ROBUSTNESS_2_FEATURES_KHR: {
            VkPhysicalDeviceRobustness2FeaturesKHR *p = (VkPhysicalDeviceRobustness2FeaturesKHR*)s;
            p->robustBufferAccess2 = VK_TRUE; p->nullDescriptor = VK_TRUE; break; }
        default: break;
        }
    }
    /* 通用填满：DXVK 把这些 feature 结构连续摆在栈上，地址逐节点递减。
       先收集地址，再按「本节点到上一个（更高地址）节点」的长度填自己。 */
    char *arr[64]; int n = 0;
    for (VkBaseOutStructure *s = (VkBaseOutStructure*)pNext; s && n < 64; s = s->pNext)
        arr[n++] = (char*)s;
    if (n >= 2) {
        for (int i = 0; i < n; i++) {
            size_t sz = (i == 0) ? (size_t)(arr[0] - arr[1]) : (size_t)(arr[i-1] - arr[i]);
            if (sz >= 24 && sz <= 2048) fill_true(arr[i], sz);
        }
    }
}

static VKAPI_ATTR void VKAPI_CALL my_gpdf(VkPhysicalDevice pd, VkPhysicalDeviceFeatures *f) {
    if (g_real_gpdf) g_real_gpdf(pd, f);
    patch_features(f);
}
static VKAPI_ATTR void VKAPI_CALL my_gpdf2(VkPhysicalDevice pd, VkPhysicalDeviceFeatures2 *f) {
    fprintf(stderr, "[shim] gpdf2 called pNext=%p\n", f->pNext);
    { VkBaseOutStructure* t=(VkBaseOutStructure*)f->pNext; int n=0; while(t && n<24){ fprintf(stderr, "[shim]   sType=0x%x pNext=%p\n", (unsigned)t->sType, (void*)t->pNext); t=t->pNext; n++; } }
    if (g_real_gpdf2) g_real_gpdf2(pd, f);
    patch_features(&f->features);
    patch_pnext(f->pNext);
    if (f->pNext) fprintf(stderr, "[shim] after patch: node0 sType=0x%x word16=%u\n", (unsigned)((VkBaseOutStructure*)f->pNext)->sType, *(unsigned*)((char*)f->pNext+16));
}


#include "/tmp/supported_exts.inc"
static PFN_vkCreateDevice g_real_gdev;

static void clear_features(VkPhysicalDeviceFeatures *f) {
    f->robustBufferAccess = VK_FALSE;
    f->fullDrawIndexUint32 = VK_FALSE;
    f->imageCubeArray = VK_FALSE;
    f->independentBlend = VK_FALSE;
    f->geometryShader = VK_FALSE;
    f->sampleRateShading = VK_FALSE;
    f->dualSrcBlend = VK_FALSE;
    f->multiViewport = VK_FALSE;
    f->depthClamp = VK_FALSE;
    f->depthBiasClamp = VK_FALSE;
    f->fillModeNonSolid = VK_FALSE;
    f->samplerAnisotropy = VK_FALSE;
    f->textureCompressionBC = VK_FALSE;
    f->occlusionQueryPrecise = VK_FALSE;
    f->shaderImageGatherExtended = VK_FALSE;
    f->shaderSampledImageArrayDynamicIndexing = VK_FALSE;
    f->shaderClipDistance = VK_FALSE;
    f->shaderCullDistance = VK_FALSE;
    f->shaderInt64 = VK_FALSE;
    f->multiDrawIndirect = VK_FALSE;
}
static void clear_pnext(void *pNext) {
    for (VkBaseOutStructure *s = (VkBaseOutStructure*)pNext; s; s = s->pNext) {
        switch (s->sType) {
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_FEATURES_2:
            clear_features(&((VkPhysicalDeviceFeatures2*)s)->features); break;
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_1_FEATURES:
            ((VkPhysicalDeviceVulkan11Features*)s)->shaderDrawParameters = VK_FALSE; break;
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_2_FEATURES: {
            VkPhysicalDeviceVulkan12Features *p = (VkPhysicalDeviceVulkan12Features*)s;
            p->bufferDeviceAddress = VK_FALSE; p->descriptorIndexing = VK_FALSE;
            p->descriptorBindingSampledImageUpdateAfterBind = VK_FALSE;
            p->descriptorBindingUpdateUnusedWhilePending = VK_FALSE;
            p->descriptorBindingPartiallyBound = VK_FALSE; p->hostQueryReset = VK_FALSE;
            p->runtimeDescriptorArray = VK_FALSE; p->samplerMirrorClampToEdge = VK_FALSE;
            p->timelineSemaphore = VK_FALSE; p->uniformBufferStandardLayout = VK_FALSE;
            p->vulkanMemoryModel = VK_FALSE; break; }
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_3_FEATURES: {
            VkPhysicalDeviceVulkan13Features *p = (VkPhysicalDeviceVulkan13Features*)s;
            p->dynamicRendering = VK_FALSE; p->maintenance4 = VK_FALSE;
            p->shaderDemoteToHelperInvocation = VK_FALSE;
            p->shaderZeroInitializeWorkgroupMemory = VK_FALSE;
            p->synchronization2 = VK_FALSE; break; }
#ifdef VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_ROBUSTNESS_2_FEATURES_EXT
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_ROBUSTNESS_2_FEATURES_EXT: {
            VkPhysicalDeviceRobustness2FeaturesEXT *p = (VkPhysicalDeviceRobustness2FeaturesEXT*)s;
            p->robustBufferAccess2 = VK_FALSE; p->nullDescriptor = VK_FALSE; break; }
#endif
#ifdef VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_5_FEATURES_KHR
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_5_FEATURES_KHR:
            ((VkPhysicalDeviceMaintenance5FeaturesKHR*)s)->maintenance5 = VK_FALSE; break;
#endif
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_6_FEATURES:
            ((VkPhysicalDeviceMaintenance6Features*)s)->maintenance6 = VK_FALSE; break;
        case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_ROBUSTNESS_2_FEATURES_KHR:
            ((VkPhysicalDeviceRobustness2FeaturesKHR*)s)->robustBufferAccess2 = VK_FALSE;
            ((VkPhysicalDeviceRobustness2FeaturesKHR*)s)->nullDescriptor = VK_FALSE; break;
        default: break;
        }
    }
}
static VKAPI_ATTR VkResult VKAPI_CALL my_vkCreateDevice(VkPhysicalDevice pd, const VkDeviceCreateInfo *ci,
        const VkAllocationCallbacks *alloc, VkDevice *dev) {
    if (!g_real_gdev) return VK_ERROR_INITIALIZATION_FAILED;
    VkDeviceCreateInfo copy = *ci;
    fprintf(stderr, "[shim] vkCreateDevice called, extCount=%u\n", ci->enabledExtensionCount);
    for (uint32_t i = 0; i < ci->enabledExtensionCount && i < 64; i++)
        fprintf(stderr, "[shim]   ext: %s\n", ci->ppEnabledExtensionNames[i]);
    VkPhysicalDeviceFeatures feats;
    if (copy.pEnabledFeatures) { feats = *copy.pEnabledFeatures; clear_features(&feats); copy.pEnabledFeatures = &feats; }
    clear_pnext(copy.pNext);
    VkResult r = g_real_gdev(pd, &copy, alloc, dev);
    fprintf(stderr, "[shim] vkCreateDevice -> %d\n", (int)r);
    return r;
}

VKAPI_ATTR PFN_vkVoidFunction VKAPI_CALL vk_icdGetInstanceProcAddr(VkInstance inst, const char *name);
VKAPI_ATTR PFN_vkVoidFunction VKAPI_CALL vk_icdGetPhysicalDeviceProcAddr(VkInstance inst, const char *name);
VKAPI_ATTR VkResult VKAPI_CALL vk_icdNegotiateLoaderICDInterfaceVersion(uint32_t *ver);

VKAPI_ATTR PFN_vkVoidFunction VKAPI_CALL vk_icdGetInstanceProcAddr(VkInstance inst, const char *name) {
    ensure_real();
    if (!name) return NULL;
    if (strstr(name, "CreateDevice") || strstr(name, "Features"))
        fprintf(stderr, "[shim] gipa ask %s inst=%p\n", name, (void*)inst);
    if (!strcmp(name, "vkGetPhysicalDeviceFeatures")) {
        g_real_gpdf = (PFN_vkGetPhysicalDeviceFeatures)g_real_gipa(inst, name);
        return (PFN_vkVoidFunction)my_gpdf;
    }
    if (!strcmp(name, "vkCreateDevice")) {
        g_real_gdev = (PFN_vkCreateDevice)g_real_gipa(inst, name);
        return (PFN_vkVoidFunction)my_vkCreateDevice;
    }
    if (!strcmp(name, "vkGetPhysicalDeviceFeatures2") || !strcmp(name, "vkGetPhysicalDeviceFeatures2KHR")) {
        g_real_gpdf2 = (PFN_vkGetPhysicalDeviceFeatures2)g_real_gipa(inst, name);
        return (PFN_vkVoidFunction)my_gpdf2;
    }
    return g_real_gipa(inst, name);
}
VKAPI_ATTR PFN_vkVoidFunction VKAPI_CALL vk_icdGetPhysicalDeviceProcAddr(VkInstance inst, const char *name) {
    ensure_real();
    if (!name) return NULL;
    if (!strcmp(name, "vkCreateDevice")) {
        g_real_gdev = (PFN_vkCreateDevice)g_real_gipa(inst, name);
        fprintf(stderr, "[shim] pdpa: returning my_vkCreateDevice\n");
        return (PFN_vkVoidFunction)my_vkCreateDevice;
    }
    typedef PFN_vkVoidFunction (*fn_t)(VkInstance, const char*);
    fn_t f = (fn_t)dlsym(g_real, "vk_icdGetPhysicalDeviceProcAddr");
    if (!f) return NULL;
    return f(inst, name);
}
VKAPI_ATTR VkResult VKAPI_CALL vk_icdNegotiateLoaderICDInterfaceVersion(uint32_t *ver) {
    ensure_real();
    typedef VkResult (*fn_t)(uint32_t*);
    fn_t f = (fn_t)dlsym(g_real, "vk_icdNegotiateLoaderICDInterfaceVersion");
    return f ? f(ver) : VK_SUCCESS;
}

/* 尝试以 LD_PRELOAD 方式拦截 loader 的 vkCreateDevice */


static void zero_nodes(void *pNext) {
    char *arr[64]; int n = 0;
    for (VkBaseOutStructure *s = (VkBaseOutStructure*)pNext; s && n < 64; s = s->pNext)
        arr[n++] = (char*)s;
    for (int i = 0; i < n; i++) {
        size_t sz = (i == 0) ? (n > 1 ? (size_t)(arr[0] - arr[1]) : 128)
                             : (size_t)(arr[i-1] - arr[i]);
        if (sz < 24 || sz > 2048) sz = 128;
        for (size_t off = 16; off + 4 <= sz; off += 4)
            *(unsigned int*)(arr[i] + off) = 0u;
    }
}

VKAPI_ATTR VkResult VKAPI_CALL vkCreateDevice(VkPhysicalDevice pd, const VkDeviceCreateInfo *ci,
        const VkAllocationCallbacks *alloc, VkDevice *dev) {
    static PFN_vkCreateDevice real_ld = NULL;
    static const char **kept = NULL;
    if (!real_ld) real_ld = (PFN_vkCreateDevice)dlsym(RTLD_NEXT, "vkCreateDevice");
    if (!kept) kept = (const char**)malloc(sizeof(char*) * 256);
    uint32_t k = 0;
    for (uint32_t i = 0; i < ci->enabledExtensionCount; i++) {
        const char *n = ci->ppEnabledExtensionNames[i];
        for (int j = 0; PANVK_EXTS[j]; j++) {
            if (!strcmp(n, PANVK_EXTS[j])) { kept[k++] = n; break; }
        }
    }
    VkDeviceCreateInfo copy = *ci;
    copy.enabledExtensionCount = k;
    copy.ppEnabledExtensionNames = kept;
    VkPhysicalDeviceFeatures zf; memset(&zf, 0, sizeof(zf));
    if (copy.pEnabledFeatures) copy.pEnabledFeatures = &zf;
    zero_nodes((void*)copy.pNext);
    VkResult r = real_ld ? real_ld(pd, &copy, alloc, dev) : VK_ERROR_INITIALIZATION_FAILED;
    fprintf(stderr, "[shim] preload vkCreateDevice: asked %u kept %u -> %d\n",
            ci->enabledExtensionCount, k, (int)r);
    return r;
}
