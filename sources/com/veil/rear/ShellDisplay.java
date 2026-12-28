package com.veil.rear;

import android.app.ActivityOptions;
import android.content.Intent;
import android.content.IntentSender;
import android.hardware.display.VirtualDisplayConfig;
import android.os.Binder;
import android.os.Build;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import android.view.Surface;
import java.io.FileDescriptor;
import moe.shizuku.server.IShizukuService;

/* loaded from: classes.dex */
final class ShellDisplay {
    private static final String DESCRIPTOR = "android.hardware.display.IDisplayManager";
    private static final int FLAG_ALWAYS_UNLOCKED = 4096;
    private static final int FLAG_DESTROY_CONTENT_ON_REMOVAL = 256;
    private static final int FLAG_OWN_CONTENT_ONLY = 8;
    private static final int FLAG_OWN_DISPLAY_GROUP = 2048;
    private static final int FLAG_OWN_FOCUS = 16384;
    private static final int FLAG_PUBLIC = 1;
    private static final int FLAG_STEAL_TOP_FOCUS_DISABLED = 65536;
    private static final int FLAG_TRUSTED = 1024;
    private final Codes codes;
    final int id;
    private final IBinder manager;
    private final Binder token;

    static final class Codes {
        final int create;
        final int release;
        final int surface;

        Codes(int i, int i2, int i3) {
            this.create = i;
            this.surface = i2;
            this.release = i3;
        }
    }

    private ShellDisplay(IBinder iBinder, Codes codes, Binder binder, int i) {
        this.manager = iBinder;
        this.codes = codes;
        this.token = binder;
        this.id = i;
    }

    static ShellDisplay create(IBinder iBinder, Codes codes, String str, int i, int i2, int i3, Surface surface, int i4) throws Exception {
        return create(iBinder, codes, str, i, i2, i3, surface, i4, false);
    }

