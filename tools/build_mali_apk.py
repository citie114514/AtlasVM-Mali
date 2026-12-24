#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
build_mali_apk.py —— AtlasVM-Mali 一键构建脚本（Windows / macOS / Linux 通用，纯 Python 3）。

流程（全部基于公开源码 + 你自备的原版 AtlasVM APK）：

  1. 跑 tools/patch_atlasvm_mali.py：
       重建 assets/qemu-arm64-static.zip（改 qemu-dbus-start.sh 的 ICD / LD_PRELOAD，
       追加 panvk-kbase、panvk_shim、panvk_shim.json），并绕过 deploy() 的 zip 哈希校验。
  2. 用 apktool 解包上一步的 APK（只解 smali：apktool d -r），
     把 src/smali/ 下我们改过的 smali 覆盖进去。
  3. 编译 src/java 下的 Java 扩展（MaliInputHelper / MaliExtras）→ d8 → classes5.dex。
  4. 编译并运行 SmaliAssemble：把改过的 smali_classes3 重新汇编成 classes3.dex。
  5. 以第 1 步的 APK 为底，替换 classes3.dex、追加 classes5.dex → 重打包。
  6. zipalign + apksigner 签名，输出最终 APK。

依赖：JDK（java/javac/keytool）、Android SDK（build-tools 的 zipalign.exe / d8.jar /
apksigner.jar，platforms 里的 android.jar）、apktool.jar（--apktool 指定）。

用法：
  python tools/build_mali_apk.py \
      --orig   /path/to/AtlasVM-original.apk \
      --runtime /path/to/mali-runtime \
      --apktool /path/to/apktool.jar \
      --out dist/AtlasVM-Mali.apk

  --runtime 目录结构（见 src/README.md）：
      lib/libvulkan_panfrost_kbase.so    （panvk-kbase，来自 funnymdzz/mesa 的 kbase 构建）
      lib/libvulkan_panvk_shim.so        （由 src/native/vk_shim.c 编译）
      icd/panvk_shim.json                （src/icd/panvk_shim.json）
