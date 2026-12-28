package moe.shizuku.server;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.ParcelFileDescriptor;
import android.os.Parcelable;
import android.os.RemoteException;

/* loaded from: classes.dex */
public interface IRemoteProcess extends IInterface {
    public static final String DESCRIPTOR = "moe.shizuku.server.IRemoteProcess";

    boolean alive() throws RemoteException;

    void destroy() throws RemoteException;

    int exitValue() throws RemoteException;

    ParcelFileDescriptor getErrorStream() throws RemoteException;

    ParcelFileDescriptor getInputStream() throws RemoteException;

    ParcelFileDescriptor getOutputStream() throws RemoteException;

    int waitFor() throws RemoteException;

    boolean waitForTimeout(long j, String str) throws RemoteException;

    public static class Default implements IRemoteProcess {
        @Override // moe.shizuku.server.IRemoteProcess
        public ParcelFileDescriptor getOutputStream() throws RemoteException {
            return null;
        }

        @Override // moe.shizuku.server.IRemoteProcess
        public ParcelFileDescriptor getInputStream() throws RemoteException {
            return null;
        }

        @Override // moe.shizuku.server.IRemoteProcess
        public ParcelFileDescriptor getErrorStream() throws RemoteException {
            return null;
        }

        @Override // moe.shizuku.server.IRemoteProcess
        public int waitFor() throws RemoteException {
            return 0;
        }

        @Override // moe.shizuku.server.IRemoteProcess
        public int exitValue() throws RemoteException {
            return 0;
        }

        @Override // moe.shizuku.server.IRemoteProcess
        public void destroy() throws RemoteException {
        }

        @Override // moe.shizuku.server.IRemoteProcess
        public boolean alive() throws RemoteException {
            return false;
        }

        @Override // moe.shizuku.server.IRemoteProcess
        public boolean waitForTimeout(long j, String str) throws RemoteException {
            return false;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }
    }

    public static abstract class Stub extends Binder implements IRemoteProcess {
        static final int TRANSACTION_alive = 7;
        static final int TRANSACTION_destroy = 6;
        static final int TRANSACTION_exitValue = 5;
        static final int TRANSACTION_getErrorStream = 3;
        static final int TRANSACTION_getInputStream = 2;
        static final int TRANSACTION_getOutputStream = 1;
        static final int TRANSACTION_waitFor = 4;
        static final int TRANSACTION_waitForTimeout = 8;

        public Stub() {
            attachInterface(this, IRemoteProcess.DESCRIPTOR);
        }

        public static IRemoteProcess asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface queryLocalInterface = iBinder.queryLocalInterface(IRemoteProcess.DESCRIPTOR);
            if (queryLocalInterface != null && (queryLocalInterface instanceof IRemoteProcess)) {
                return (IRemoteProcess) queryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= TRANSACTION_getOutputStream && i <= 16777215) {
                parcel.enforceInterface(IRemoteProcess.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IRemoteProcess.DESCRIPTOR);
                return true;
            }
            switch (i) {
                case TRANSACTION_getOutputStream /* 1 */:
                    ParcelFileDescriptor outputStream = getOutputStream();
                    parcel2.writeNoException();
                    _Parcel.writeTypedObject(parcel2, outputStream, TRANSACTION_getOutputStream);
                    return true;
                case TRANSACTION_getInputStream /* 2 */:
                    ParcelFileDescriptor inputStream = getInputStream();
                    parcel2.writeNoException();
                    _Parcel.writeTypedObject(parcel2, inputStream, TRANSACTION_getOutputStream);
                    return true;
                case TRANSACTION_getErrorStream /* 3 */:
                    ParcelFileDescriptor errorStream = getErrorStream();
                    parcel2.writeNoException();
                    _Parcel.writeTypedObject(parcel2, errorStream, TRANSACTION_getOutputStream);
                    return true;
                case TRANSACTION_waitFor /* 4 */:
                    int waitFor = waitFor();
                    parcel2.writeNoException();
                    parcel2.writeInt(waitFor);
                    return true;
                case TRANSACTION_exitValue /* 5 */:
                    int exitValue = exitValue();
                    parcel2.writeNoException();
                    parcel2.writeInt(exitValue);
                    return true;
                case TRANSACTION_destroy /* 6 */:
                    destroy();
                    parcel2.writeNoException();
                    return true;
                case TRANSACTION_alive /* 7 */:
                    boolean alive = alive();
                    parcel2.writeNoException();
                    parcel2.writeInt(alive ? 1 : 0);
                    return true;
                case TRANSACTION_waitForTimeout /* 8 */:
                    boolean waitForTimeout = waitForTimeout(parcel.readLong(), parcel.readString());
                    parcel2.writeNoException();
                    parcel2.writeInt(waitForTimeout ? 1 : 0);
                    return true;
                default:
                    return super.onTransact(i, parcel, parcel2, i2);
            }
        }

        private static class Proxy implements IRemoteProcess {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IRemoteProcess.DESCRIPTOR;
            }

