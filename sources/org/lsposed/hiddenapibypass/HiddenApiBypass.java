package org.lsposed.hiddenapibypass;

import android.os.Build;
import android.util.Log;
import dalvik.system.VMRuntime;
import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Constructor;
import java.lang.reflect.Executable;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.lsposed.hiddenapibypass.Helper;
import sun.misc.Unsafe;

/* loaded from: classes.dex */
public final class HiddenApiBypass {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final String TAG = "HiddenApiBypass";
    private static final long artFieldBias;
    private static final long artFieldSize;
    private static final long artMethodBias;
    private static final long artMethodSize;
    private static final long artOffset;
    private static final long classOffset;
    private static final Map<String, ClassLoader> fieldClassLoaders = new HashMap();
    private static volatile long fieldDeclaringClassOffset = -1;
    private static volatile long fieldTypeOffset = -1;
    private static final long iFieldOffset;
    private static final boolean instanceFieldHandleSupported;
    private static final long methodOffset;
    private static final long methodsOffset;
    private static final long sFieldOffset;
    private static final boolean staticFieldHandleSupported;
    private static final Unsafe unsafe;

    static {
        try {
            boolean z = false;
            unsafe = (Unsafe) Unsafe.class.getDeclaredMethod("getUnsafe", new Class[0]).invoke(null, new Object[0]);
            long[] data = Helper.getCachedOffsetData();
            if (data == null) {
                data = readOffsetData(Helper.Executable.class, Helper.MethodHandle.class, Helper.Class.class);
                Helper.setCachedOffsetData(data);
            }
            methodOffset = data[0];
            classOffset = data[1];
            artOffset = data[2];
            methodsOffset = data[3];
            iFieldOffset = data[4];
            sFieldOffset = data[5];
            long[] rtData = readOffsetDataRT(artOffset, methodsOffset, iFieldOffset);
            artMethodSize = rtData[0];
            artMethodBias = rtData[1];
            artFieldSize = rtData[2];
            artFieldBias = rtData[3];
            instanceFieldHandleSupported = Build.VERSION.SDK_INT < 37 && isFieldHandleSupported("i", "j");
            if (Build.VERSION.SDK_INT < 37 && isFieldHandleSupported("s", "t")) {
                z = true;
            }
            staticFieldHandleSupported = z;
        } catch (ReflectiveOperationException e) {
            Log.e(TAG, "Initialize error", e);
            throw new ExceptionInInitializerError(e);
        }
    }

    private static long[] readOffsetData(Class<?> executableClass, Class<?> methodHandleClass, Class<?> classClass) throws ReflectiveOperationException {
        long iFieldOffset2;
        long sFieldOffset2;
        long methodOffset2 = unsafe.objectFieldOffset(executableClass.getDeclaredField("artMethod"));
        long classOffset2 = unsafe.objectFieldOffset(executableClass.getDeclaredField("declaringClass"));
        long artOffset2 = unsafe.objectFieldOffset(methodHandleClass.getDeclaredField("artFieldOrMethod"));
        long methodsOffset2 = unsafe.objectFieldOffset(classClass.getDeclaredField("methods"));
        try {
            iFieldOffset2 = unsafe.objectFieldOffset(classClass.getDeclaredField("fields"));
            sFieldOffset2 = iFieldOffset2;
        } catch (NoSuchFieldException e) {
            iFieldOffset2 = unsafe.objectFieldOffset(classClass.getDeclaredField("iFields"));
            sFieldOffset2 = unsafe.objectFieldOffset(classClass.getDeclaredField("sFields"));
            if (isMergedFields(iFieldOffset2)) {
                sFieldOffset2 = iFieldOffset2;
            }
        }
        return new long[]{methodOffset2, classOffset2, artOffset2, methodsOffset2, iFieldOffset2, sFieldOffset2};
    }

