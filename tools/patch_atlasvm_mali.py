#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
patch_atlasvm_mali.py —— 在 AtlasVM 原版 APK 上做“最小二改”：
只替换 Vulkan/GPU 后端（Turnip → panvk-kbase + panvk_shim），其余 UI / D-Bus 显示 / 音频 / 输入 / 网络全部保留原样。

做三件事：
  1) 重建内嵌的 assets/qemu-arm64-static.zip：加入 libvulkan_panfrost_kbase.so、libvulkan_panvk_shim.so、
     icd/panvk_shim.json，并把 qemu-dbus-start.sh 里的 ICD 指向 panvk_shim.json、给 qemu-launcher 加 LD_PRELOAD。
  2) 二进制补丁 classes3.dex：把 deploy() 中 zip 哈希校验的 if-eqz 改成 goto +0（4 字节），并重算 dex 头校验。
  3) 用新 dex + 新 asset 重打包 APK（其余条目原样保留），zipalign + apksigner 重新签名。
"""
import hashlib, os, re, shutil, struct, sys, zipfile

ORIG_APK = sys.argv[1] if len(sys.argv) > 1 else "AtlasVM-original.apk"
MALI_DIR = sys.argv[2] if len(sys.argv) > 2 else "runtime"
OUT_APK  = sys.argv[3] if len(sys.argv) > 3 else "build/base-unsigned.apk"
WORK     = sys.argv[4] if len(sys.argv) > 4 else "build/patch"

ADD_FILES = [
    ("lib/libvulkan_panfrost_kbase.so", 0o100755),
    ("lib/libvulkan_panvk_shim.so",     0o100755),
    ("icd/panvk_shim.json",             0o100644),
]

def patch_start_script(txt: str) -> str:
    assert "icd/turnip.json" in txt
    txt = txt.replace(
        'export VK_ICD_FILENAMES="$PWD/icd/turnip.json"\n',
        '# [Mali 二改] Vulkan 后端：panvk-kbase + panvk_shim（其余逻辑保持原版）\n'
        'export VK_ICD_FILENAMES="$PWD/icd/panvk_shim.json"\n'
        'export VK_DRIVER_FILES="$VK_ICD_FILENAMES"\n', 1)
    old = 'QEMU_LAUNCH_TARGET="$QEMU_LAUNCH_TARGET" ./qemu-launcher -L . "$@" \\\n'
    new = ('LD_PRELOAD="$QEMU_HOME/lib/libvulkan_panvk_shim.so" '
           'QEMU_LAUNCH_TARGET="$QEMU_LAUNCH_TARGET" ./qemu-launcher -L . "$@" \\\n')
    assert old in txt
    return txt.replace(old, new, 1)

def main():
    os.makedirs(WORK, exist_ok=True)
    zin = zipfile.ZipFile(ORIG_APK)
    old_zip = zin.read("assets/qemu-arm64-static.zip")
    old_sha = hashlib.sha256(old_zip).hexdigest()
    print("[1] 原运行时 zip sha256 =", old_sha)

    qz = zipfile.ZipFile(__import__("io").BytesIO(old_zip))
    pz = os.path.join(WORK, "qemu-arm64-static.zip")
    with zipfile.ZipFile(pz, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as zo:
        for info in qz.infolist():
            data = qz.read(info.filename)
            if info.filename == "qemu-dbus-start.sh":
                data = patch_start_script(data.decode("utf-8")).encode("utf-8")
                print("    已改写 qemu-dbus-start.sh")
            zi = zipfile.ZipInfo(info.filename, date_time=info.date_time)
            zi.compress_type = info.compress_type
            zi.external_attr = info.external_attr
            zi.internal_attr = info.internal_attr
            zi.create_system = info.create_system
            zo.writestr(zi, data)
        for rel, mode in ADD_FILES:
            src = os.path.join(MALI_DIR, rel)
            data = open(src, "rb").read()
            zi = zipfile.ZipInfo(rel, date_time=(2026, 12, 19, 0, 0, 0))
            zi.compress_type = zipfile.ZIP_DEFLATED
            zi.external_attr = (mode << 16)
            zi.create_system = 3
            zo.writestr(zi, data)
            print("    + %-38s %10d bytes" % (rel, len(data)))
    new_zip = open(pz, "rb").read()
    new_sha = hashlib.sha256(new_zip).hexdigest()
    print("[2] 新运行时 zip sha256 =", new_sha, " size =", len(new_zip))

    # --- 绕过 classes3.dex 里的 zip 哈希校验（不碰字符串表，避免 dex 校验/排序问题）---
    # dexdump 显示 QemuEnvironment.deploy()：
    #   050fce invoke-virtual {v0, v5}, String.equals
    #   050fd4 move-result v6
    #   050fd6 if-eqz v6, 01a5   ← 不相等就跳到抛 IOException
    # 把该 if-eqz 原位改成 goto 0055（4 字节：28 02 00 00 = goto +2; nop），相等与否都继续部署。
    dex_files = {n: zin.read(n) for n in zin.namelist() if n.endswith(".dex")}
    d2 = bytearray(dex_files["classes3.dex"])
    OFF = 0x050FD6
    assert bytes(d2[OFF:OFF+4]) == bytes.fromhex("38065201"), bytes(d2[OFF:OFF+4]).hex()
    d2[OFF:OFF+4] = bytes.fromhex("28020000")  # goto 0055（+2），另 2 字节 nop
    # 改了 dex 内容必须重算 dex 头部校验：sha1 签名(offset 12..31) 与 adler32 校验和(offset 8)
    import hashlib as _hl, zlib, struct as _st
    _st.pack_into('<I', d2, 8, 0)
    d2[12:32] = _hl.sha1(bytes(d2[32:])).digest()
    _st.pack_into('<I', d2, 8, zlib.adler32(bytes(d2[12:])) & 0xffffffff)
    dex_files["classes3.dex"] = bytes(d2)
    print("    classes3.dex@0x%X: if-eqz -> goto 0055；头部校验重算 adler32=%08x" % (OFF, _st.unpack_from('<I', d2, 8)[0]))

    # --- 写出未签名 APK：其余条目原样复制，仅替换 asset 与 classes3.dex ---
    raw = os.path.join(WORK, "unsigned-raw.apk")
    with zipfile.ZipFile(raw, "w") as zo:
        for info in zin.infolist():
            name = info.filename
            if name == "assets/qemu-arm64-static.zip":
                data = new_zip
            elif name in dex_files:
                data = dex_files[name]
            else:
                data = zin.read(name)
            zi = zipfile.ZipInfo(name, date_time=info.date_time)
            zi.compress_type = info.compress_type
            zi.external_attr = info.external_attr
            zi.internal_attr = info.internal_attr
            zi.create_system = info.create_system
            zo.writestr(zi, data)
    print("[4] 未签名 APK:", raw, os.path.getsize(raw), "bytes")
    shutil.copyfile(raw, OUT_APK)
    open(os.path.join(WORK, "new_sha256.txt"), "w").write(new_sha + "\n")
    print("[5] 输出:", OUT_APK)

if __name__ == "__main__":
    main()