"""
import argparse
import glob
import hashlib
import os
import shutil
import subprocess
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def log(msg):
    print("[build] " + msg, flush=True)


def run(cmd, **kw):
    cmd = [str(c) for c in cmd]
    print("  $ " + " ".join(cmd), flush=True)
    subprocess.run(cmd, check=True, **kw)


def sha256_of(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def default_sdk():
    for env in ("ANDROID_HOME", "ANDROID_SDK_ROOT"):
        v = os.environ.get(env)
        if v and Path(v).is_dir():
            return Path(v)
    cand = Path(os.environ.get("LOCALAPPDATA", "")) / "Android" / "Sdk"
    if cand.is_dir():
        return cand
    return None


def pick_build_tools(sdk):
    bt_root = sdk / "build-tools"
    dirs = sorted([d for d in bt_root.iterdir() if d.is_dir()], key=lambda p: p.name)
    if not dirs:
        raise SystemExit("build-tools not found under %s" % bt_root)
    return dirs[-1]


def pick_android_jar(sdk):
    jars = sorted(glob.glob(str(sdk / "platforms" / "*" / "android.jar")))
    if not jars:
        raise SystemExit("android.jar not found under %s/platforms" % sdk)
    return Path(jars[-1])


def main():
    ap = argparse.ArgumentParser(description="Build AtlasVM-Mali from source")
    ap.add_argument("--orig", required=True, type=Path, help="原版 AtlasVM APK（自备，不随仓库分发）")
    ap.add_argument("--runtime", type=Path, default=ROOT / "runtime", help="Mali 运行时目录（lib/ + icd/）")
    ap.add_argument("--out", type=Path, default=ROOT / "dist" / "AtlasVM-Mali.apk")
    ap.add_argument("--work", type=Path, default=ROOT / "build")
    ap.add_argument("--sdk", type=Path, default=None, help="Android SDK 根目录（默认取 ANDROID_HOME）")
    ap.add_argument("--apktool", type=Path, default=None, help="apktool.jar 路径")
    ap.add_argument("--keystore", type=Path, default=None, help="签名 keystore（缺省自动生成 build/debug.keystore）")
    ap.add_argument("--ks-pass", default="android")
    ap.add_argument("--key-alias", default="androiddebugkey")
    args = ap.parse_args()

    orig = args.orig.resolve()
    runtime = args.runtime.resolve()
    work = args.work.resolve()
    out = args.out.resolve()
    work.mkdir(parents=True, exist_ok=True)
    out.parent.mkdir(parents=True, exist_ok=True)

    if not orig.is_file():
        raise SystemExit("找不到原版 APK: %s" % orig)
    for rel in ("lib/libvulkan_panfrost_kbase.so", "lib/libvulkan_panvk_shim.so", "icd/panvk_shim.json"):
        if not (runtime / rel).is_file():
            raise SystemExit("runtime 缺少 %s（目录: %s）" % (rel, runtime))

    java = shutil.which("java") or "java"
    javac = shutil.which("javac") or "javac"
    keytool = shutil.which("keytool") or "keytool"

    sdk = (args.sdk.resolve() if args.sdk else default_sdk())
    if not sdk or not sdk.is_dir():
        raise SystemExit("找不到 Android SDK，请用 --sdk 指定")
    bt = pick_build_tools(sdk)
    android_jar = pick_android_jar(sdk)
    zipalign = bt / ("zipalign.exe" if os.name == "nt" else "zipalign")
    d8_jar = bt / "lib" / "d8.jar"
    apksigner_jar = bt / "lib" / "apksigner.jar"

    apktool = args.apktool
    if apktool is None:
        env = os.environ.get("APKTOOL_JAR")
        if env:
            apktool = Path(env)
        elif (ROOT / "tools" / "apktool.jar").is_file():
            apktool = ROOT / "tools" / "apktool.jar"
    if not apktool or not Path(apktool).is_file():
        raise SystemExit("找不到 apktool.jar，请用 --apktool 指定（或设置 APKTOOL_JAR）")
    apktool = Path(apktool).resolve()

    keystore = (args.keystore.resolve() if args.keystore else work / "debug.keystore")
    if not keystore.is_file():
        log("生成 debug keystore: %s" % keystore)
        run([keytool, "-genkeypair", "-keystore", keystore, "-alias", args.key_alias,
             "-storepass", args.ks_pass, "-keypass", args.ks_pass,
             "-dname", "CN=Android Debug,O=Android,C=US",
             "-keyalg", "RSA", "-keysize", "2048", "-validity", "10000"])

    # ---------- 1. 运行时 / GPU 补丁 ----------
    log("[1/7] 运行时补丁（panvk-kbase + panvk_shim + 绕过 zip 哈希校验）")
    base_raw = work / "base-unsigned.apk"
    run([sys.executable, ROOT / "tools" / "patch_atlasvm_mali.py",
         orig, runtime, base_raw, work / "patch"])

    # ---------- 2. apktool 解包（只解 smali） ----------
    log("[2/7] apktool 解包 base APK")
    decoded = work / "decoded"
    if decoded.exists():
        shutil.rmtree(decoded)
    run([java, "-Xmx2g", "-jar", apktool, "d", "-f", "-r", "-o", decoded, base_raw])

    # ---------- 3. 覆盖改过的 smali ----------
    log("[3/7] 覆盖 src/smali 下的改版 smali")
    src_smali = ROOT / "src" / "smali" / "smali_classes3"
    n = 0
    for f in sorted(src_smali.rglob("*.smali")):
        dst = decoded / "smali_classes3" / f.relative_to(src_smali)
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(f, dst)
        n += 1
        log("    overlay " + str(f.relative_to(src_smali)))
    if n == 0:
        raise SystemExit("src/smali 为空")

    # ---------- 4. 编译 Java 扩展 ----------
    log("[4/7] javac + d8 编译 MaliExtras / MaliInputHelper -> classes5.dex")
    jdir = ROOT / "src" / "java"
    sources = [jdir / "com" / "luo" / "atlasvm" / "qemudbus" / "MaliExtras.java",
               jdir / "com" / "luo" / "atlasvm" / "qemudbus" / "MaliInputHelper.java",
               jdir / "stub" / "com" / "luo" / "atlasvm" / "qemudbus" / "MainActivity.java"]
    hclasses = work / "helper_classes"
    if hclasses.exists():
        shutil.rmtree(hclasses)
    hclasses.mkdir(parents=True)
    run([javac, "-encoding", "UTF-8", "-nowarn", "-source", "8", "-target", "8",
         "-cp", android_jar, "-d", hclasses] + sources)
    hdex = work / "helper_dex"
    if hdex.exists():
        shutil.rmtree(hdex)
    hdex.mkdir(parents=True)
    # stub MainActivity 只用于编译期（提供 KeyboardDisplayView.InputListener 签名），
    # 不能进 dex：真正的 MainActivity 在 classes3.dex 里。
    class_files = [c for c in sorted(hclasses.rglob("*.class"))
                   if not c.name.startswith("MainActivity")]
    run([java, "-cp", d8_jar, "com.android.tools.r8.D8", "--min-api", "26",
         "--lib", android_jar, "--output", hdex] + class_files)
    classes5 = hdex / "classes.dex"
    if not classes5.is_file():
        raise SystemExit("d8 没有产出 classes.dex")

    # ---------- 5. 汇编 smali_classes3 -> classes3.dex ----------
    log("[5/7] SmaliAssemble 重新汇编 smali_classes3")
    saclasses = work / "smaliassemble"
    if saclasses.exists():
        shutil.rmtree(saclasses)
    saclasses.mkdir(parents=True)
    run([javac, "-encoding", "UTF-8", "-nowarn", "-cp", apktool, "-d", saclasses,
         jdir / "SmaliAssemble.java"])
    classes3_new = work / "classes3_new.dex"
    cp = str(saclasses) + os.pathsep + str(apktool)
    run([java, "-Xmx3g", "-cp", cp, "SmaliAssemble", decoded / "smali_classes3", classes3_new])

    # ---------- 6. 重打包 ----------
    log("[6/7] 重打包（替换 classes3.dex，追加 classes5.dex）")
    raw = work / "final-raw.apk"
    c3 = classes3_new.read_bytes()
    c5 = classes5.read_bytes()
    with zipfile.ZipFile(base_raw) as zin, zipfile.ZipFile(raw, "w") as zout:
        for info in zin.infolist():
            name = info.filename
            if name in ("classes3.dex", "classes5.dex"):
                continue
            data = zin.read(name)
            zi = zipfile.ZipInfo(name, date_time=info.date_time)
            zi.compress_type = info.compress_type
            zi.external_attr = info.external_attr
            zi.internal_attr = info.internal_attr
            zi.create_system = info.create_system
            zout.writestr(zi, data)
        for name, data in (("classes3.dex", c3), ("classes5.dex", c5)):
            zi = zipfile.ZipInfo(name, date_time=(2026, 12, 19, 0, 0, 0))
            zi.compress_type = zipfile.ZIP_DEFLATED
            zout.writestr(zi, data)

    # ---------- 7. 对齐 + 签名 ----------
    log("[7/7] zipalign + apksigner")
    aligned = work / "final-aligned.apk"
    run([zipalign, "-f", "-p", "4", raw, aligned])
    run([java, "-jar", apksigner_jar, "sign",
         "--ks", keystore, "--ks-pass", "pass:" + args.ks_pass,
         "--key-pass", "pass:" + args.ks_pass, "--ks-key-alias", args.key_alias,
         "--min-sdk-version", "30", "--out", out, aligned])
    run([java, "-jar", apksigner_jar, "verify", "--print-certs", out])

    log("完成: %s" % out)
    log("size = %d bytes" % out.stat().st_size)
    log("sha256 = %s" % sha256_of(out))


if __name__ == "__main__":
    main()
