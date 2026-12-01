import brut.androlib.smali.SmaliDecoder;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import java.io.File;
import java.nio.file.Files;

public class BaksmaliTool {
    public static void main(String[] args) throws Exception {
        File zipFile = new File(args[0]);
        File dexFile = new File(args[1]);
        File outDir = new File(args[2]);
        outDir.mkdirs();
        byte[] bytes = Files.readAllBytes(dexFile.toPath());
        DexBackedDexFile dex = new DexBackedDexFile(bytes, 0);
        SmaliDecoder decoder = new SmaliDecoder(zipFile, false);
        decoder.decodeFile(dex, outDir);
        System.out.println("Disassembled to " + outDir.getAbsolutePath());
    }
}
