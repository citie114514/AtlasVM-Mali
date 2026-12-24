package com.luo.atlasvm.qemudbus;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;

/**
 * AtlasVM-Mali 扩展：自定义 QEMU 参数 + 多 CD-ROM 挂载 + 总开关。
 * 入口内置在「虚拟机设置」(VM configuration page) 里：打开该页时会叠加一条
 * 「Mali 高级设置」开关栏；点击文字打开编辑对话框，开关控制是否启用。
 */
public final class MaliExtras {
    private static final String ENABLED_FILE = "mali-enabled";
    private static final String EXTRA_ARGS_FILE = "mali-extra-args.conf";
    private static final String CDROM_PATH_FILE = "mali-cdrom.path";
    private static final String OVERLAY_TAG = "mali_extras_overlay";

    private MaliExtras() {}

    /** No-op kept for compatibility with earlier builds (entry moved into VM settings). */
    public static void install(final Activity activity) {}

    /** Called when the original VM configuration page is opened. */
    public static void onVmSettings(final Activity activity) {
        if (activity == null) return;
        try {
            View decor = activity.getWindow() != null ? activity.getWindow().getDecorView() : null;
            if (decor == null) return;
            decor.post(new Runnable() {
                @Override public void run() {
                    try { showOverlay(activity); } catch (Throwable t) { android.util.Log.e("MaliExtras", "showOverlay failed", t); }
                }
            });
        } catch (Throwable t) { android.util.Log.e("MaliExtras", "onVmSettings failed", t); }
    }

    /** Called when returning to the home page: removes the overlay bar. */
    public static void hideOverlay(final Activity activity) {
        if (activity == null) return;
        try {
            ViewGroup content = (ViewGroup) activity.findViewById(android.R.id.content);
            if (content == null) return;
            View v = content.findViewWithTag(OVERLAY_TAG);
            if (v != null && v.getParent() instanceof ViewGroup) {
                ((ViewGroup) v.getParent()).removeView(v);
            }
        } catch (Throwable ignored) {}
    }

    private static String readFile(File f) {
        if (f == null || !f.isFile()) return "";
        try {
            FileInputStream in = new FileInputStream(f);
            int len = (int) Math.min(f.length(), 65536);
            byte[] buf = new byte[len];
            int n = 0;
            while (n < len) {
                int r = in.read(buf, n, len - n);
                if (r < 0) break;
                n += r;
            }
            in.close();
            return new String(buf, 0, n, "UTF-8");
        } catch (Throwable t) {
            return "";
        }
    }

    private static void writeFile(File f, String s) {
        try {
            FileOutputStream out = new FileOutputStream(f);
            out.write(s.getBytes("UTF-8"));
            out.getFD().sync();
            out.close();
        } catch (Throwable ignored) {}
    }

    public static boolean isEnabled(Context ctx) {
        if (ctx == null) return true;
        try {
            String s = readFile(new File(ctx.getFilesDir(), ENABLED_FILE)).trim();
            if (s.length() == 0) return true; // 默认开启
            return !"false".equalsIgnoreCase(s);
        } catch (Throwable t) {
            return true;
        }
    }

    public static void setEnabled(Context ctx, boolean enabled) {
        if (ctx == null) return;
        try { writeFile(new File(ctx.getFilesDir(), ENABLED_FILE), enabled ? "true\n" : "false\n"); } catch (Throwable ignored) {}
    }