    static ShellDisplay create(IBinder iBinder, Codes codes, String str, int i, int i2, int i3, Surface surface, int i4, boolean z) throws Exception {
        Wrapper wrapper = new Wrapper(iBinder, (IBinder) Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "display"));
        Binder binder = new Binder();
        VirtualDisplayConfig.Builder surface2 = new VirtualDisplayConfig.Builder(str, i, i2, i3).setFlags((z ? 0 : FLAG_STEAL_TOP_FOCUS_DISABLED) | 17673 | FLAG_OWN_DISPLAY_GROUP | FLAG_ALWAYS_UNLOCKED).setSurface(surface);
        if (i4 > 0 && Build.VERSION.SDK_INT >= 34) {
            surface2.setRequestedRefreshRate(i4);
        }
        VirtualDisplayConfig build = surface2.build();
        Parcel obtain = Parcel.obtain();
        Parcel obtain2 = Parcel.obtain();
        try {
            obtain.writeInterfaceToken(DESCRIPTOR);
            obtain.writeTypedObject(build, 0);
            obtain.writeStrongBinder(binder);
            obtain.writeStrongBinder(null);
            obtain.writeString("com.android.shell");
            wrapper.transact(codes.create, obtain, obtain2, 0);
            obtain2.readException();
            int readInt = obtain2.readInt();
            if (readInt < 0) {
                throw new IllegalStateException("虚拟屏创建失败 " + readInt);
            }
            return new ShellDisplay(wrapper, codes, binder, readInt);
        } finally {
            obtain.recycle();
            obtain2.recycle();
        }
    }

    void setSurface(Surface surface) {
        Parcel obtain = Parcel.obtain();
        Parcel obtain2 = Parcel.obtain();
        try {
            obtain.writeInterfaceToken(DESCRIPTOR);
            obtain.writeStrongBinder(this.token);
            obtain.writeTypedObject(surface, 0);
            this.manager.transact(this.codes.surface, obtain, obtain2, 0);
            obtain2.readException();
        } finally {
            try {
            } finally {
            }
        }
    }

    void release() {
        Parcel obtain = Parcel.obtain();
        Parcel obtain2 = Parcel.obtain();
        try {
            obtain.writeInterfaceToken(DESCRIPTOR);
            obtain.writeStrongBinder(this.token);
            this.manager.transact(this.codes.release, obtain, obtain2, 0);
            obtain2.readException();
        } finally {
            try {
            } finally {
            }
        }
    }

    static void send(IBinder iBinder, IntentSender intentSender, Intent intent, int i) throws RemoteException {
        Parcel obtain = Parcel.obtain();
        Parcel obtain2 = Parcel.obtain();
        try {
            intentSender.writeToParcel(obtain, 0);
            obtain.setDataPosition(0);
            IBinder readStrongBinder = obtain.readStrongBinder();
            ActivityOptions makeBasic = ActivityOptions.makeBasic();
            makeBasic.setLaunchDisplayId(i);
            int i2 = Build.VERSION.SDK_INT;
            if (i2 >= 34) {
                makeBasic.setPendingIntentBackgroundActivityStartMode(i2 >= 36 ? 3 : FLAG_PUBLIC);
            }
            obtain2.writeInterfaceToken("android.content.IIntentSender");
            obtain2.writeInt(0);
            obtain2.writeTypedObject(intent, 0);
            obtain2.writeString(null);
            obtain2.writeStrongBinder(null);
            obtain2.writeStrongBinder(null);
            obtain2.writeString(null);
            obtain2.writeTypedObject(makeBasic.toBundle(), 0);
            new Wrapper(iBinder, readStrongBinder).transact(FLAG_PUBLIC, obtain2, null, FLAG_PUBLIC);
        } finally {
            obtain.recycle();
            obtain2.recycle();
        }
    }

    private static final class Wrapper implements IBinder {
        private final IBinder shizuku;
        private final IBinder target;

        Wrapper(IBinder iBinder, IBinder iBinder2) {
            this.shizuku = iBinder;
            this.target = iBinder2;
        }

        @Override // android.os.IBinder
        public boolean transact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            Parcel obtain = Parcel.obtain();
            try {
                obtain.writeInterfaceToken(IShizukuService.DESCRIPTOR);
                obtain.writeStrongBinder(this.target);
                obtain.writeInt(i);
                obtain.writeInt(i2);
                obtain.appendFrom(parcel, 0, parcel.dataSize());
                return this.shizuku.transact(ShellDisplay.FLAG_PUBLIC, obtain, parcel2, 0);
            } finally {
                obtain.recycle();
            }
        }

        @Override // android.os.IBinder
        public String getInterfaceDescriptor() throws RemoteException {
            return this.target.getInterfaceDescriptor();
        }

        @Override // android.os.IBinder
        public boolean pingBinder() {
            return this.target.pingBinder();
        }

        @Override // android.os.IBinder
        public boolean isBinderAlive() {
            return this.target.isBinderAlive();
        }

        @Override // android.os.IBinder
        public IInterface queryLocalInterface(String str) {
            return null;
        }

        @Override // android.os.IBinder
        public void dump(FileDescriptor fileDescriptor, String[] strArr) throws RemoteException {
            this.target.dump(fileDescriptor, strArr);
        }

        @Override // android.os.IBinder
        public void dumpAsync(FileDescriptor fileDescriptor, String[] strArr) throws RemoteException {
            this.target.dumpAsync(fileDescriptor, strArr);
        }

        @Override // android.os.IBinder
        public void linkToDeath(IBinder.DeathRecipient deathRecipient, int i) throws RemoteException {
            this.target.linkToDeath(deathRecipient, i);
        }

        @Override // android.os.IBinder
        public boolean unlinkToDeath(IBinder.DeathRecipient deathRecipient, int i) {
            return this.target.unlinkToDeath(deathRecipient, i);
        }
    }
}