    private static long[] readOffsetDataRT(long artOffset2, long methodsOffset2, long iFieldOffset2) throws ReflectiveOperationException {
        Method mA = Helper.NeverCall.class.getDeclaredMethod("a", new Class[0]);
        Method mB = Helper.NeverCall.class.getDeclaredMethod("b", new Class[0]);
        mA.setAccessible(true);
        mB.setAccessible(true);
        MethodHandle mhA = MethodHandles.lookup().unreflect(mA);
        MethodHandle mhB = MethodHandles.lookup().unreflect(mB);
        long aAddr = unsafe.getLong(mhA, artOffset2);
        long bAddr = unsafe.getLong(mhB, artOffset2);
        long aMethods = unsafe.getLong(Helper.NeverCall.class, methodsOffset2);
        long artMethodSize2 = bAddr - aAddr;
        long artMethodBias2 = (aAddr - aMethods) - artMethodSize2;
        Field fI = Helper.NeverCall.class.getDeclaredField("i");
        Field fJ = Helper.NeverCall.class.getDeclaredField("j");
        fI.setAccessible(true);
        fJ.setAccessible(true);
        MethodHandle mhI = MethodHandles.lookup().unreflectGetter(fI);
        MethodHandle mhJ = MethodHandles.lookup().unreflectGetter(fJ);
        long iAddr = unsafe.getLong(mhI, artOffset2);
        long jAddr = unsafe.getLong(mhJ, artOffset2);
        long iFields = unsafe.getLong(Helper.NeverCall.class, iFieldOffset2);
        long artFieldSize2 = jAddr - iAddr;
        long artFieldBias2 = iAddr - iFields;
        return new long[]{artMethodSize2, artMethodBias2, artFieldSize2, artFieldBias2};
    }

    private static boolean isMergedFields(long fieldOffset) {
        long fields = unsafe.getLong(Helper.NeverCall.class, fieldOffset);
        return fields != 0 && unsafe.getInt(fields) == 4;
    }

    private static ClassLoader getFieldClassLoader(String path) {
        ClassLoader classLoader;
        synchronized (fieldClassLoaders) {
            classLoader = fieldClassLoaders.get(path);
            if (classLoader == null) {
                classLoader = new CoreOjClassLoader(path, HiddenApiBypass.class.getClassLoader());
                fieldClassLoaders.put(path, classLoader);
            }
        }
        return classLoader;
    }

