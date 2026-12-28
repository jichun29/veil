package com.veil.rear;

import android.content.Context;
import android.os.Binder;
import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import com.veil.rear.GestureEdgeLayer;

/* loaded from: classes.dex */
public final class GestureBackend extends Binder {
    static final String DESCRIPTOR = "com.veil.rear.IGestureBackend";
    static final int TRANSACTION_COVER = 3;
    private static final int TRANSACTION_DESTROY = 16777115;
    static final int TRANSACTION_START = 1;
    static final int TRANSACTION_STOP = 2;
    private IBinder client;
    private final IBinder.DeathRecipient clientGone = new IBinder.DeathRecipient() { // from class: com.veil.rear.GestureBackend$$ExternalSyntheticLambda0
        @Override // android.os.IBinder.DeathRecipient
        public final void binderDied() {
            GestureBackend.this.quit();
        }
    };
    private GestureEdgeLayer.ShellLayer layer;

    public GestureBackend(Context context) {
        attachInterface(null, DESCRIPTOR);
        GestureEdgeLayer.prepareHiddenApi();
    }

    @Override // android.os.Binder
    protected boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        if (i == 1598968902) {
            if (parcel2 != null) {
                parcel2.writeString(DESCRIPTOR);
            }
            return true;
        }
        if (i == TRANSACTION_DESTROY) {
            quit();
            return true;
        }
        parcel.enforceInterface(DESCRIPTOR);
        if (i == TRANSACTION_START) {
            try {
                start(parcel);
                parcel2.writeNoException();
            } catch (Throwable th) {
                Log.e("LynkGesture", "backend start failed", th);
                parcel2.writeException(new IllegalStateException(th));
            }
            return true;
        }
        if (i == TRANSACTION_COVER) {
            GestureEdgeLayer.ShellLayer shellLayer = this.layer;
            if (shellLayer != null) {
                shellLayer.cover(parcel.readInt() != 0 ? TRANSACTION_START : false);
            }
            return true;
        }
        if (i == TRANSACTION_STOP) {
            close();
            parcel2.writeNoException();
            return true;
        }
        return super.onTransact(i, parcel, parcel2, i2);
    }

    private synchronized void start(Parcel parcel) throws Exception {
        close();
        int readInt = parcel.readInt();
        int readInt2 = parcel.readInt();
        int readInt3 = parcel.readInt();
        IBinder readStrongBinder = parcel.readStrongBinder();
        Parcelable readParcelable = parcel.readParcelable(GestureBackend.class.getClassLoader());
        IBinder readStrongBinder2 = parcel.readStrongBinder();
        if (readInt == 0) {
            throw new IllegalArgumentException("手势层不能挂到主屏");
        }
        if (readStrongBinder == null || readParcelable == null || readStrongBinder2 == null) {
            throw new IllegalStateException("手势启动参数不完整");
        }
        GestureEdgeLayer.ShellLayer shellLayer = new GestureEdgeLayer.ShellLayer(readInt, readInt2, readInt3, readStrongBinder2);
        try {
            shellLayer.create(readStrongBinder, readParcelable);
            this.layer = shellLayer;
            if (this.client != null) {
                this.client.unlinkToDeath(this.clientGone, 0);
            }
            readStrongBinder2.linkToDeath(this.clientGone, 0);
            this.client = readStrongBinder2;
        } catch (Throwable th) {
            shellLayer.close();
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void quit() {
        try {
            close();
        } finally {
            System.exit(0);
        }
    }

    private synchronized void close() {
        GestureEdgeLayer.ShellLayer shellLayer = this.layer;
        this.layer = null;
        if (shellLayer != null) {
            shellLayer.close();
        }
    }
}
