package com.veil.rear;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ImageDecoder;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.net.Uri;
import android.util.AtomicFile;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

/* loaded from: classes.dex */
enum SideBackground {
    DEFAULT("默认"),
    PURPLE("玫瑰紫"),
    BACKLIGHT("极夜逆光"),
    CUSTOM("自定义");

    final String label;

    SideBackground(String str) {
        this.label = str;
    }

    static void select(Context context, SideBackground sideBackground) {
        context.getSharedPreferences("frame", 0).edit().putString("sideBackground", sideBackground.name()).apply();
    }

    static SideBackground selected(Context context) {
        try {
            SideBackground valueOf = valueOf(context.getSharedPreferences("frame", 0).getString("sideBackground", DEFAULT.name()));
            return ((valueOf != CUSTOM || License.unlocked) && (valueOf != BACKLIGHT || Trial.open(context))) ? valueOf : DEFAULT;
        } catch (IllegalArgumentException e) {
            return DEFAULT;
        }
    }

    boolean available(Context context) {
        return this == BACKLIGHT ? Trial.open(context) : this != CUSTOM || (License.unlocked && customFile(context).isFile());
    }

    private static File customFile(Context context) {
        return new File(context.getNoBackupFilesDir(), "side-background.jpg");
    }

    static void importImage(Context context, Uri uri) throws IOException {
        Bitmap decodeBitmap = ImageDecoder.decodeBitmap(ImageDecoder.createSource(context.getContentResolver(), uri), new ImageDecoder.OnHeaderDecodedListener() { // from class: com.veil.rear.SideBackground$$ExternalSyntheticLambda0
            @Override // android.graphics.ImageDecoder.OnHeaderDecodedListener
            public final void onHeaderDecoded(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
                SideBackground.lambda$importImage$0(imageDecoder, imageInfo, source);
            }
        });
        AtomicFile atomicFile = new AtomicFile(customFile(context));
        try {
            try {
                FileOutputStream startWrite = atomicFile.startWrite();
                if (!decodeBitmap.compress(Bitmap.CompressFormat.JPEG, 94, startWrite)) {
                    throw new IOException("图片保存失败");
                }
                atomicFile.finishWrite(startWrite);
            } catch (IOException | RuntimeException e) {
                if (0 != 0) {
                    atomicFile.failWrite(null);
                }
                throw e;
            }
        } finally {
            decodeBitmap.recycle();
        }
    }

    static /* synthetic */ void lambda$importImage$0(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
        int width = imageInfo.getSize().getWidth();
        int height = imageInfo.getSize().getHeight();
        double min = Math.min(1.0d, 2400.0d / Math.max(width, height));
        imageDecoder.setTargetSize(Math.max(1, (int) (width * min)), Math.max(1, (int) (height * min)));
        imageDecoder.setAllocator(1);
    }

    Bitmap cover(Context context, int i, int i2, boolean z) {
        Bitmap load = load(context, z);
        if (load == null) {
            return null;
        }
        Bitmap createBitmap = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
        float f = i;
        float f2 = i2;
        RectF rectF = new RectF(0.0f, 0.0f, f, f2);
        if (this != BACKLIGHT) {
            float max = Math.max(f / load.getWidth(), f2 / load.getHeight());
            float width = load.getWidth() * max;
            float height = load.getHeight() * max;
            rectF.set((f - width) / 2.0f, (f2 - height) / 2.0f, (f + width) / 2.0f, (f2 + height) / 2.0f);
        }
        new Canvas(createBitmap).drawBitmap(load, (Rect) null, rectF, new Paint(2));
        load.recycle();
        return createBitmap;
    }

    Bitmap load(Context context, boolean z) {
        if (this == BACKLIGHT) {
            return Backlight.scene(z, false);
        }
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inSampleSize = z ? 4 : 1;
        if (this == CUSTOM) {
            if (customFile(context).isFile()) {
                return BitmapFactory.decodeFile(customFile(context).getPath(), options);
            }
            return null;
        }
        String str = "side-backgrounds/" + (this == PURPLE ? "img_home_gy_purple" : "img_home_bg") + ".webp";
        try {
            InputStream open = context.getAssets().open(str);
            try {
                Bitmap decodeStream = BitmapFactory.decodeStream(open, null, options);
                if (open != null) {
                    open.close();
                }
                return decodeStream;
            } finally {
            }
        } catch (IOException e) {
            Log.w("SideBackground", str, e);
            return null;
        }
    }
}
