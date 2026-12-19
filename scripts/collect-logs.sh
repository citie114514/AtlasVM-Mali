#!/usr/bin/env bash
# collect-logs.sh —— 一键收集 AtlasVM-Mali 启动/运行日志（需要 adb 与设备 root）
set -u
PKG="com.luo.atlasvm.qemudbus"
BASE="/data/user/0/$PKG"
QDIR="$BASE/files/qemu"
ADB="adb"
if [ -n "${ANDROID_SERIAL:-}" ]; then ADB="adb -s $ANDROID_SERIAL"; fi
OUT="${1:-atlasvm-mali-logs-$(date +%Y%m%d-%H%M%S)}"
mkdir -p "$OUT" || exit 1
echo "[*] 输出目录: $OUT"

# 设备 root 可用性
if ! $ADB shell "su -c id" 2>/dev/null | grep -q 'uid=0'; then
  echo "[!] 无法通过 adb shell su -c 获取 root（uid!=0）。请确认已连接设备、root 管理器已授权 shell。"
  echo "[!] 仍会尝试收集无需 root 的 logcat/props。"
  ROOT=0
else
  ROOT=1
fi

# 读取 root 文件（用 base64 避免 shell 管道/终端编码问题）
grab_root() {
  local remote="$1" localf="$2"
  if [ "$ROOT" = 1 ]; then
    $ADB exec-out "su -c 'test -r \"$remote\" && cat \"$remote\" || echo \"[collect-logs] 读取失败或文件不存在: $remote\"'" > "$OUT/$localf" 2>/dev/null
  fi
}

if [ "$ROOT" = 1 ]; then
  grab_root "$QDIR/runtime/qemu.log" qemu.log
  grab_root "$QDIR/runtime/dbus.log" dbus.log
  grab_root "$QDIR/runtime/qemu.pid" qemu.pid
  grab_root "$QDIR/runtime/dbus.pid" dbus.pid
  grab_root "$QDIR/qemu-vm-image.path" qemu-vm-image.path
  grab_root "$QDIR/qemu-start-args.conf" qemu-start-args.conf
  grab_root "$BASE/files/vm-setup.properties" vm-setup.properties
  grab_root "$QDIR/.apk-bundle.sha256" apk-bundle.sha256
  $ADB exec-out "su -c 'ps -A -o PID,RSS,PPID,ARGS | grep -E \"qemu-system|ld-linux|dbus-daemon-android|com.luo.atlasvm.qemudbus\" | grep -v grep'" > "$OUT/processes.txt" 2>/dev/null
  $ADB exec-out "su -c 'ls -laZ \"$BASE/files\" \"$QDIR\" \"$QDIR/runtime\" \"$QDIR/icd\" 2>&1'" > "$OUT/runtime-files.txt" 2>/dev/null
  $ADB exec-out "su -c 'ls -lZ /dev/mali0 2>&1; echo; getprop ro.product.model; getprop ro.board.platform; getprop ro.product.cpu.abi; getprop ro.build.version.release; getprop ro.build.version.sdk'" > "$OUT/props.txt" 2>/dev/null
else
  $ADB shell "getprop ro.product.model; getprop ro.board.platform; getprop ro.product.cpu.abi; getprop ro.build.version.release; getprop ro.build.version.sdk" > "$OUT/props.txt" 2>/dev/null
fi

# logcat：相关进程/关键字 + crash buffer
$ADB logcat -d -v time 2>/dev/null | grep -E 'AtlasVM|QemuDbusClient|QemuAudioPlayer|QemuEnvironment|AndroidRuntime|FATAL EXCEPTION|VerifyError|com\.luo\.atlasvm' > "$OUT/logcat-atlasvm.txt"
$ADB logcat -b crash -d -v time > "$OUT/logcat-crash.txt" 2>/dev/null

echo
echo "===== 收集完成: $OUT ====="
for f in qemu.log dbus.log logcat-atlasvm.txt logcat-crash.txt processes.txt props.txt runtime-files.txt; do
  [ -f "$OUT/$f" ] && printf '  %-22s %8s bytes\n' "$f" "$(wc -c < "$OUT/$f" 2>/dev/null || echo '?')"
done
echo
echo "----- qemu.log 末尾 30 行 -----"
if [ -s "$OUT/qemu.log" ]; then tail -n 30 "$OUT/qemu.log"; else echo "（无 qemu.log 或为空：启动可能停在应用/部署阶段，请看 logcat-atlasvm.txt 与 logcat-crash.txt）"; fi
echo
echo "----- logcat 关键行（末尾 15 行）-----"
if [ -s "$OUT/logcat-atlasvm.txt" ]; then tail -n 15 "$OUT/logcat-atlasvm.txt"; else echo "（无相关 logcat）"; fi
