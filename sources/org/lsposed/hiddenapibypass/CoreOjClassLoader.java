package org.lsposed.hiddenapibypass;

import dalvik.system.PathClassLoader;
import java.lang.invoke.MethodHandle;
import java.lang.reflect.Executable;
import java.lang.reflect.Field;
import org.lsposed.hiddenapibypass.Helper;

/* loaded from: classes.dex */
final class CoreOjClassLoader extends PathClassLoader {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private final boolean useHelperStubs;

    static String getBootClassPath() {
        String bootClassPath = System.getProperty("java.boot.class.path", "");
        return bootClassPath;
    }

    private static String getCoreOjPath() {
        return getBootClassPath().split(":", 2)[0];
    }

    CoreOjClassLoader() {
        this(getCoreOjPath(), null, true);
    }

    CoreOjClassLoader(String path) {
        this(path, null, true);
    }

    CoreOjClassLoader(String path, ClassLoader parent) {
        this(path, parent, false);
    }

    private CoreOjClassLoader(String path, ClassLoader parent, boolean useHelperStubs) {
        super(path, parent);
        this.useHelperStubs = useHelperStubs;
    }

    @Override // java.lang.ClassLoader
    public Class<?> loadClass(String name) throws ClassNotFoundException {
        if (Object.class.getName().equals(name)) {
            return Object.class;
        }
        try {
            return findClass(name);
        } catch (ClassNotFoundException e) {
            if (!this.useHelperStubs) {
                return super.loadClass(name);
            }
            if (Executable.class.getName().equals(name)) {
                return Helper.Executable.class;
            }
            if (MethodHandle.class.getName().equals(name)) {
                return Helper.MethodHandle.class;
            }
            if (Class.class.getName().equals(name)) {
                return Helper.Class.class;
            }
            if (Field.class.getName().equals(name)) {
                return Helper.Field.class;
            }
            return super.loadClass(name);
        }
    }
}
