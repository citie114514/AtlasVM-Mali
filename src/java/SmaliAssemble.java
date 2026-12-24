import brut.androlib.src.SmaliBuilder;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

public class SmaliAssemble {
    public static void main(String[] args) throws Exception {
        File smaliDir = new File(args[0]);
        File outDex = new File(args[1]);
        int api = 28;
        DexBuilder dexBuilder = new DexBuilder(new Opcodes(api, 0));
        SmaliBuilder builder = new SmaliBuilder(smaliDir, api);
        List<File> files = new ArrayList<>();
        collect(smaliDir, files);
        for (File f : files) {
            String rel = smaliDir.toURI().relativize(f.toURI()).getPath();
            builder.buildFile(rel, dexBuilder);
        }
        dexBuilder.writeTo(new FileDataStore(outDex));
        System.out.println("assembled " + files.size() + " smali files -> " + outDex + " (" + outDex.length() + " bytes)");
    }
    static void collect(File dir, List<File> out) {
        File[] fs = dir.listFiles();
        if (fs == null) return;
        for (File f : fs) {
            if (f.isDirectory()) collect(f, out);
            else if (f.getName().endsWith(".smali")) out.add(f);
        }
    }
}