    private static void ensureFieldOffsets() throws ReflectiveOperationException {
        if (fieldDeclaringClassOffset >= 0) {
            return;
        }
        synchronized (HiddenApiBypass.class) {
            if (fieldDeclaringClassOffset >= 0) {
                return;
            }
            ClassLoader bootClassloader = new CoreOjClassLoader();
            Class<?> fieldClass = bootClassloader.loadClass(Field.class.getName());
            long declaringClassOffset = unsafe.objectFieldOffset(fieldClass.getDeclaredField("declaringClass"));
            long typeOffset = unsafe.objectFieldOffset(fieldClass.getDeclaredField("type"));
            fieldTypeOffset = typeOffset;
            fieldDeclaringClassOffset = declaringClassOffset;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x005b, code lost:
    
        if (r26.equals(r7.getName()) != false) goto L14;
     */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 2 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static boolean isFieldHandleSupported(java.lang.String r25, java.lang.String r26) {
        /*
            r1 = r26
            r2 = 0
            java.lang.Class<org.lsposed.hiddenapibypass.Helper$NeverCall> r0 = org.lsposed.hiddenapibypass.Helper.NeverCall.class
            r3 = r25
            java.lang.reflect.Field r0 = r0.getDeclaredField(r3)     // Catch: java.lang.Throwable -> L7c
            r4 = r0
            java.lang.Class<org.lsposed.hiddenapibypass.Helper$NeverCall> r0 = org.lsposed.hiddenapibypass.Helper.NeverCall.class
            java.lang.reflect.Field r0 = r0.getDeclaredField(r1)     // Catch: java.lang.Throwable -> L7c
            r5 = r0
            r0 = 1
            r4.setAccessible(r0)     // Catch: java.lang.Throwable -> L7c
            r5.setAccessible(r0)     // Catch: java.lang.Throwable -> L7c
            java.lang.invoke.MethodHandles$Lookup r6 = java.lang.invoke.MethodHandles.lookup()     // Catch: java.lang.Throwable -> L7c
            java.lang.invoke.MethodHandle r6 = r6.unreflectGetter(r4)     // Catch: java.lang.Throwable -> L7c
            java.lang.invoke.MethodHandles$Lookup r7 = java.lang.invoke.MethodHandles.lookup()     // Catch: java.lang.Throwable -> L7c
            java.lang.invoke.MethodHandle r7 = r7.unreflectGetter(r5)     // Catch: java.lang.Throwable -> L7c
            r15 = r7
            sun.misc.Unsafe r7 = org.lsposed.hiddenapibypass.HiddenApiBypass.unsafe     // Catch: java.lang.Throwable -> L7c
            long r8 = org.lsposed.hiddenapibypass.HiddenApiBypass.artOffset     // Catch: java.lang.Throwable -> L7c
            long r17 = r7.getLong(r6, r8)     // Catch: java.lang.Throwable -> L7c
            sun.misc.Unsafe r7 = org.lsposed.hiddenapibypass.HiddenApiBypass.unsafe     // Catch: java.lang.Throwable -> L7c
            long r8 = org.lsposed.hiddenapibypass.HiddenApiBypass.artOffset     // Catch: java.lang.Throwable -> L7c
            long r11 = r7.getLong(r15, r8)     // Catch: java.lang.Throwable -> L7c
            sun.misc.Unsafe r7 = org.lsposed.hiddenapibypass.HiddenApiBypass.unsafe     // Catch: java.lang.Throwable -> L6d
            long r9 = org.lsposed.hiddenapibypass.HiddenApiBypass.artOffset     // Catch: java.lang.Throwable -> L6d
            r8 = r6
            r7.putLong(r8, r9, r11)     // Catch: java.lang.Throwable -> L6d
            java.lang.Class<java.lang.reflect.Field> r7 = java.lang.reflect.Field.class
            java.lang.reflect.Member r7 = java.lang.invoke.MethodHandles.reflectAs(r7, r6)     // Catch: java.lang.Throwable -> L6d
            java.lang.reflect.Field r7 = (java.lang.reflect.Field) r7     // Catch: java.lang.Throwable -> L6d
            java.lang.Class r8 = r7.getDeclaringClass()     // Catch: java.lang.Throwable -> L6d
            java.lang.Class<org.lsposed.hiddenapibypass.Helper$NeverCall> r9 = org.lsposed.hiddenapibypass.Helper.NeverCall.class
            if (r8 != r9) goto L61
            java.lang.String r8 = r7.getName()     // Catch: java.lang.Throwable -> L5e
            boolean r8 = r1.equals(r8)     // Catch: java.lang.Throwable -> L5e
            if (r8 == 0) goto L61
            goto L62
        L5e:
            r0 = move-exception
            r10 = r15
            goto L6f
        L61:
            r0 = r2
        L62:
            sun.misc.Unsafe r13 = org.lsposed.hiddenapibypass.HiddenApiBypass.unsafe     // Catch: java.lang.Throwable -> L7c java.lang.Throwable -> L7c java.lang.Throwable -> L7c
            long r8 = org.lsposed.hiddenapibypass.HiddenApiBypass.artOffset     // Catch: java.lang.Throwable -> L7c java.lang.Throwable -> L7c java.lang.Throwable -> L7c
            r14 = r6
            r10 = r15
            r15 = r8
            r13.putLong(r14, r15, r17)     // Catch: java.lang.Throwable -> L7c java.lang.Throwable -> L7c java.lang.Throwable -> L7c
            return r0
        L6d:
            r0 = move-exception
            r10 = r15
        L6f:
            sun.misc.Unsafe r19 = org.lsposed.hiddenapibypass.HiddenApiBypass.unsafe     // Catch: java.lang.Throwable -> L7c java.lang.Throwable -> L7c java.lang.Throwable -> L7c
            long r21 = org.lsposed.hiddenapibypass.HiddenApiBypass.artOffset     // Catch: java.lang.Throwable -> L7c java.lang.Throwable -> L7c java.lang.Throwable -> L7c
            r20 = r6
            r23 = r17
            r19.putLong(r20, r21, r23)     // Catch: java.lang.Throwable -> L7c java.lang.Throwable -> L7c java.lang.Throwable -> L7c
            throw r0     // Catch: java.lang.Throwable -> L7c java.lang.Throwable -> L7c java.lang.Throwable -> L7c
        L7c:
            r0 = move-exception
            goto L81
        L7e:
            r0 = move-exception
            r3 = r25
        L81:
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: org.lsposed.hiddenapibypass.HiddenApiBypass.isFieldHandleSupported(java.lang.String, java.lang.String):boolean");
    }

    public static Object newInstance(Class<?> clazz, Object... initargs) throws NoSuchMethodException, IllegalAccessException, InvocationTargetException, InstantiationException {
        Method stub = Helper.InvokeStub.class.getDeclaredMethod("invoke", Object[].class);
        Constructor<?> ctor = Helper.InvokeStub.class.getDeclaredConstructor(Object[].class);
        ctor.setAccessible(true);
        long methods = unsafe.getLong(clazz, methodsOffset);
        if (methods == 0) {
            throw new NoSuchMethodException("Cannot find matching constructor");
        }
        int numMethods = unsafe.getInt(methods);
        for (int i = 0; i < numMethods; i++) {
            long method = (i * artMethodSize) + methods + artMethodBias;
            unsafe.putLong(stub, methodOffset, method);
            if ("<init>".equals(stub.getName())) {
                unsafe.putLong(ctor, methodOffset, method);
                unsafe.putObject(ctor, classOffset, clazz);
                Class<?>[] params = ctor.getParameterTypes();
                if (Helper.checkArgsForInvokeMethod(params, initargs)) {
                    return ctor.newInstance(initargs);
                }
            }
        }
        throw new NoSuchMethodException("Cannot find matching constructor");
    }

    public static Object invoke(Class<?> clazz, Object thiz, String methodName, Object... args) throws NoSuchMethodException, InvocationTargetException, IllegalAccessException {
        if (thiz != null && !clazz.isInstance(thiz)) {
            throw new IllegalArgumentException("this object is not an instance of the given class");
        }
        Method stub = Helper.InvokeStub.class.getDeclaredMethod("invoke", Object[].class);
        stub.setAccessible(true);
        long methods = unsafe.getLong(clazz, methodsOffset);
        if (methods == 0) {
            throw new NoSuchMethodException("Cannot find matching method");
        }
        int numMethods = unsafe.getInt(methods);
        for (int i = 0; i < numMethods; i++) {
            long method = (i * artMethodSize) + methods + artMethodBias;
            unsafe.putLong(stub, methodOffset, method);
            if (methodName.equals(stub.getName())) {
                Class<?>[] params = stub.getParameterTypes();
                if (Helper.checkArgsForInvokeMethod(params, args)) {
                    return stub.invoke(thiz, args);
                }
            }
        }
        throw new NoSuchMethodException("Cannot find matching method");
    }

    public static List<Executable> getDeclaredMethods(Class<?> clazz) {
        if (clazz.isPrimitive() || clazz.isArray()) {
            return List.of();
        }
        try {
            Method mA = Helper.NeverCall.class.getDeclaredMethod("a", new Class[0]);
            mA.setAccessible(true);
            MethodHandle mh = MethodHandles.lookup().unreflect(mA);
            long methods = unsafe.getLong(clazz, methodsOffset);
            if (methods == 0) {
                return List.of();
            }
            int numMethods = unsafe.getInt(methods);
            List<Executable> list = new ArrayList<>(numMethods);
            for (int i = 0; i < numMethods; i++) {
                long method = (i * artMethodSize) + methods + artMethodBias;
                unsafe.putLong(mh, artOffset, method);
                Executable member = (Executable) MethodHandles.reflectAs(Executable.class, mh);
                list.add(member);
            }
            return list;
        } catch (IllegalAccessException | NoSuchMethodException e) {
            return List.of();
        }
    }

    public static Method getDeclaredMethod(Class<?> clazz, String methodName, Class<?>... parameterTypes) throws NoSuchMethodException {
        List<Executable> methods = getDeclaredMethods(clazz);
        for (Executable method : methods) {
            if (method.getName().equals(methodName) && (method instanceof Method)) {
                Class<?>[] expectedTypes = method.getParameterTypes();
                if (expectedTypes.length == parameterTypes.length) {
                    for (int i = 0; i < parameterTypes.length; i++) {
                        if (parameterTypes[i] != expectedTypes[i]) {
                            break;
                        }
                    }
                    return (Method) method;
                }
                continue;
            }
        }
        throw new NoSuchMethodException("Cannot find matching method");
    }

    public static Constructor<?> getDeclaredConstructor(Class<?> clazz, Class<?>... parameterTypes) throws NoSuchMethodException {
        List<Executable> methods = getDeclaredMethods(clazz);
        for (Executable method : methods) {
            if (method instanceof Constructor) {
                Class<?>[] expectedTypes = method.getParameterTypes();
                if (expectedTypes.length == parameterTypes.length) {
                    for (int i = 0; i < parameterTypes.length; i++) {
                        if (parameterTypes[i] != expectedTypes[i]) {
                            break;
                        }
                    }
                    return (Constructor) method;
                }
                continue;
            }
        }
        throw new NoSuchMethodException("Cannot find matching constructor");
    }

    public static List<Field> getInstanceFields(Class<?> clazz) {
        if (clazz.isPrimitive() || clazz.isArray()) {
            return List.of();
        }
        return !instanceFieldHandleSupported ? getFieldsFromClassLoader(clazz, false) : getFieldsFromMethodHandle(clazz, false);
    }

    private static List<Field> getFieldsFromMethodHandle(Class<?> clazz, boolean wantStatic) {
        try {
            Field stub = Helper.NeverCall.class.getDeclaredField(wantStatic ? "s" : "i");
            stub.setAccessible(true);
            MethodHandle mh = MethodHandles.lookup().unreflectGetter(stub);
            long fields = unsafe.getLong(clazz, wantStatic ? sFieldOffset : iFieldOffset);
            if (fields == 0) {
                return List.of();
            }
            int numFields = unsafe.getInt(fields);
            List<Field> list = new ArrayList<>(numFields);
            for (int i = 0; i < numFields; i++) {
                long field = (i * artFieldSize) + fields + artFieldBias;
                unsafe.putLong(mh, artOffset, field);
                Field member = (Field) MethodHandles.reflectAs(Field.class, mh);
                if (Modifier.isStatic(member.getModifiers()) == wantStatic) {
                    list.add(member);
                }
            }
            return list;
        } catch (IllegalAccessException | NoSuchFieldException e) {
            return List.of();
        }
    }

    private static List<Field> getFieldsFromClassLoader(Class<?> clazz, boolean wantStatic) {
        try {
            ensureFieldOffsets();
            Class<?> clonedClass = loadCloneClass(clazz);
            Field[] fields = clonedClass.getDeclaredFields();
            List<Field> list = new ArrayList<>(fields.length);
            for (Field field : fields) {
                unsafe.putObject(field, fieldDeclaringClassOffset, clazz);
                if (unsafe.getObject(field, fieldTypeOffset) == clonedClass) {
                    unsafe.putObject(field, fieldTypeOffset, clazz);
                }
                if (Modifier.isStatic(field.getModifiers()) == wantStatic) {
                    list.add(field);
                }
            }
            return list;
        } catch (LinkageError | ReflectiveOperationException | RuntimeException e) {
            return List.of();
        }
    }

    private static Class<?> loadCloneClass(Class<?> clazz) throws ClassNotFoundException {
        Class<?> clonedClass;
        String className = clazz.getName();
        for (String path : getFieldClassLoaderPaths()) {
            try {
                clonedClass = getFieldClassLoader(path).loadClass(className);
            } catch (ClassNotFoundException e) {
            }
            if (clonedClass != clazz) {
                return clonedClass;
            }
        }
        throw new ClassNotFoundException(className);
    }

    private static List<String> getFieldClassLoaderPaths() {
        String bootClassPath = CoreOjClassLoader.getBootClassPath();
        ArrayList<String> paths = new ArrayList<>();
        addFieldClassLoaderPath(paths, bootClassPath, "/system/framework/framework.jar");
        for (String path : bootClassPath.split(":")) {
            addFieldClassLoaderPath(paths, bootClassPath, path);
        }
        return paths;
    }

    private static void addFieldClassLoaderPath(ArrayList<String> paths, String bootClassPath, String path) {
        if (path.isEmpty() || paths.contains(path)) {
            return;
        }
        if (bootClassPath.equals(path) || bootClassPath.startsWith(path + ":") || bootClassPath.endsWith(":" + path) || bootClassPath.contains(":" + path + ":")) {
            paths.add(path);
        }
    }

    public static List<Field> getStaticFields(Class<?> clazz) {
        if (clazz.isPrimitive() || clazz.isArray()) {
            return List.of();
        }
        return !staticFieldHandleSupported ? getFieldsFromClassLoader(clazz, true) : getFieldsFromMethodHandle(clazz, true);
    }

    public static boolean setHiddenApiExemptions(String... signaturePrefixes) {
        try {
            Object runtime = invoke(VMRuntime.class, null, "getRuntime", new Object[0]);
            invoke(VMRuntime.class, runtime, "setHiddenApiExemptions", signaturePrefixes);
            return true;
        } catch (ReflectiveOperationException e) {
            Log.w(TAG, "setHiddenApiExemptions", e);
            return false;
        }
    }

    public static boolean addHiddenApiExemptions(String... signaturePrefixes) {
        Helper.signaturePrefixes.addAll(Arrays.asList(signaturePrefixes));
        String[] strings = new String[Helper.signaturePrefixes.size()];
        Helper.signaturePrefixes.toArray(strings);
        return setHiddenApiExemptions(strings);
    }

    public static boolean clearHiddenApiExemptions() {
        Helper.signaturePrefixes.clear();
        return setHiddenApiExemptions(new String[0]);
    }
}
