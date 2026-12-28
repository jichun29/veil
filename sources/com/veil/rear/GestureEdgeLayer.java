package com.veil.rear;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Rect;
import android.graphics.Region;
import android.hardware.display.DisplayManager;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.Process;
import android.os.RemoteException;
import android.view.Display;
import android.view.InputChannel;
import android.view.InputEvent;
import android.view.InputEventReceiver;
import android.view.MotionEvent;
import android.view.SurfaceControl;
import android.view.View;
import android.view.WindowManager;
import com.veil.rear.GestureEdgeLayer;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.Objects;
import java.util.function.Consumer;
import org.lsposed.hiddenapibypass.HiddenApiBypass;

/* loaded from: classes.dex */
final class GestureEdgeLayer {
    private static final float AXIS_SLOP = 14.0f;
    private static final String CALLBACK_DESCRIPTOR = "com.veil.rear.IGestureCallback";
    private static final int CALLBACK_EVENT = 1;
    private static final int CALLBACK_TOUCH = 2;
    private static final String CHANNEL_NAME = "VeilRear gesture channel";
    private static final String CONNECTION_DESCRIPTOR = "moe.shizuku.server.IShizukuServiceConnection";
    private static final float HOME_START = 48.0f;
    private static final int HOST_FLAGS = 280;
    private static final int INPUT_FLAGS = 40;
    private static final String SERVICE_DESCRIPTOR = "moe.shizuku.server.IShizukuService";
    private static final String TAG = "LynkGesture";
    private static final int TOP_LAYER = 2147483472;
    private static final String TOP_NAME = "VeilRear top gesture";
    private static final int TRANSACTION_ADD_USER_SERVICE = 12;
    private static final int TRANSACTION_REMOVE_USER_SERVICE = 13;
    private static final int WINDOW_TYPE_OVERLAY = 2038;
    private static boolean swept;
    private final Context applicationContext;
    private IBinder backend;
    private volatile boolean closed;
    private final int displayId;
    private final int height;
    private Context hostContext;
    private View hostView;
    private WindowManager hostWindowManager;
    private final Runnable onBack;
    private final Runnable onHome;
    private final Consumer<MotionEvent> onTouch;
    private Thread startThread;
    private final int width;
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final Binder connection = new Binder() { // from class: com.veil.rear.GestureEdgeLayer.1
        @Override // android.os.Binder
        protected boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (GestureEdgeLayer.this.handleConnection(i, parcel)) {
                return true;
            }
            return super.onTransact(i, parcel, parcel2, i2);
        }
    };
    private final Binder callback = new Binder() { // from class: com.veil.rear.GestureEdgeLayer.2
        @Override // android.os.Binder
        protected boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (GestureEdgeLayer.this.handleCallback(i, parcel)) {
                return true;
            }
            return super.onTransact(i, parcel, parcel2, i2);
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    interface TransactionAction {
        void run(Object obj) throws Exception;
    }

    private GestureEdgeLayer(Context context, int i, int i2, int i3, Runnable runnable, Runnable runnable2, Consumer<MotionEvent> consumer) {
        this.applicationContext = context;
        this.displayId = i;
        this.width = i2;
        this.height = i3;
        this.onBack = runnable;
        this.onHome = runnable2;
        this.onTouch = consumer;
        this.connection.attachInterface(null, CONNECTION_DESCRIPTOR);
        this.callback.attachInterface(null, CALLBACK_DESCRIPTOR);
    }

    static GestureEdgeLayer start(View view, int i, int i2, int i3, Runnable runnable, Runnable runnable2, Consumer<MotionEvent> consumer) throws Exception {
        if (i == 0) {
            throw new IllegalArgumentException("手势层不能挂到主屏");
        }
        if (!Shizuku.granted()) {
            throw new IllegalStateException("Shizuku 未授权");
        }
        final GestureEdgeLayer gestureEdgeLayer = new GestureEdgeLayer(view.getContext().getApplicationContext(), i, i2, i3, runnable, runnable2, consumer);
        gestureEdgeLayer.createInputHost(gestureEdgeLayer.applicationContext);
        Objects.requireNonNull(gestureEdgeLayer);
        gestureEdgeLayer.startThread = new Thread(new Runnable() { // from class: com.veil.rear.GestureEdgeLayer$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                GestureEdgeLayer.this.startBackend();
            }
        }, "lynk-gesture-start");
        gestureEdgeLayer.startThread.setDaemon(true);
        gestureEdgeLayer.startThread.start();
        return gestureEdgeLayer;
    }

    static void prepareHiddenApi() {
        try {
            HiddenApiBypass.addHiddenApiExemptions("Landroid/view/", "Landroid/window/", "Landroid/os/", "Landroid/hardware/display/", "Landroid/app/");
        } catch (Throwable th) {
            Log.w(TAG, "hiddenapi bypass", th);
        }
    }

    private void createInputHost(Context context) throws Exception {
        Display display = ((DisplayManager) context.getSystemService("display")).getDisplay(0);
        if (display == null) {
            throw new IllegalStateException("主屏不可用");
        }
        this.hostContext = context.createDisplayContext(display).createWindowContext(WINDOW_TYPE_OVERLAY, null);
        this.hostWindowManager = (WindowManager) this.hostContext.getSystemService("window");
        this.hostView = new View(this.hostContext);
        this.hostView.setImportantForAccessibility(4);
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(CALLBACK_EVENT, CALLBACK_EVENT, WINDOW_TYPE_OVERLAY, HOST_FLAGS, -3);
        layoutParams.gravity = 51;
        layoutParams.alpha = 0.0f;
        layoutParams.setTitle("VeilRear input host");
        this.hostWindowManager.addView(this.hostView, layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startBackend() {
        try {
            if (!waitForHost()) {
                throw new IllegalStateException("输入宿主未完成挂载");
            }
            IBinder windowSession = windowSession();
            Parcelable hostInputToken = hostInputToken();
            if (hostInputToken == null) {
                throw new IllegalStateException("输入宿主未提供 InputTransferToken");
            }
            IBinder shellBinder = Shizuku.shellBinder();
            if (shellBinder == null) {
                throw new IllegalStateException("Shizuku 服务不可用");
            }
            sweep(this.applicationContext);
            bindBackend(shellBinder);
            waitForBackend();
            startLayer(windowSession, hostInputToken);
            Log.i(TAG, "gesture backend ready display=" + this.displayId + " size=" + this.width + "x" + this.height);
        } catch (Throwable th) {
            if (!this.closed) {
                Log.e(TAG, "gesture bridge failed", th);
            }
            close();
        }
    }

    private static synchronized void sweep(Context context) {
        synchronized (GestureEdgeLayer.class) {
            if (swept) {
                return;
            }
            swept = true;
            try {
                Shizuku.output("pkill", "-f", "^" + context.getPackageName() + ":gesture_bridge");
            } catch (Exception e) {
                Log.w(TAG, "sweep", e);
            }
        }
    }

    private Bundle serviceArgs(boolean z) {
        Bundle bundle = new Bundle();
        bundle.putParcelable("shizuku:user-service-arg-component", new ComponentName(this.applicationContext, (Class<?>) GestureBackend.class));
        bundle.putString("shizuku:user-service-arg-tag", "lynk_gesture");
        if (z) {
            bundle.putBoolean("shizuku:user-service-remove", true);
            return bundle;
        }
        bundle.putBoolean("shizuku:user-service-arg-debuggable", false);
        bundle.putInt("shizuku:user-service-arg-version-code", 99);
        bundle.putBoolean("shizuku:user-service-arg-daemon", false);
        bundle.putBoolean("shizuku:user-service-arg-use-32-bit-app-process", false);
        bundle.putString("shizuku:user-service-arg-process-name", "gesture_bridge");
        return bundle;
    }

    private void bindBackend(IBinder iBinder) throws Exception {
        Parcel obtain = Parcel.obtain();
        Parcel obtain2 = Parcel.obtain();
        try {
            obtain.writeInterfaceToken("moe.shizuku.server.IShizukuService");
            obtain.writeStrongBinder(this.connection);
            obtain.writeInt(CALLBACK_EVENT);
            serviceArgs(false).writeToParcel(obtain, 0);
            iBinder.transact(TRANSACTION_ADD_USER_SERVICE, obtain, obtain2, 0);
            obtain2.readException();
            obtain2.readInt();
        } finally {
            obtain.recycle();
            obtain2.recycle();
        }
    }

    private void unbindBackend() {
        IBinder shellBinder = Shizuku.shellBinder();
        if (shellBinder == null || !shellBinder.pingBinder()) {
            return;
        }
        Parcel obtain = Parcel.obtain();
        Parcel obtain2 = Parcel.obtain();
        try {
            obtain.writeInterfaceToken("moe.shizuku.server.IShizukuService");
            obtain.writeStrongBinder(null);
            obtain.writeInt(CALLBACK_EVENT);
            serviceArgs(true).writeToParcel(obtain, 0);
            shellBinder.transact(TRANSACTION_REMOVE_USER_SERVICE, obtain, obtain2, 0);
            obtain2.readException();
            obtain2.readInt();
        } finally {
            try {
            } finally {
            }
        }
    }

    private void waitForBackend() throws Exception {
        synchronized (this.connection) {
            for (int i = 0; i < 300; i += CALLBACK_EVENT) {
                if (this.backend != null || this.closed) {
                    break;
                }
                this.connection.wait(50L);
            }
        }
        if (this.backend == null) {
            throw new IllegalStateException("手势后端未启动");
        }
    }

    private void startLayer(IBinder iBinder, Parcelable parcelable) throws Exception {
        Parcel obtain = Parcel.obtain();
        Parcel obtain2 = Parcel.obtain();
        try {
            obtain.writeInterfaceToken("com.veil.rear.IGestureBackend");
            obtain.writeInt(this.displayId);
            obtain.writeInt(this.width);
            obtain.writeInt(this.height);
            obtain.writeStrongBinder(iBinder);
            obtain.writeParcelable(parcelable, 0);
            obtain.writeStrongBinder(this.callback);
            this.backend.transact(CALLBACK_EVENT, obtain, obtain2, 0);
            obtain2.readException();
        } finally {
            obtain.recycle();
            obtain2.recycle();
        }
    }

    void cover(boolean z) {
        IBinder iBinder = this.backend;
        if (this.closed || iBinder == null) {
            return;
        }
        Parcel obtain = Parcel.obtain();
        try {
            try {
                obtain.writeInterfaceToken("com.veil.rear.IGestureBackend");
                obtain.writeInt(z ? CALLBACK_EVENT : 0);
                iBinder.transact(3, obtain, null, CALLBACK_EVENT);
            } catch (RemoteException e) {
                Log.w(TAG, "cover", e);
            }
        } finally {
            obtain.recycle();
        }
    }

    private void stopLayer() {
        IBinder iBinder = this.backend;
        if (iBinder == null || !iBinder.pingBinder()) {
            return;
        }
        Parcel obtain = Parcel.obtain();
        Parcel obtain2 = Parcel.obtain();
        try {
            obtain.writeInterfaceToken("com.veil.rear.IGestureBackend");
            iBinder.transact(CALLBACK_TOUCH, obtain, obtain2, 0);
            obtain2.readException();
        } finally {
            try {
            } finally {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean handleConnection(int i, Parcel parcel) {
        if (i == 1598968902) {
            return false;
        }
        parcel.enforceInterface(CONNECTION_DESCRIPTOR);
        if (i == CALLBACK_EVENT) {
            IBinder readStrongBinder = parcel.readStrongBinder();
            synchronized (this.connection) {
                this.backend = readStrongBinder;
                this.connection.notifyAll();
            }
            return true;
        }
        if (i != CALLBACK_TOUCH) {
            return false;
        }
        synchronized (this.connection) {
            this.backend = null;
            this.connection.notifyAll();
        }
        if (!this.closed) {
            Log.w(TAG, "gesture backend disconnected");
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean handleCallback(int i, Parcel parcel) {
        if (i == 1598968902) {
            return false;
        }
        parcel.enforceInterface(CALLBACK_DESCRIPTOR);
        if (i == CALLBACK_TOUCH) {
            final MotionEvent motionEvent = (MotionEvent) MotionEvent.CREATOR.createFromParcel(parcel);
            this.mainHandler.post(new Runnable() { // from class: com.veil.rear.GestureEdgeLayer$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    GestureEdgeLayer.this.m83lambda$handleCallback$0$comveilrearGestureEdgeLayer(motionEvent);
                }
            });
            return true;
        }
        if (i != CALLBACK_EVENT) {
            return false;
        }
        String readString = parcel.readString();
        if ("back".equals(readString)) {
            this.mainHandler.post(this.onBack);
        } else if ("home".equals(readString)) {
            this.mainHandler.post(this.onHome);
        }
        return true;
    }

    /* renamed from: lambda$handleCallback$0$com-veil-rear-GestureEdgeLayer, reason: not valid java name */
    /* synthetic */ void m83lambda$handleCallback$0$comveilrearGestureEdgeLayer(MotionEvent motionEvent) {
        try {
            if (!this.closed) {
                this.onTouch.accept(motionEvent);
            }
        } finally {
            motionEvent.recycle();
        }
    }

    private boolean waitForHost() throws InterruptedException {
        for (int i = 0; i < 100 && !this.closed; i += CALLBACK_EVENT) {
            if (this.hostView.isAttachedToWindow() && this.hostView.getWidth() > 0 && this.hostView.getHeight() > 0) {
                return true;
            }
            Thread.sleep(20L);
        }
        return false;
    }

    private static IBinder windowSession() throws Exception {
        Object invoke = Class.forName("android.view.WindowManagerGlobal").getMethod("getWindowSession", new Class[0]).invoke(null, new Object[0]);
        if (!(invoke instanceof IInterface)) {
            throw new IllegalStateException("IWindowSession 不可用");
        }
        return ((IInterface) invoke).asBinder();
    }

    private Parcelable hostInputToken() throws Exception {
        Object invoke = View.class.getMethod("getRootSurfaceControl", new Class[0]).invoke(this.hostView, new Object[0]);
        if (invoke == null) {
            return null;
        }
        Object invoke2 = invoke.getClass().getMethod("getInputTransferToken", new Class[0]).invoke(invoke, new Object[0]);
        if (invoke2 instanceof Parcelable) {
            return (Parcelable) invoke2;
        }
        return null;
    }

    void close() {
        if (this.closed) {
            return;
        }
        this.closed = true;
        synchronized (this.connection) {
            this.connection.notifyAll();
        }
        if (this.startThread != null) {
            this.startThread.interrupt();
        }
        stopLayer();
        unbindBackend();
        this.backend = null;
        this.mainHandler.post(new Runnable() { // from class: com.veil.rear.GestureEdgeLayer$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                GestureEdgeLayer.this.m82lambda$close$1$comveilrearGestureEdgeLayer();
            }
        });
    }

    /* renamed from: lambda$close$1$com-veil-rear-GestureEdgeLayer, reason: not valid java name */
    /* synthetic */ void m82lambda$close$1$comveilrearGestureEdgeLayer() {
        if (this.hostView != null && this.hostWindowManager != null) {
            try {
                this.hostWindowManager.removeViewImmediate(this.hostView);
            } catch (Throwable th) {
            }
        }
        this.hostView = null;
        this.hostWindowManager = null;
        this.hostContext = null;
    }

    static final class ShellLayer {
        private int axis;
        private final IBinder callback;
        private InputChannel channel;
        private SurfaceControl channelSurface;
        private IBinder channelToken;
        private boolean closed;
        private final int displayId;
        private float downX;
        private float downY;
        private final Handler handler;
        private final int height;
        private InputEventReceiver receiver;
        private int stack;
        private SurfaceControl topSurface;
        private boolean whole;
        private final int width;
        private int zone;
        private final Binder clientToken = new Binder();
        private final HandlerThread thread = new HandlerThread("lynk-edge", -4);

        ShellLayer(int i, int i2, int i3, IBinder iBinder) {
            this.displayId = i;
            this.width = i2;
            this.height = i3;
            this.callback = iBinder;
            this.thread.start();
            this.handler = new Handler(this.thread.getLooper());
        }

        void create(IBinder iBinder, Parcelable parcelable) throws Exception {
            if (iBinder == null || parcelable == null) {
                throw new IllegalStateException("输入宿主未返回 session/token");
            }
            int displayLayerStack = GestureEdgeLayer.displayLayerStack(this.displayId);
            this.channelSurface = createChannelSurface(displayLayerStack);
            this.channel = grantInputChannel(iBinder, parcelable);
            bindChannelWindow();
            this.topSurface = createContainerSurface(GestureEdgeLayer.TOP_NAME, displayLayerStack);
            bindGestureWindow(displayLayerStack);
            this.handler.post(new Runnable() { // from class: com.veil.rear.GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    GestureEdgeLayer.ShellLayer.this.createReceiver();
                }
            });
        }

        private InputChannel grantInputChannel(IBinder iBinder, Parcelable parcelable) throws Exception {
            Method method = null;
            Object invoke = Class.forName("android.view.IWindowSession$Stub").getMethod("asInterface", IBinder.class).invoke(null, iBinder);
            Method[] methods = invoke.getClass().getMethods();
            int length = methods.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    break;
                }
                Method method2 = methods[i];
                if ("grantInputChannel".equals(method2.getName())) {
                    Class<?>[] parameterTypes = method2.getParameterTypes();
                    if (parameterTypes.length == GestureEdgeLayer.CALLBACK_EVENT && "android.view.WindowInputChannelParams".equals(parameterTypes[0].getName())) {
                        method = method2;
                        break;
                    }
                }
                i += GestureEdgeLayer.CALLBACK_EVENT;
            }
            if (method == null) {
                throw new IllegalStateException("系统不支持 WindowInputChannelParams");
            }
            Class<?> cls = method.getParameterTypes()[0];
            Object newInstance = cls.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
            GestureEdgeLayer.setField(cls, newInstance, "displayId", Integer.valueOf(this.displayId));
            GestureEdgeLayer.setField(cls, newInstance, "surface", this.channelSurface);
            GestureEdgeLayer.setField(cls, newInstance, "clientToken", this.clientToken);
            GestureEdgeLayer.setField(cls, newInstance, "hostInputTransferToken", parcelable);
            GestureEdgeLayer.setField(cls, newInstance, "flags", 56);
            GestureEdgeLayer.setField(cls, newInstance, "type", Integer.valueOf(GestureEdgeLayer.WINDOW_TYPE_OVERLAY));
            GestureEdgeLayer.setField(cls, newInstance, "windowToken", new Binder());
            Constructor<?> declaredConstructor = cls.getField("inputTransferToken").getType().getDeclaredConstructor(new Class[0]);
            declaredConstructor.setAccessible(true);
            GestureEdgeLayer.setField(cls, newInstance, "inputTransferToken", declaredConstructor.newInstance(new Object[0]));
            GestureEdgeLayer.setField(cls, newInstance, "inputHandleName", GestureEdgeLayer.CHANNEL_NAME);
            Object invoke2 = method.invoke(invoke, newInstance);
            if (!(invoke2 instanceof InputChannel)) {
                throw new IllegalStateException("grantInputChannel 未返回 InputChannel");
            }
            return (InputChannel) invoke2;
        }

        private SurfaceControl createContainerSurface(String str, final int i) throws Exception {
            Class<?> cls = Class.forName("android.view.SurfaceControl$Builder");
            Object newInstance = cls.getConstructor(new Class[0]).newInstance(new Object[0]);
            cls.getMethod("setName", String.class).invoke(newInstance, str);
            cls.getMethod("setContainerLayer", new Class[0]).invoke(newInstance, new Object[0]);
            final SurfaceControl surfaceControl = (SurfaceControl) cls.getMethod("build", new Class[0]).invoke(newInstance, new Object[0]);
            try {
                GestureEdgeLayer.apply(new TransactionAction() { // from class: com.veil.rear.GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda4
                    @Override // com.veil.rear.GestureEdgeLayer.TransactionAction
                    public final void run(Object obj) {
                        GestureEdgeLayer.ShellLayer.lambda$createContainerSurface$0(surfaceControl, i, obj);
                    }
                });
                return surfaceControl;
            } catch (Throwable th) {
                surfaceControl.release();
                throw th;
            }
        }

        static /* synthetic */ void lambda$createContainerSurface$0(SurfaceControl surfaceControl, int i, Object obj) throws Exception {
            GestureEdgeLayer.invoke(obj, "setLayerStack", SurfaceControl.class, Integer.TYPE, surfaceControl, Integer.valueOf(i));
            GestureEdgeLayer.invoke(obj, "setTrustedOverlay", SurfaceControl.class, Boolean.TYPE, surfaceControl, true);
            GestureEdgeLayer.invoke(obj, "show", SurfaceControl.class, surfaceControl);
        }

        private SurfaceControl createChannelSurface(final int i) throws Exception {
            Class<?> cls = Class.forName("android.view.SurfaceControl$Builder");
            Object newInstance = cls.getConstructor(new Class[0]).newInstance(new Object[0]);
            cls.getMethod("setName", String.class).invoke(newInstance, GestureEdgeLayer.CHANNEL_NAME);
            cls.getMethod("setBufferSize", Integer.TYPE, Integer.TYPE).invoke(newInstance, 488, 72);
            cls.getMethod("setFormat", Integer.TYPE).invoke(newInstance, -1);
            final SurfaceControl surfaceControl = (SurfaceControl) cls.getMethod("build", new Class[0]).invoke(newInstance, new Object[0]);
            try {
                GestureEdgeLayer.apply(new TransactionAction() { // from class: com.veil.rear.GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda0
                    @Override // com.veil.rear.GestureEdgeLayer.TransactionAction
                    public final void run(Object obj) {
                        GestureEdgeLayer.ShellLayer.lambda$createChannelSurface$1(surfaceControl, i, obj);
                    }
                });
                return surfaceControl;
            } catch (Throwable th) {
                surfaceControl.release();
                throw th;
            }
        }

        static /* synthetic */ void lambda$createChannelSurface$1(SurfaceControl surfaceControl, int i, Object obj) throws Exception {
            GestureEdgeLayer.invoke(obj, "setLayerStack", SurfaceControl.class, Integer.TYPE, surfaceControl, Integer.valueOf(i));
            GestureEdgeLayer.invoke(obj, "setTrustedOverlay", SurfaceControl.class, Boolean.TYPE, surfaceControl, true);
            GestureEdgeLayer.invoke(obj, "show", SurfaceControl.class, surfaceControl);
        }

        private void bindChannelWindow() throws Exception {
            Class<?> cls = Class.forName("android.view.InputApplicationHandle");
            Constructor<?> declaredConstructor = cls.getDeclaredConstructor(IBinder.class, String.class, Long.TYPE);
            declaredConstructor.setAccessible(true);
            Object newInstance = declaredConstructor.newInstance(this.clientToken, GestureEdgeLayer.CHANNEL_NAME, 5000L);
            final Class<?> cls2 = Class.forName("android.view.InputWindowHandle");
            Constructor<?> declaredConstructor2 = cls2.getDeclaredConstructor(cls, Integer.TYPE);
            declaredConstructor2.setAccessible(true);
            final Object newInstance2 = declaredConstructor2.newInstance(newInstance, Integer.valueOf(this.displayId));
            GestureEdgeLayer.setField(cls2, newInstance2, "name", "VeilRear gesture channel native");
            GestureEdgeLayer.setField(cls2, newInstance2, "token", channelToken());
            GestureEdgeLayer.setField(cls2, newInstance2, "packageName", "com.android.shell");
            GestureEdgeLayer.setField(cls2, newInstance2, "ownerPid", Integer.valueOf(Process.myPid()));
            GestureEdgeLayer.setField(cls2, newInstance2, "ownerUid", Integer.valueOf(Process.myUid()));
            GestureEdgeLayer.setField(cls2, newInstance2, "dispatchingTimeoutMillis", 5000L);
            GestureEdgeLayer.setField(cls2, newInstance2, "scaleFactor", Float.valueOf(1.0f));
            GestureEdgeLayer.setField(cls2, newInstance2, "layoutParamsType", Integer.valueOf(GestureEdgeLayer.WINDOW_TYPE_OVERLAY));
            GestureEdgeLayer.setField(cls2, newInstance2, "layoutParamsFlags", Integer.valueOf(GestureEdgeLayer.INPUT_FLAGS));
            ((Rect) GestureEdgeLayer.getField(cls2, newInstance2, "frame")).set(0, 0, 488, 72);
            ((Region) GestureEdgeLayer.getField(cls2, newInstance2, "touchableRegion")).setEmpty();
            Class<?> cls3 = Class.forName("android.os.InputConfig");
            GestureEdgeLayer.setField(cls2, newInstance2, "inputConfig", Integer.valueOf(cls3.getField("NOT_TOUCHABLE").getInt(null) | cls3.getField("TRUSTED_OVERLAY").getInt(null) | cls3.getField("NOT_FOCUSABLE").getInt(null)));
            GestureEdgeLayer.apply(new TransactionAction() { // from class: com.veil.rear.GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda3
                @Override // com.veil.rear.GestureEdgeLayer.TransactionAction
                public final void run(Object obj) {
                    GestureEdgeLayer.ShellLayer.this.m87xc286ec5e(cls2, newInstance2, obj);
                }
            });
        }

        /* renamed from: lambda$bindChannelWindow$2$com-veil-rear-GestureEdgeLayer$ShellLayer, reason: not valid java name */
        /* synthetic */ void m87xc286ec5e(Class cls, Object obj, Object obj2) throws Exception {
            GestureEdgeLayer.invoke(obj2, "setLayer", SurfaceControl.class, Integer.TYPE, this.channelSurface, 2147483477);
            GestureEdgeLayer.invoke(obj2, "setInputWindowInfo", SurfaceControl.class, cls, this.channelSurface, obj);
            GestureEdgeLayer.invoke(obj2, "setTrustedOverlay", SurfaceControl.class, Boolean.TYPE, this.channelSurface, true);
        }

        private IBinder channelToken() throws Exception {
            if (this.channelToken == null) {
                this.channelToken = (IBinder) this.channel.getClass().getMethod("getToken", new Class[0]).invoke(this.channel, new Object[0]);
            }
            return this.channelToken;
        }

        private void bindGestureWindow(final int i) throws Exception {
            this.stack = i;
            Class<?> cls = Class.forName("android.view.InputApplicationHandle");
            Constructor<?> declaredConstructor = cls.getDeclaredConstructor(IBinder.class, String.class, Long.TYPE);
            declaredConstructor.setAccessible(true);
            Object newInstance = declaredConstructor.newInstance(this.clientToken, GestureEdgeLayer.CHANNEL_NAME, 5000L);
            final Class<?> cls2 = Class.forName("android.view.InputWindowHandle");
            Constructor<?> declaredConstructor2 = cls2.getDeclaredConstructor(cls, Integer.TYPE);
            declaredConstructor2.setAccessible(true);
            final Object newInstance2 = declaredConstructor2.newInstance(newInstance, Integer.valueOf(this.displayId));
            GestureEdgeLayer.setField(cls2, newInstance2, "name", GestureEdgeLayer.TOP_NAME);
            GestureEdgeLayer.setField(cls2, newInstance2, "token", channelToken());
            GestureEdgeLayer.setField(cls2, newInstance2, "packageName", "com.android.shell");
            GestureEdgeLayer.setField(cls2, newInstance2, "ownerPid", Integer.valueOf(Process.myPid()));
            GestureEdgeLayer.setField(cls2, newInstance2, "ownerUid", Integer.valueOf(Process.myUid()));
            GestureEdgeLayer.setField(cls2, newInstance2, "dispatchingTimeoutMillis", 5000L);
            GestureEdgeLayer.setField(cls2, newInstance2, "scaleFactor", Float.valueOf(1.0f));
            GestureEdgeLayer.setField(cls2, newInstance2, "layoutParamsType", Integer.valueOf(GestureEdgeLayer.WINDOW_TYPE_OVERLAY));
            GestureEdgeLayer.setField(cls2, newInstance2, "layoutParamsFlags", Integer.valueOf(GestureEdgeLayer.INPUT_FLAGS));
            ((Rect) GestureEdgeLayer.getField(cls2, newInstance2, "frame")).set(0, 0, this.width, this.height);
            int edgeThickness = GestureEdgeLayer.edgeThickness(this.height);
            ((Region) GestureEdgeLayer.getField(cls2, newInstance2, "touchableRegion")).set(new Rect(0, this.whole ? 0 : this.height - edgeThickness, this.width, this.height));
            Class<?> cls3 = Class.forName("android.os.InputConfig");
            GestureEdgeLayer.setField(cls2, newInstance2, "inputConfig", Integer.valueOf(cls3.getField("CLONE").getInt(null) | cls3.getField("TRUSTED_OVERLAY").getInt(null) | cls3.getField("NOT_FOCUSABLE").getInt(null)));
            GestureEdgeLayer.apply(new TransactionAction() { // from class: com.veil.rear.GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda7
                @Override // com.veil.rear.GestureEdgeLayer.TransactionAction
                public final void run(Object obj) {
                    GestureEdgeLayer.ShellLayer.this.m88x16d55de5(i, cls2, newInstance2, obj);
                }
            });
            Log.i(GestureEdgeLayer.TAG, "input window bound display=" + this.displayId + " bottomEdge=" + edgeThickness + " size=" + this.width + "x" + this.height + " uid=" + Process.myUid());
        }

        /* renamed from: lambda$bindGestureWindow$3$com-veil-rear-GestureEdgeLayer$ShellLayer, reason: not valid java name */
        /* synthetic */ void m88x16d55de5(int i, Class cls, Object obj, Object obj2) throws Exception {
            GestureEdgeLayer.invoke(obj2, "setLayerStack", SurfaceControl.class, Integer.TYPE, this.topSurface, Integer.valueOf(i));
            GestureEdgeLayer.invoke(obj2, "setLayer", SurfaceControl.class, Integer.TYPE, this.topSurface, Integer.valueOf(GestureEdgeLayer.TOP_LAYER));
            setCrop(obj2, this.topSurface);
            GestureEdgeLayer.invoke(obj2, "setInputWindowInfo", SurfaceControl.class, cls, this.topSurface, obj);
            GestureEdgeLayer.invoke(obj2, "setTrustedOverlay", SurfaceControl.class, Boolean.TYPE, this.topSurface, true);
            GestureEdgeLayer.invoke(obj2, "show", SurfaceControl.class, this.topSurface);
        }

        void cover(final boolean z) {
            this.handler.post(new Runnable() { // from class: com.veil.rear.GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    GestureEdgeLayer.ShellLayer.this.m90lambda$cover$4$comveilrearGestureEdgeLayer$ShellLayer(z);
                }
            });
        }

        /* renamed from: lambda$cover$4$com-veil-rear-GestureEdgeLayer$ShellLayer, reason: not valid java name */
        /* synthetic */ void m90lambda$cover$4$comveilrearGestureEdgeLayer$ShellLayer(boolean z) {
            if (this.closed || this.whole == z) {
                return;
            }
            this.whole = z;
            try {
                bindGestureWindow(this.stack);
            } catch (Throwable th) {
                Log.w(GestureEdgeLayer.TAG, "cover", th);
            }
        }

        private void setCrop(Object obj, SurfaceControl surfaceControl) throws Exception {
            try {
                GestureEdgeLayer.invoke(obj, "setCrop", SurfaceControl.class, Rect.class, surfaceControl, new Rect(0, 0, this.width, this.height));
            } catch (NoSuchMethodException e) {
                GestureEdgeLayer.invoke(obj, "setWindowCrop", SurfaceControl.class, Integer.TYPE, surfaceControl, Integer.valueOf(this.width));
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void createReceiver() {
            try {
                this.receiver = new InputEventReceiver(this.channel, Looper.myLooper()) { // from class: com.veil.rear.GestureEdgeLayer.ShellLayer.1
                    public void onInputEvent(InputEvent inputEvent) {
                        try {
                            if (!ShellLayer.this.closed && (inputEvent instanceof MotionEvent)) {
                                ShellLayer.this.handle((MotionEvent) inputEvent);
                            }
                        } finally {
                            finishInputEvent(inputEvent, true);
                        }
                    }
                };
            } catch (Throwable th) {
                Log.e(GestureEdgeLayer.TAG, "receiver", th);
                close();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void handle(MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            float rawX = motionEvent.getRawX();
            float rawY = motionEvent.getRawY();
            if (actionMasked == 0) {
                this.zone = (this.whole || rawY >= ((float) (this.height - GestureEdgeLayer.edgeThickness(this.height)))) ? 4 : 0;
                this.axis = 0;
                this.downX = rawX;
                this.downY = rawY;
                Log.i(GestureEdgeLayer.TAG, "down zone=" + this.zone + " x=" + Math.round(rawX) + " y=" + Math.round(rawY));
                if (this.zone == 4) {
                    sendTouch(motionEvent, actionMasked);
                    return;
                }
                return;
            }
            if (this.zone != 4) {
                return;
            }
            if (this.axis == 0 && Math.hypot(rawX - this.downX, rawY - this.downY) >= 14.0d) {
                this.axis = this.downY - rawY > Math.abs(rawX - this.downX) ? GestureEdgeLayer.CALLBACK_EVENT : GestureEdgeLayer.CALLBACK_TOUCH;
            }
            if (actionMasked != GestureEdgeLayer.CALLBACK_EVENT && actionMasked != 3) {
                sendTouch(motionEvent, motionEvent.getAction());
                return;
            }
            if (actionMasked == GestureEdgeLayer.CALLBACK_EVENT) {
                float f = rawX - this.downX;
                float f2 = rawY - this.downY;
                String recognize = (this.axis != GestureEdgeLayer.CALLBACK_EVENT || this.downY < ((float) this.height) - GestureEdgeLayer.HOME_START) ? null : GestureEdgeLayer.recognize(this.zone, f, f2, this.width, this.height);
                Log.i(GestureEdgeLayer.TAG, "up zone=" + this.zone + " axis=" + this.axis + " dx=" + Math.round(f) + " dy=" + Math.round(f2) + " result=" + recognize);
                if (recognize != null) {
                    sendResult(recognize);
                    actionMasked = 3;
                }
            }
            sendTouch(motionEvent, actionMasked);
            this.zone = 0;
        }

        private void sendTouch(MotionEvent motionEvent, int i) {
            MotionEvent obtainNoHistory = MotionEvent.obtainNoHistory(motionEvent);
            Parcel obtain = Parcel.obtain();
            try {
                try {
                    obtainNoHistory.setAction(i);
                    obtainNoHistory.setLocation(motionEvent.getRawX(), motionEvent.getRawY());
                    obtain.writeInterfaceToken(GestureEdgeLayer.CALLBACK_DESCRIPTOR);
                    obtainNoHistory.writeToParcel(obtain, 0);
                    this.callback.transact(GestureEdgeLayer.CALLBACK_TOUCH, obtain, null, GestureEdgeLayer.CALLBACK_EVENT);
                } catch (RemoteException e) {
                    Log.w(GestureEdgeLayer.TAG, "gesture touch callback", e);
                }
            } finally {
                obtain.recycle();
                obtainNoHistory.recycle();
            }
        }

        private void sendResult(String str) {
            if (this.callback == null || !this.callback.pingBinder()) {
                return;
            }
            Parcel obtain = Parcel.obtain();
            try {
                obtain.writeInterfaceToken(GestureEdgeLayer.CALLBACK_DESCRIPTOR);
                obtain.writeString(str);
                this.callback.transact(GestureEdgeLayer.CALLBACK_EVENT, obtain, null, GestureEdgeLayer.CALLBACK_EVENT);
            } finally {
                try {
                } finally {
                }
            }
        }

        void close() {
            if (this.closed) {
                return;
            }
            this.closed = true;
            this.handler.post(new Runnable() { // from class: com.veil.rear.GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    GestureEdgeLayer.ShellLayer.this.m89lambda$close$5$comveilrearGestureEdgeLayer$ShellLayer();
                }
            });
        }

        /* renamed from: lambda$close$5$com-veil-rear-GestureEdgeLayer$ShellLayer, reason: not valid java name */
        /* synthetic */ void m89lambda$close$5$comveilrearGestureEdgeLayer$ShellLayer() {
            try {
                if (this.receiver != null) {
                    this.receiver.dispose();
                }
            } catch (Throwable th) {
            }
            try {
                if (this.channel != null) {
                    this.channel.dispose();
                }
            } catch (Throwable th2) {
            }
            releaseSurface(this.channelSurface);
            releaseSurface(this.topSurface);
            this.channelSurface = null;
            this.topSurface = null;
            this.thread.quitSafely();
        }

        private static void releaseSurface(final SurfaceControl surfaceControl) {
            if (surfaceControl == null) {
                return;
            }
            try {
                GestureEdgeLayer.apply(new TransactionAction() { // from class: com.veil.rear.GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda2
                    @Override // com.veil.rear.GestureEdgeLayer.TransactionAction
                    public final void run(Object obj) {
                        GestureEdgeLayer.invoke(obj, "remove", SurfaceControl.class, surfaceControl);
                    }
                });
            } catch (Throwable th) {
                Log.w(GestureEdgeLayer.TAG, "remove surface", th);
            }
            try {
                surfaceControl.release();
            } catch (Throwable th2) {
            }
        }
    }

    static String recognize(int i, float f, float f2, float f3, float f4) {
        if (i == 4 && (-f2) > Math.min(60.0f, f4 * 0.18f) && Math.abs(f) < f3 * 0.4f) {
            return "home";
        }
        return null;
    }

    static int edgeThickness(int i) {
        return Math.max(CALLBACK_EVENT, Math.round(i * 0.15f));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int displayLayerStack(int i) throws Exception {
        Object invoke = Class.forName("android.hardware.display.DisplayManagerGlobal").getMethod("getInstance", new Class[0]).invoke(null, new Object[0]);
        Object invoke2 = invoke.getClass().getMethod("getDisplayInfo", Integer.TYPE).invoke(invoke, Integer.valueOf(i));
        return invoke2.getClass().getField("layerStack").getInt(invoke2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void apply(TransactionAction transactionAction) throws Exception {
        Class<?> cls = Class.forName("android.view.SurfaceControl$Transaction");
        Object newInstance = cls.getConstructor(new Class[0]).newInstance(new Object[0]);
        try {
            transactionAction.run(newInstance);
            cls.getMethod("apply", new Class[0]).invoke(newInstance, new Object[0]);
            try {
                cls.getMethod("close", new Class[0]).invoke(newInstance, new Object[0]);
            } catch (Throwable th) {
            }
        } catch (Throwable th2) {
            try {
                cls.getMethod("close", new Class[0]).invoke(newInstance, new Object[0]);
            } catch (Throwable th3) {
            }
            throw th2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void invoke(Object obj, String str, Class<?> cls, Class<?> cls2, Object obj2, Object obj3) throws Exception {
        obj.getClass().getMethod(str, cls, cls2).invoke(obj, obj2, obj3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void invoke(Object obj, String str, Class<?> cls, Object obj2) throws Exception {
        obj.getClass().getMethod(str, cls).invoke(obj, obj2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object getField(Class<?> cls, Object obj, String str) throws Exception {
        return cls.getField(str).get(obj);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void setField(Class<?> cls, Object obj, String str, Object obj2) throws Exception {
        cls.getField(str).set(obj, obj2);
    }
}