    /** Shows a dark bar with a Switch at the top of the VM settings page. */
    private static void showOverlay(final Activity activity) {
        final ViewGroup content = (ViewGroup) activity.findViewById(android.R.id.content);
        if (content == null) return;
        if (content.findViewWithTag(OVERLAY_TAG) != null) return;
        final float d = activity.getResources().getDisplayMetrics().density;

        LinearLayout bar = new LinearLayout(activity);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setTag(OVERLAY_TAG);
        bar.setBackgroundColor(0xE61F2933);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        int pad = (int) (10 * d);
        bar.setPadding(pad, pad, pad, pad);

        TextView label = new TextView(activity);
        label.setText("Mali 高级设置：自定义 QEMU 参数 / 多 CD-ROM");
        label.setTextColor(Color.WHITE);
        label.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        label.setSingleLine(true);
        bar.addView(label, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        Switch sw = new Switch(activity);
        sw.setChecked(isEnabled(activity));
        sw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean checked) {
                setEnabled(activity, checked);
                Toast.makeText(activity, checked ? "Mali 高级设置已开启（重启虚拟机后生效）" : "Mali 高级设置已关闭（重启虚拟机后生效）", Toast.LENGTH_SHORT).show();
            }
        });
        bar.addView(sw, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        bar.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { showDialog(activity); }
        });

        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.gravity = Gravity.TOP;
        lp.topMargin = (int) (56 * d); // 留出原版标题栏
        content.addView(bar, lp);
    }

    /** Opens the advanced settings dialog. */
    public static void showDialog(final Activity activity) {
        if (activity == null) return;
        final File extraFile = new File(activity.getFilesDir(), EXTRA_ARGS_FILE);
        final File isoFile = new File(activity.getFilesDir(), CDROM_PATH_FILE);
        final float d = activity.getResources().getDisplayMetrics().density;

        LinearLayout root = new LinearLayout(activity);
        root.setOrientation(LinearLayout.VERTICAL);
        int pad = (int) (16 * d);
        root.setPadding(pad, pad, pad, pad);

        TextView t1 = new TextView(activity);
        t1.setText("自定义 QEMU 参数（每行一个参数，追加到原版启动参数末尾；重启虚拟机后生效）");
        t1.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        root.addView(t1);

        final EditText extraEdit = new EditText(activity);
        extraEdit.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        extraEdit.setMinLines(3);
        extraEdit.setMaxLines(6);
        extraEdit.setHorizontallyScrolling(false);
        extraEdit.setText(readFile(extraFile).trim());
        extraEdit.setHint("-netdev\nuser,id=net1\n-device\ne1000,netdev=net1");
        root.addView(extraEdit);

        TextView t2 = new TextView(activity);
        t2.setText("CD-ROM ISO 路径（每行一个，可挂多个；留空 = 不挂载。第 1 个挂 IDE 副通道主设备，第 2 个挂从设备，第 3 个及以后经附加 AHCI 控制器；重启虚拟机后生效）");
        t2.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        t2.setPadding(0, pad / 2, 0, 0);
        root.addView(t2);

        final EditText isoEdit = new EditText(activity);
        isoEdit.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        isoEdit.setMinLines(2);
        isoEdit.setMaxLines(6);
        isoEdit.setHorizontallyScrolling(false);
        isoEdit.setText(trimLines(readFile(isoFile)));
        isoEdit.setHint("/sdcard/Download/a.iso\n/sdcard/Download/b.iso");
        root.addView(isoEdit);

        Button browse = new Button(activity);
        browse.setText("查找并添加 ISO...");
        browse.setAllCaps(false);
        browse.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { findIso(activity, isoEdit); }
        });
        root.addView(browse);

        AlertDialog.Builder b = new AlertDialog.Builder(activity);
        b.setTitle("AtlasVM-Mali 高级设置");
        b.setView(root);
        b.setPositiveButton("保存", new DialogInterface.OnClickListener() {
            @Override public void onClick(DialogInterface dlg, int which) {
                writeFile(extraFile, trimLines(extraEdit.getText().toString()));
                writeFile(isoFile, trimLines(isoEdit.getText().toString()));
                Toast.makeText(activity, "已保存，重启虚拟机后生效", Toast.LENGTH_LONG).show();
            }
        });
        b.setNegativeButton("取消", null);
        b.setNeutralButton("清空", new DialogInterface.OnClickListener() {
            @Override public void onClick(DialogInterface dlg, int which) {
                writeFile(extraFile, "");
                writeFile(isoFile, "");
                Toast.makeText(activity, "已清空自定义参数与 CD-ROM 列表", Toast.LENGTH_LONG).show();
            }
        });
        b.show();
    }

    /** Removes empty lines, trims each line, returns lines joined with \n (ends with \n if non-empty). */
    private static String trimLines(String s) {
        if (s == null) return "";
        String[] parts = s.split("\n");
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < parts.length; i++) {
            String t = parts[i].trim();
            if (t.length() == 0) continue;
            sb.append(t).append('\n');
        }
        return sb.toString();
    }

    private static void findIso(final Activity activity, final EditText target) {
        final Handler h = new Handler(Looper.getMainLooper());
        new Thread(new Runnable() {
            @Override public void run() {
                final ArrayList<String> found = new ArrayList<String>();
                try {
                    Process p = new ProcessBuilder("/system/bin/su", "-c",
                            "find /sdcard /storage /data/local/tmp -maxdepth 4 -type f -iname '*.iso' 2>/dev/null | head -30")
                            .redirectErrorStream(true).start();
                    BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream(), "UTF-8"));
                    String line;
                    while ((line = br.readLine()) != null) {
                        line = line.trim();
                        if (line.length() > 0 && !found.contains(line)) found.add(line);
                    }
                    br.close();
                    p.waitFor();
                } catch (Throwable ignored) {}
                h.post(new Runnable() {
                    @Override public void run() {
                        if (found.isEmpty()) {
                            Toast.makeText(activity, "未找到 .iso（可先 adb push 到 /sdcard/Download/ 再试）", Toast.LENGTH_LONG).show();
                            return;
                        }
                        final String[] arr = found.toArray(new String[found.size()]);
                        new AlertDialog.Builder(activity)
                                .setTitle("选择 ISO（选中后追加到列表）")
                                .setItems(arr, new DialogInterface.OnClickListener() {
                                    @Override public void onClick(DialogInterface dlg, int which) {
                                        String cur = target.getText().toString();
                                        if (cur.length() > 0 && !cur.endsWith("\n")) cur = cur + "\n";
                                        target.setText(cur + arr[which]);
                                        target.setSelection(target.getText().length());
                                    }
                                })
                                .setNegativeButton("取消", null)
                                .show();
                    }
                });
            }
        }).start();
    }

    /**
     * Called from patched QemuEnvironment.start(context, imagePath, startupArgs)
     * after normalizeStartupArgs().
     */
    public static String augmentStartupArgs(Context ctx, String startupArgs) {
        try {
            if (ctx == null) return startupArgs;
            File filesDir = ctx.getFilesDir();
            boolean enabled = isEnabled(ctx);
            String extra = readFile(new File(filesDir, EXTRA_ARGS_FILE));
            String isos = readFile(new File(filesDir, CDROM_PATH_FILE));
            return buildAugmentedArgs(startupArgs, enabled, extra, isos);
        } catch (Throwable t) {
            return startupArgs;
        }
    }

    /** Pure function: builds the final per-line argv list. */
    public static String buildAugmentedArgs(String startupArgs, boolean enabled, String extra, String isoText) {
        if (!enabled) return startupArgs == null ? "" : startupArgs;
        StringBuilder sb = new StringBuilder();
        if (startupArgs != null) sb.append(startupArgs);
        if (sb.length() > 0 && sb.charAt(sb.length() - 1) != '\n') sb.append('\n');

        String[] extraLines = extra == null ? new String[0] : extra.split("\n");
        for (int i = 0; i < extraLines.length; i++) {
            String line = extraLines[i].trim();
            if (line.length() == 0 || line.startsWith("#")) continue;
            sb.append(line).append('\n');
        }

        ArrayList<String> isos = new ArrayList<String>();
        String[] isoLines = isoText == null ? new String[0] : isoText.split("\n");
        for (int i = 0; i < isoLines.length; i++) {
            String t = isoLines[i].trim();
            if (t.length() == 0 || t.startsWith("#")) continue;
            if (!isos.contains(t)) isos.add(t);
        }

        boolean ahciAdded = false;
        for (int i = 0; i < isos.size(); i++) {
            String escaped = isos.get(i).replace(",", ",,");
            if (i == 0) {
                sb.append("-drive\n");
                sb.append("file=").append(escaped).append(",format=raw,if=ide,index=2,media=cdrom,readonly=on\n");
            } else if (i == 1) {
                sb.append("-drive\n");
                sb.append("file=").append(escaped).append(",format=raw,if=ide,index=3,media=cdrom,readonly=on\n");
            } else {
                if (!ahciAdded) {
                    sb.append("-device\nich9-ahci,id=mali_ahci\n");
                    ahciAdded = true;
                }
                int port = i - 2;
                sb.append("-drive\n");
                sb.append("file=").append(escaped).append(",format=raw,if=none,id=mali_cd").append(i).append(",media=cdrom,readonly=on\n");
                sb.append("-device\nide-cd,drive=mali_cd").append(i).append(",bus=mali_ahci.").append(port).append('\n');
            }
        }
        return sb.toString();
    }
}