            @Override // moe.shizuku.server.IRemoteProcess
            public ParcelFileDescriptor getOutputStream() throws RemoteException {
                Parcel obtain = Parcel.obtain();
                Parcel obtain2 = Parcel.obtain();
                try {
                    obtain.writeInterfaceToken(IRemoteProcess.DESCRIPTOR);
                    this.mRemote.transact(Stub.TRANSACTION_getOutputStream, obtain, obtain2, 0);
                    obtain2.readException();
                    return (ParcelFileDescriptor) _Parcel.readTypedObject(obtain2, ParcelFileDescriptor.CREATOR);
                } finally {
                    obtain2.recycle();
                    obtain.recycle();
                }
            }

            @Override // moe.shizuku.server.IRemoteProcess
            public ParcelFileDescriptor getInputStream() throws RemoteException {
                Parcel obtain = Parcel.obtain();
                Parcel obtain2 = Parcel.obtain();
                try {
                    obtain.writeInterfaceToken(IRemoteProcess.DESCRIPTOR);
                    this.mRemote.transact(Stub.TRANSACTION_getInputStream, obtain, obtain2, 0);
                    obtain2.readException();
                    return (ParcelFileDescriptor) _Parcel.readTypedObject(obtain2, ParcelFileDescriptor.CREATOR);
                } finally {
                    obtain2.recycle();
                    obtain.recycle();
                }
            }

            @Override // moe.shizuku.server.IRemoteProcess
            public ParcelFileDescriptor getErrorStream() throws RemoteException {
                Parcel obtain = Parcel.obtain();
                Parcel obtain2 = Parcel.obtain();
                try {
                    obtain.writeInterfaceToken(IRemoteProcess.DESCRIPTOR);
                    this.mRemote.transact(Stub.TRANSACTION_getErrorStream, obtain, obtain2, 0);
                    obtain2.readException();
                    return (ParcelFileDescriptor) _Parcel.readTypedObject(obtain2, ParcelFileDescriptor.CREATOR);
                } finally {
                    obtain2.recycle();
                    obtain.recycle();
                }
            }

            @Override // moe.shizuku.server.IRemoteProcess
            public int waitFor() throws RemoteException {
                Parcel obtain = Parcel.obtain();
                Parcel obtain2 = Parcel.obtain();
                try {
                    obtain.writeInterfaceToken(IRemoteProcess.DESCRIPTOR);
                    this.mRemote.transact(Stub.TRANSACTION_waitFor, obtain, obtain2, 0);
                    obtain2.readException();
                    return obtain2.readInt();
                } finally {
                    obtain2.recycle();
                    obtain.recycle();
                }
            }

            @Override // moe.shizuku.server.IRemoteProcess
            public int exitValue() throws RemoteException {
                Parcel obtain = Parcel.obtain();
                Parcel obtain2 = Parcel.obtain();
                try {
                    obtain.writeInterfaceToken(IRemoteProcess.DESCRIPTOR);
                    this.mRemote.transact(Stub.TRANSACTION_exitValue, obtain, obtain2, 0);
                    obtain2.readException();
                    return obtain2.readInt();
                } finally {
                    obtain2.recycle();
                    obtain.recycle();
                }
            }

            @Override // moe.shizuku.server.IRemoteProcess
            public void destroy() throws RemoteException {
                Parcel obtain = Parcel.obtain();
                Parcel obtain2 = Parcel.obtain();
                try {
                    obtain.writeInterfaceToken(IRemoteProcess.DESCRIPTOR);
                    this.mRemote.transact(Stub.TRANSACTION_destroy, obtain, obtain2, 0);
                    obtain2.readException();
                } finally {
                    obtain2.recycle();
                    obtain.recycle();
                }
            }

            @Override // moe.shizuku.server.IRemoteProcess
            public boolean alive() throws RemoteException {
                Parcel obtain = Parcel.obtain();
                Parcel obtain2 = Parcel.obtain();
                try {
                    obtain.writeInterfaceToken(IRemoteProcess.DESCRIPTOR);
                    this.mRemote.transact(Stub.TRANSACTION_alive, obtain, obtain2, 0);
                    obtain2.readException();
                    return obtain2.readInt() != 0;
                } finally {
                    obtain2.recycle();
                    obtain.recycle();
                }
            }

            @Override // moe.shizuku.server.IRemoteProcess
            public boolean waitForTimeout(long j, String str) throws RemoteException {
                Parcel obtain = Parcel.obtain();
                Parcel obtain2 = Parcel.obtain();
                try {
                    obtain.writeInterfaceToken(IRemoteProcess.DESCRIPTOR);
                    obtain.writeLong(j);
                    obtain.writeString(str);
                    this.mRemote.transact(Stub.TRANSACTION_waitForTimeout, obtain, obtain2, 0);
                    obtain2.readException();
                    return obtain2.readInt() != 0;
                } finally {
                    obtain2.recycle();
                    obtain.recycle();
                }
            }
        }
    }

    public static class _Parcel {
        /* JADX INFO: Access modifiers changed from: private */
        public static <T> T readTypedObject(Parcel parcel, Parcelable.Creator<T> creator) {
            if (parcel.readInt() != 0) {
                return creator.createFromParcel(parcel);
            }
            return null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static <T extends Parcelable> void writeTypedObject(Parcel parcel, T t, int i) {
            if (t != null) {
                parcel.writeInt(1);
                t.writeToParcel(parcel, i);
            } else {
                parcel.writeInt(0);
            }
        }
    }
}
