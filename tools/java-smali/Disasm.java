import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.DexFileFactory;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.MultiDexContainer;
import com.android.tools.smali.baksmali.Baksmali;
import com.android.tools.smali.baksmali.BaksmaliOptions;
import java.io.File;
import java.util.List;
public class Disasm {
    public static void main(String[] a) throws Exception {
        MultiDexContainer c = DexFileFactory.loadDexContainer(new File(a[0]), new Opcodes(34, 0));
        List names = c.getDexEntryNames();
        for (Object no : names) {
            DexBackedDexFile dex = c.getEntry((String) no).getDexFile();
            Baksmali.disassembleDexFile(dex, new File(a[1]), 4, new BaksmaliOptions());
        }
    }
}
