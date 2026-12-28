package com.veil.rear;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class CarCatalog {
    static final String DEFAULT = "E371-A1/111";
    private static List<Model> models;

    CarCatalog() {
    }

    static final class Paint {
        final String code;
        final String name;
        final String url;

        Paint(String str, String str2, String str3) {
            this.code = str;
            this.name = str2;
            this.url = str3;
        }
    }

    static final class Model {
        final String code;
        final boolean facesLeft;
        final String name;
        final List<Paint> paints = new ArrayList();
        final String pkg;

        Model(String str, String str2, boolean z, String str3) {
            this.code = str;
            this.name = str2;
            this.facesLeft = z;
            this.pkg = str3;
        }
    }

    static synchronized List<Model> models(Context context) {
        String[] strArr;
        InputStream open;
        synchronized (CarCatalog.class) {
            if (models != null) {
                return models;
            }
            ArrayList arrayList = new ArrayList();
            String[] strArr2 = {"car-cdn.json", "galaxy-cars.json"};
            int i = 0;
            int i2 = 0;
            while (true) {
                char c = 2;
                if (i2 < 2) {
                    String str = strArr2[i2];
                    try {
                        open = context.getAssets().open(str);
                    } catch (Exception e) {
                        e = e;
                        strArr = strArr2;
                    }
                    try {
                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                        byte[] bArr = new byte[8192];
                        while (true) {
                            int read = open.read(bArr);
                            if (read <= 0) {
                                break;
                            }
                            byteArrayOutputStream.write(bArr, i, read);
                        }
                        JSONArray jSONArray = new JSONObject(byteArrayOutputStream.toString("UTF-8")).getJSONArray("models");
                        int i3 = i;
                        while (i3 < jSONArray.length()) {
                            JSONObject jSONObject = jSONArray.getJSONObject(i3);
                            Model model = new Model(jSONObject.getString("code"), jSONObject.optString("name", jSONObject.getString("code")), jSONObject.optBoolean("facesLeft"), str.equals("galaxy-cars.json") ? "com.geelygalaxy.customer" : "com.lynkco.customer");
                            JSONArray jSONArray2 = jSONObject.getJSONArray("paints");
                            int i4 = i;
                            while (i4 < jSONArray2.length()) {
                                JSONArray jSONArray3 = jSONArray2.getJSONArray(i4);
                                strArr = strArr2;
                                try {
                                    model.paints.add(new Paint(jSONArray3.getString(i), jSONArray3.getString(1), jSONArray3.getString(2)));
                                    i4++;
                                    c = 2;
                                    strArr2 = strArr;
                                    i = 0;
                                } catch (Throwable th) {
                                    th = th;
                                    Throwable th2 = th;
                                    if (open != null) {
                                        try {
                                            open.close();
                                        } catch (Throwable th3) {
                                            th2.addSuppressed(th3);
                                        }
                                    }
                                    throw th2;
                                }
                            }
                            String[] strArr3 = strArr2;
                            char c2 = c;
                            arrayList.add(model);
                            i3++;
                            c = c2;
                            strArr2 = strArr3;
                            i = 0;
                        }
                        strArr = strArr2;
                        if (open != null) {
                            try {
                                open.close();
                            } catch (Exception e2) {
                                e = e2;
                                android.util.Log.w("CarCatalog", str, e);
                                i2++;
                                strArr2 = strArr;
                                i = 0;
                            }
                        }
                        i2++;
                        strArr2 = strArr;
                        i = 0;
                    } catch (Throwable th4) {
                        th = th4;
                        strArr = strArr2;
                    }
                } else {
                    models = arrayList;
                    return arrayList;
                }
            }
        }
    }

    static List<Model> models(Context context, String str) {
        if (!"com.geelygalaxy.customer".equals(str) && !"com.lynkco.customer".equals(str)) {
            return models(context);
        }
        ArrayList arrayList = new ArrayList();
        for (Model model : models(context)) {
            if (model.pkg.equals(str)) {
                arrayList.add(model);
            }
        }
        return arrayList;
    }

    static Model model(Context context, String str) {
        for (Model model : models(context)) {
            if (model.code.equals(str)) {
                return model;
            }
        }
        return null;
    }

    static boolean facesLeft(Context context, String str) {
        int indexOf = str.indexOf(47);
        Model model = indexOf < 0 ? null : model(context, str.substring(0, indexOf));
        return model != null && model.facesLeft;
    }

    static Paint paint(Context context, String str) {
        int indexOf = str.indexOf(47);
        Model model = indexOf < 0 ? null : model(context, str.substring(0, indexOf));
        if (model == null) {
            return null;
        }
        for (Paint paint : model.paints) {
            if (paint.code.equals(str.substring(indexOf + 1))) {
                return paint;
            }
        }
        return null;
    }

    static String neutral(Context context, String str) {
        char c;
        int indexOf = str.indexOf(47);
        Model model = indexOf < 0 ? null : model(context, str.substring(0, indexOf));
        if (model == null) {
            return null;
        }
        char c2 = 0;
        Paint paint = null;
        for (Paint paint2 : model.paints) {
            String str2 = paint2.name;
            if (str2.contains("深灰") || str2.contains("石墨")) {
                c = 4;
            } else if (!str2.contains("灰") || str2.contains("浅灰")) {
                c = str2.contains("黑") ? (char) 2 : (char) 0;
            } else {
                c = 3;
            }
            if (c > c2) {
                paint = paint2;
                c2 = c;
            }
        }
        if (paint == null) {
            return null;
        }
        return model.code + "/" + paint.code;
    }

    static File file(Context context, String str) {
        return new File(new File(context.getFilesDir(), "cars"), str.replaceAll("[^A-Za-z0-9-]", "_") + ".png");
    }

    static Bitmap cached(Context context, String str) {
        File file = file(context, str);
        if (file.isFile()) {
            return BitmapFactory.decodeFile(file.getPath());
        }
        return null;
    }

    static boolean download(Context context, String str) {
        File file = file(context, str);
        if (file.isFile()) {
            return true;
        }
        Paint paint = paint(context, str);
        if (paint == null) {
            return false;
        }
        File file2 = new File(file.getPath() + ".part");
        try {
            if (!file.getParentFile().isDirectory()) {
                file.getParentFile().mkdirs();
            }
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(paint.url).openConnection();
            httpURLConnection.setConnectTimeout(10000);
            httpURLConnection.setReadTimeout(20000);
            try {
                InputStream inputStream = httpURLConnection.getInputStream();
                try {
                    FileOutputStream fileOutputStream = new FileOutputStream(file2);
                    try {
                        byte[] bArr = new byte[32768];
                        while (true) {
                            int read = inputStream.read(bArr);
                            if (read <= 0) {
                                break;
                            }
                            fileOutputStream.write(bArr, 0, read);
                        }
                        fileOutputStream.close();
                        if (inputStream != null) {
                            inputStream.close();
                        }
                        httpURLConnection.disconnect();
                        if (BitmapFactory.decodeFile(file2.getPath()) != null && file2.renameTo(file)) {
                            android.util.Log.i("CarCatalog", "downloaded " + str);
                            return true;
                        }
                        file2.delete();
                        return false;
                    } finally {
                    }
                } finally {
                }
            } catch (Throwable th) {
                httpURLConnection.disconnect();
                throw th;
            }
        } catch (Exception e) {
            file2.delete();
            android.util.Log.w("CarCatalog", str + ": " + String.valueOf(e));
            return false;
        }
    }
}
