package com.veil.rear;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.AtomicFile;
import com.veil.rear.CarWidgetButtons;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class CarWidgetCache {
    private static final ExecutorService DISK = Executors.newSingleThreadExecutor();
    List<CarWidgetButtons.Button> buttons = new ArrayList();
    JSONObject data;
    private final File folder;
    Bitmap photo;
    final String pkg;

    CarWidgetCache(Context context, String str) {
        this.pkg = str;
        this.folder = new File(context.getNoBackupFilesDir(), "widget-cache/" + str);
        this.photo = BitmapFactory.decodeFile(new File(this.folder, "photo.png").getPath());
        try {
            JSONObject jSONObject = new JSONObject(new String(new AtomicFile(new File(this.folder, "state.json")).readFully(), StandardCharsets.UTF_8));
            this.data = jSONObject.optJSONObject("data");
            JSONArray jSONArray = jSONObject.getJSONArray("buttons");
            for (int i = 0; i < jSONArray.length(); i++) {
                Bitmap decodeFile = BitmapFactory.decodeFile(new File(this.folder, "icon" + i + ".png").getPath());
                if (decodeFile != null) {
                    this.buttons.add(CarWidgetButtons.Button.waiting(jSONArray.getJSONObject(i).getString("key"), jSONArray.getJSONObject(i).optString("label"), decodeFile));
                }
            }
        } catch (IOException | JSONException e) {
            this.buttons.clear();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:24:0x005e A[LOOP:0: B:22:0x0058->B:24:0x005e, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:27:0x006b  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x009c A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:37:0x009d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    void keep(final android.graphics.Bitmap r6, org.json.JSONObject r7, java.util.List<com.veil.rear.CarWidgetButtons.Button> r8) {
        /*
            Method dump skipped, instructions count: 247
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.CarWidgetCache.keep(android.graphics.Bitmap, org.json.JSONObject, java.util.List):void");
    }

    /* renamed from: lambda$keep$0$com-veil-rear-CarWidgetCache, reason: not valid java name */
    /* synthetic */ void m11lambda$keep$0$comveilrearCarWidgetCache(Bitmap bitmap) {
        write("photo.png", png(bitmap));
    }

    /* renamed from: lambda$keep$1$com-veil-rear-CarWidgetCache, reason: not valid java name */
    /* synthetic */ void m12lambda$keep$1$comveilrearCarWidgetCache(List list, byte[] bArr) {
        for (int i = 0; i < list.size(); i++) {
            write("icon" + i + ".png", png(((CarWidgetButtons.Button) list.get(i)).icon));
        }
        write("state.json", bArr);
    }

    private boolean same(List<CarWidgetButtons.Button> list) {
        if (list.size() != this.buttons.size()) {
            return false;
        }
        for (int i = 0; i < list.size(); i++) {
            if (!list.get(i).key.equals(this.buttons.get(i).key) || !list.get(i).label.equals(this.buttons.get(i).label) || !list.get(i).icon.sameAs(this.buttons.get(i).icon)) {
                return false;
            }
        }
        return true;
    }

    private static byte[] png(Bitmap bitmap) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        bitmap.compress(Bitmap.CompressFormat.PNG, 100, byteArrayOutputStream);
        return byteArrayOutputStream.toByteArray();
    }

    private void write(String str, byte[] bArr) {
        FileOutputStream fileOutputStream;
        this.folder.mkdirs();
        AtomicFile atomicFile = new AtomicFile(new File(this.folder, str));
        try {
            fileOutputStream = atomicFile.startWrite();
        } catch (IOException e) {
            e = e;
            fileOutputStream = null;
        }
        try {
            fileOutputStream.write(bArr);
            atomicFile.finishWrite(fileOutputStream);
        } catch (IOException e2) {
            e = e2;
            if (fileOutputStream != null) {
                atomicFile.failWrite(fileOutputStream);
            }
            Log.w("VeilWidget", "cache " + str, e);
        }
    }
}
