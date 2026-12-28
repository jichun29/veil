.class public final Lcom/veil/rear/VeilGuard;
.super Ljava/lang/Object;
.source "VeilGuard.java"


# static fields
.field private static final ACTIVITY:Ljava/lang/String; = "Screen"

.field private static atm:Ljava/lang/Object;

.field private static getRoots:Ljava/lang/reflect/Method;

.field private static volatile homeLeft:Z

.field private static volatile lastTouch:J

.field private static moveRoot:Ljava/lang/reflect/Method;


# direct methods
.method public static synthetic $r8$lambda$ypvx7tkjEdNYhfEuLA80R1eS7nQ()V
    .locals 0

    invoke-static {}, Lcom/veil/rear/VeilGuard;->watchTouches()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bringToFront(I)Z
    .locals 9

    .line 175
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.IActivityTaskManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v4, v1, v3

    .line 176
    const-string v5, "moveTaskToFront"

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 175
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 177
    :cond_0
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    .line 178
    array-length v2, v1

    new-array v2, v2, [Ljava/lang/Object;

    .line 179
    nop

    .line 180
    const/4 v3, 0x1

    move v5, v0

    move v6, v3

    :goto_1
    array-length v7, v1

    if-ge v5, v7, :cond_4

    .line 181
    aget-object v7, v1, v5

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_2

    if-eqz v6, :cond_1

    move v6, p0

    goto :goto_2

    :cond_1
    move v6, v0

    :goto_2
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v5

    move v6, v0

    goto :goto_3

    .line 182
    :cond_2
    aget-object v7, v1, v5

    const-class v8, Ljava/lang/String;

    if-ne v7, v8, :cond_3

    const-string v7, "com.android.shell"

    aput-object v7, v2, v5

    .line 180
    :cond_3
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 184
    :cond_4
    sget-object p0, Lcom/veil/rear/VeilGuard;->atm:Ljava/lang/Object;

    invoke-virtual {v4, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    return v3

    .line 189
    :cond_5
    goto :goto_4

    .line 187
    :catchall_0
    move-exception p0

    .line 188
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    :cond_6
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LOG:front_failed:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 190
    :goto_4
    return v0
.end method

.method private static kickIfDark(I)V
    .locals 2

    invoke-static {p0}, Lcom/veil/rear/VeilGuard;->displayState(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_kick_done

    invoke-static {p0}, Lcom/veil/rear/VeilGuard;->wake(I)V

    :cond_kick_done
    return-void
.end method

.method private static displayState(I)I
    .locals 5

    .line 196
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.hardware.display.DisplayManagerGlobal"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInstance"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 197
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getDisplayInfo"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 198
    if-nez p0, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "state"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :goto_1
    return v0

    .line 199
    :catchall_0
    move-exception p0

    .line 200
    return v0
.end method

.method private static findTask(Ljava/lang/String;)[I
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    sget-object v0, Lcom/veil/rear/VeilGuard;->getRoots:Ljava/lang/reflect/Method;

    sget-object v1, Lcom/veil/rear/VeilGuard;->atm:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 75
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 76
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 77
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    .line 78
    const-string v5, "topActivity"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/ComponentName;

    .line 79
    const-string v6, "childTaskNames"

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 80
    const-string v7, "Screen"

    const/4 v8, 0x1

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-virtual {v5}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v5, v8

    goto :goto_1

    :cond_1
    move v5, v2

    .line 81
    :goto_1
    if-nez v5, :cond_3

    if-eqz v6, :cond_3

    .line 82
    array-length v9, v6

    move v10, v2

    :goto_2
    if-ge v10, v9, :cond_3

    aget-object v11, v6, v10

    if-eqz v11, :cond_2

    invoke-virtual {v11, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-virtual {v11, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 84
    :cond_3
    move v8, v5

    :goto_3
    if-eqz v8, :cond_4

    .line 85
    const-string p0, "taskId"

    invoke-virtual {v4, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    const-string v0, "displayId"

    invoke-virtual {v4, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    .line 86
    const-string v1, "visible"

    invoke-virtual {v4, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v1

    filled-new-array {p0, v0, v1}, [I

    move-result-object p0

    .line 85
    return-object p0

    .line 88
    :cond_4
    goto/16 :goto_0

    .line 89
    :cond_5
    return-object v1
.end method

.method private static guard(Ljava/lang/String;IZ)V
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 316
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 317
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/veil/rear/VeilGuard$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0, v1}, Lcom/veil/rear/VeilGuard$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;I)V

    const-string v0, "watch"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 318
    invoke-virtual {v3, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 319
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 321
    :cond_0
    const-string v3, "KEYCODE_BACK"

    const/4 v4, 0x4

    const/4 v5, 0x5

    const-string v6, "quit"

    const-string v7, "back "

    const-string v8, "home"

    if-nez p2, :cond_5

    .line 322
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "OK:guard:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 323
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 324
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    sget-object v9, Ljava/lang/System;->in:Ljava/io/InputStream;

    invoke-direct {v0, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 325
    :cond_1
    :try_start_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_4

    .line 326
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sput-boolean v2, Lcom/veil/rear/VeilGuard;->homeLeft:Z

    .line 327
    :cond_2
    invoke-virtual {v9, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_3

    .line 328
    :try_start_1
    invoke-virtual {v9, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0, v4, v3}, Lcom/veil/rear/VeilGuard;->sendKey(IILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 329
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 331
    :cond_3
    :try_start_2
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_1

    .line 333
    :cond_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 334
    return-void

    .line 324
    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2

    .line 336
    :cond_5
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v9, Ljava/lang/String;

    filled-new-array {v9}, [Ljava/lang/Class;

    move-result-object v9

    const-string v10, "getService"

    invoke-virtual {v0, v10, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v9, "power"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {v0, v10, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 337
    const-string v9, "android.os.IPowerManager$Stub"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    const-class v11, Landroid/os/IBinder;

    filled-new-array {v11}, [Ljava/lang/Class;

    move-result-object v11

    const-string v12, "asInterface"

    invoke-virtual {v9, v12, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9, v10, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    .line 338
    const-string v0, "android.os.IPowerManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    .line 339
    nop

    .line 341
    invoke-virtual {v11}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v12, v0

    const/4 v13, 0x0

    move v14, v13

    :goto_2
    if-ge v14, v12, :cond_7

    aget-object v15, v0, v14

    .line 342
    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v10

    .line 343
    const-string v4, "acquireWakeLock"

    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    array-length v4, v10

    const/16 v5, 0x8

    if-ne v4, v5, :cond_6

    aget-object v4, v10, v13

    const-class v5, Landroid/os/IBinder;

    if-ne v4, v5, :cond_6

    const/4 v4, 0x6

    aget-object v4, v10, v4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v4, v5, :cond_6

    move-object v10, v15

    goto :goto_3

    .line 341
    :cond_6
    add-int/lit8 v14, v14, 0x1

    const/4 v4, 0x4

    const/4 v5, 0x5

    const/4 v10, 0x0

    goto :goto_2

    :cond_7
    const/4 v10, 0x0

    .line 345
    :goto_3
    new-instance v4, Landroid/os/Binder;

    invoke-direct {v4}, Landroid/os/Binder;-><init>()V

    .line 346
    if-eqz v10, :cond_8

    .line 347
    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const/16 v23, 0x0

    const-string v18, "VeilRear:rear"

    const-string v19, "com.android.shell"

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v16, v4

    filled-new-array/range {v16 .. v23}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v10, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "OK:wakelock:"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_4

    .line 350
    :cond_8
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "LOG:no_display_wakelock"

    invoke-virtual {v0, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 352
    :goto_4
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 353
    invoke-static/range {p1 .. p1}, Lcom/veil/rear/VeilGuard;->wake(I)V

    .line 355
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    sget-object v12, Ljava/lang/System;->in:Ljava/io/InputStream;

    invoke-direct {v0, v12}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v5, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 356
    :cond_9
    :try_start_4
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_d

    .line 357
    const-string v0, "wake"

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static/range {p1 .. p1}, Lcom/veil/rear/VeilGuard;->wake(I)V

    .line 358
    :cond_a
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sput-boolean v2, Lcom/veil/rear/VeilGuard;->homeLeft:Z

    .line 359
    :cond_b
    invoke-virtual {v12, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    if-eqz v0, :cond_c

    .line 360
    const/4 v14, 0x5

    :try_start_5
    invoke-virtual {v12, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    const/4 v15, 0x4

    :try_start_6
    invoke-static {v0, v15, v3}, Lcom/veil/rear/VeilGuard;->sendKey(IILjava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_5

    .line 361
    :catchall_3
    move-exception v0

    goto :goto_5

    :catchall_4
    move-exception v0

    const/4 v15, 0x4

    :goto_5
    goto :goto_6

    .line 359
    :cond_c
    const/4 v14, 0x5

    const/4 v15, 0x4

    .line 363
    :goto_6
    :try_start_7
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    if-eqz v0, :cond_9

    .line 365
    :cond_d
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    .line 366
    if-eqz v10, :cond_e

    .line 367
    :try_start_8
    const-string v0, "releaseWakeLock"

    const-class v1, Landroid/os/IBinder;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v11, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v4, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v9, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception v0

    .line 369
    :cond_e
    :goto_7
    return-void

    .line 355
    :catchall_6
    move-exception v0

    move-object v1, v0

    :try_start_9
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_8

    :catchall_7
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw v1
.end method

.method private static initAtm()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 65
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "activity_task"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 66
    const-string v1, "android.app.IActivityTaskManager$Stub"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v3, Landroid/os/IBinder;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "asInterface"

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/VeilGuard;->atm:Ljava/lang/Object;

    .line 67
    const-string v0, "android.app.IActivityTaskManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 68
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-string v2, "getAllRootTaskInfos"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lcom/veil/rear/VeilGuard;->getRoots:Ljava/lang/reflect/Method;

    .line 69
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "moveRootTaskToDisplay"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/VeilGuard;->moveRoot:Ljava/lang/reflect/Method;

    .line 70
    return-void
.end method

.method static synthetic lambda$guard$0(Ljava/lang/String;I)V
    .locals 0

    .line 317
    invoke-static {p0, p1}, Lcom/veil/rear/VeilGuard;->watch(Ljava/lang/String;I)V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 6

    .line 33
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    array-length v2, p0

    if-lez v2, :cond_0

    aget-object v2, p0, v0

    goto :goto_0

    :cond_0
    const-string v2, ""

    .line 34
    :goto_0
    const-string v3, "wake"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 35
    aget-object p0, p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lcom/veil/rear/VeilGuard;->wake(I)V

    .line 36
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "OK:wake"

    invoke-virtual {p0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 37
    :cond_1
    const-string v3, "keepalive"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 38
    aget-object p0, p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/4 v2, 0x0

    invoke-static {v2, p0, v1}, Lcom/veil/rear/VeilGuard;->guard(Ljava/lang/String;IZ)V

    goto/16 :goto_4

    .line 39
    :cond_2
    const-string v3, "guard"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x2

    if-eqz v3, :cond_5

    .line 40
    aget-object v2, p0, v1

    aget-object v3, p0, v4

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    array-length v4, p0

    const/4 v5, 0x4

    if-lt v4, v5, :cond_4

    const-string v4, "1"

    const/4 v5, 0x3

    aget-object p0, p0, v5

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_1

    :cond_3
    move p0, v0

    goto :goto_2

    :cond_4
    :goto_1
    move p0, v1

    :goto_2
    invoke-static {v2, v3, p0}, Lcom/veil/rear/VeilGuard;->guard(Ljava/lang/String;IZ)V

    goto :goto_4

    .line 41
    :cond_5
    const-string v3, "front"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 42
    invoke-static {}, Lcom/veil/rear/VeilGuard;->initAtm()V

    .line 43
    aget-object p0, p0, v1

    invoke-static {p0}, Lcom/veil/rear/VeilGuard;->findTask(Ljava/lang/String;)[I

    move-result-object p0

    .line 44
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    if-nez p0, :cond_6

    const-string p0, "FAIL:task_not_found"

    goto :goto_3

    :cond_6
    aget v3, p0, v0

    invoke-static {v3}, Lcom/veil/rear/VeilGuard;->bringToFront(I)Z

    move-result v3

    if-eqz v3, :cond_7

    aget p0, p0, v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OK:front:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_7
    const-string p0, "FAIL:no_api"

    :goto_3
    invoke-virtual {v2, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 45
    goto :goto_4

    :cond_8
    const-string v3, "project"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 46
    aget-object v2, p0, v1

    aget-object p0, p0, v4

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {v2, p0}, Lcom/veil/rear/VeilGuard;->project(Ljava/lang/String;I)V

    goto :goto_4

    .line 48
    :cond_9
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "FAIL:usage"

    invoke-virtual {p0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 49
    invoke-static {v4}, Ljava/lang/System;->exit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    :goto_4
    goto :goto_5

    .line 51
    :catchall_0
    move-exception p0

    .line 52
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_a

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 53
    :cond_a
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "FAIL:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 54
    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 56
    :goto_5
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 57
    return-void
.end method

.method private static project(Ljava/lang/String;I)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    invoke-static {}, Lcom/veil/rear/VeilGuard;->initAtm()V

    .line 111
    invoke-static {p0}, Lcom/veil/rear/VeilGuard;->findTask(Ljava/lang/String;)[I

    move-result-object v0

    .line 112
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    aget v3, v0, v2

    if-ne v3, p1, :cond_0

    aget v3, v0, v1

    if-ne v3, v2, :cond_0

    .line 113
    invoke-static {p1}, Lcom/veil/rear/VeilGuard;->wake(I)V

    .line 114
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p1, "OK:already"

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 115
    return-void

    .line 117
    :cond_0
    const/4 v3, 0x0

    if-eqz v0, :cond_2

    aget v4, v0, v2

    if-eqz v4, :cond_2

    .line 120
    aget v0, v0, v3

    invoke-static {v0}, Lcom/veil/rear/VeilGuard;->removeTask(I)V

    .line 121
    move v0, v3

    :goto_0
    const/16 v4, 0x14

    if-ge v0, v4, :cond_1

    invoke-static {p0}, Lcom/veil/rear/VeilGuard;->findTask(Ljava/lang/String;)[I

    move-result-object v4

    if-eqz v4, :cond_1

    const-wide/16 v4, 0x64

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 122
    :cond_1
    const/4 v0, 0x0

    .line 124
    :cond_2
    if-nez v0, :cond_3

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "/.Screen"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v4, "am"

    const-string v5, "start"

    const-string v6, "-W"

    const-string v7, "--display"

    const-string v8, "0"

    const-string v9, "-n"

    filled-new-array/range {v4 .. v10}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/VeilGuard;->run([Ljava/lang/String;)Ljava/lang/String;

    .line 126
    const-wide/16 v4, 0x9c4

    invoke-static {p0, v4, v5}, Lcom/veil/rear/VeilGuard;->waitTask(Ljava/lang/String;J)[I

    move-result-object v0

    .line 127
    if-nez v0, :cond_3

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "FAIL:task_not_found"

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    .line 130
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/.MainActivity"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "--activity-reorder-to-front"

    const-string v5, "am"

    const-string v6, "start"

    const-string v7, "-W"

    const-string v8, "--display"

    const-string v9, "0"

    const-string v10, "-n"

    filled-new-array/range {v5 .. v12}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/veil/rear/VeilGuard;->run([Ljava/lang/String;)Ljava/lang/String;

    .line 131
    const-wide/16 v4, 0x2bc

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 132
    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_5

    .line 133
    sget-object v5, Lcom/veil/rear/VeilGuard;->moveRoot:Ljava/lang/reflect/Method;

    sget-object v6, Lcom/veil/rear/VeilGuard;->atm:Ljava/lang/Object;

    aget v7, v0, v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    const-wide/16 v5, 0x104

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    .line 135
    invoke-static {p0}, Lcom/veil/rear/VeilGuard;->findTask(Ljava/lang/String;)[I

    move-result-object v5

    .line 136
    if-eqz v5, :cond_4

    aget v6, v5, v2

    if-ne v6, p1, :cond_4

    .line 137
    invoke-static {p1}, Lcom/veil/rear/VeilGuard;->wake(I)V

    .line 138
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget v0, v5, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OK:moved:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 139
    return-void

    .line 141
    :cond_4
    invoke-static {p1}, Lcom/veil/rear/VeilGuard;->wake(I)V

    .line 132
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 143
    :cond_5
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p1, "FAIL:move_not_confirmed"

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 144
    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    .line 145
    return-void
.end method

.method private static removeTask(I)V
    .locals 3

    .line 94
    :try_start_0
    const-string v0, "android.app.IActivityTaskManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "removeTask"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v1, Lcom/veil/rear/VeilGuard;->atm:Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    goto :goto_0

    .line 95
    :catchall_0
    move-exception v0

    .line 96
    const-string v0, "remove"

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, "am"

    const-string v2, "stack"

    filled-new-array {v1, v2, v0, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/VeilGuard;->run([Ljava/lang/String;)Ljava/lang/String;

    .line 98
    :goto_0
    return-void
.end method

.method private static varargs run([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 374
    :try_start_0
    new-instance v1, Ljava/lang/ProcessBuilder;

    invoke-direct {v1, p0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 375
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 376
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 377
    :cond_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 378
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 381
    goto :goto_2

    .line 375
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 379
    :catchall_2
    move-exception p0

    .line 380
    const-string v1, "ERR:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static sendKey(IILjava/lang/String;)V
    .locals 20

    .line 154
    const-string v0, "android.hardware.input.InputManagerGlobal"

    const-string v1, "android.hardware.input.InputManager"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v0, 0x2

    if-ge v3, v0, :cond_1

    aget-object v4, v1, v3

    .line 156
    :try_start_0
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 157
    const-string v5, "getInstance"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v2, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 158
    const-string v6, "injectInputEvent"

    const-class v7, Landroid/view/InputEvent;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v7, v8}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 159
    const-class v6, Landroid/view/InputEvent;

    const-string v7, "setDisplayId"

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v8}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 160
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v15

    .line 161
    const/4 v7, 0x1

    filled-new-array {v2, v7}, [I

    move-result-object v17

    move v14, v2

    :goto_1
    if-ge v14, v0, :cond_0

    aget v12, v17, v14

    .line 162
    new-instance v13, Landroid/view/KeyEvent;

    const/16 v18, 0x0

    move-object v7, v13

    move-wide v8, v15

    move-wide v10, v15

    move-object v2, v13

    move/from16 v13, p1

    move/from16 v19, v14

    move/from16 v14, v18

    invoke-direct/range {v7 .. v14}, Landroid/view/KeyEvent;-><init>(JJIII)V

    .line 163
    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v2, v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
    add-int/lit8 v14, v19, 0x1

    const/4 v2, 0x0

    goto :goto_1

    .line 166
    :cond_0
    return-void

    .line 167
    :catchall_0
    move-exception v0

    .line 154
    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x0

    goto :goto_0

    .line 169
    :cond_1
    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "keyevent"

    const-string v2, "input"

    const-string v3, "-d"

    move-object/from16 v4, p2

    filled-new-array {v2, v3, v0, v1, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/VeilGuard;->run([Ljava/lang/String;)Ljava/lang/String;

    .line 170
    return-void
.end method

.method private static topTaskOn(I)I
    .locals 4

    .line 207
    :try_start_0
    sget-object v0, Lcom/veil/rear/VeilGuard;->getRoots:Ljava/lang/reflect/Method;

    sget-object v1, Lcom/veil/rear/VeilGuard;->atm:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 208
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 209
    const-string v3, "displayId"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    if-ne v3, p0, :cond_0

    const-string p0, "taskId"

    invoke-virtual {v2, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 210
    :cond_0
    goto :goto_0

    .line 211
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 212
    const/4 p0, -0x1

    return p0
.end method

.method private static waitTask(Ljava/lang/String;J)[I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 103
    :goto_0
    invoke-static {p0}, Lcom/veil/rear/VeilGuard;->findTask(Ljava/lang/String;)[I

    move-result-object p1

    .line 104
    if-nez p1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    cmp-long p2, v2, v0

    if-lez p2, :cond_0

    goto :goto_1

    .line 105
    :cond_0
    const-wide/16 p1, 0x64

    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V

    .line 106
    goto :goto_0

    .line 104
    :cond_1
    :goto_1
    return-object p1
.end method

.method private static wake(I)V
    .locals 2

    .line 150
    const/16 v0, 0xe0

    const-string v1, "KEYCODE_WAKEUP"

    invoke-static {p0, v0, v1}, Lcom/veil/rear/VeilGuard;->sendKey(IILjava/lang/String;)V

    .line 151
    return-void
.end method

.method private static watch(Ljava/lang/String;I)V
    .locals 28

    .line 245
    move/from16 v0, p1

    .line 246
    nop

    .line 247
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x1f40

    add-long/2addr v1, v3

    .line 248
    nop

    .line 249
    new-instance v5, Ljava/lang/Thread;

    new-instance v6, Lcom/veil/rear/VeilGuard$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lcom/veil/rear/VeilGuard$$ExternalSyntheticLambda1;-><init>()V

    const-string v7, "touches"

    invoke-direct {v5, v6, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 250
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 251
    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    .line 253
    :try_start_0
    invoke-static {}, Lcom/veil/rear/VeilGuard;->initAtm()V

    const/4 v5, -0x1

    const/4 v7, 0x0

    move v12, v5

    move v13, v12

    move/from16 v16, v7

    move/from16 v17, v16

    const-wide/16 v10, 0x0

    const-wide/16 v14, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    .line 255
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v22

    .line 256
    cmp-long v22, v22, v10

    if-gez v22, :cond_0

    const-wide/16 v22, 0x64

    goto :goto_1

    :cond_0
    const-wide/16 v22, 0x190

    :goto_1
    invoke-static/range {v22 .. v23}, Ljava/lang/Thread;->sleep(J)V

    .line 257
    invoke-static/range {p0 .. p0}, Lcom/veil/rear/VeilGuard;->findTask(Ljava/lang/String;)[I

    move-result-object v22

    .line 258
    if-nez v22, :cond_1

    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v9, "LOG:task_gone"

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v8}, Ljava/io/PrintStream;->flush()V

    invoke-static {v7}, Ljava/lang/System;->exit(I)V

    .line 259
    :cond_1
    invoke-static {v7}, Lcom/veil/rear/VeilGuard;->displayState(I)I

    move-result v8

    invoke-static/range {p1 .. p1}, Lcom/veil/rear/VeilGuard;->displayState(I)I

    move-result v9

    .line 260
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v25

    .line 261
    const/4 v7, 0x2

    if-ne v9, v7, :cond_2

    if-eq v13, v5, :cond_2

    if-ne v13, v7, :cond_3

    :cond_2
    if-ne v8, v7, :cond_4

    if-eq v12, v5, :cond_4

    if-eq v12, v7, :cond_4

    :cond_3
    const-wide/16 v20, 0xfa0

    add-long v20, v25, v20

    .line 265
    :cond_4
    if-eq v9, v7, :cond_5

    if-ne v13, v7, :cond_5

    const-wide/16 v10, 0xbb8

    add-long v10, v25, v10

    const/4 v5, 0x0

    goto :goto_2

    .line 266
    :cond_5
    move/from16 v5, v17

    :goto_2
    if-ne v8, v12, :cond_6

    if-eq v9, v13, :cond_7

    :cond_6
    add-long v1, v25, v3

    .line 267
    :cond_7
    nop

    .line 268
    nop

    .line 270
    aget v12, v22, v6

    if-ne v12, v0, :cond_d

    if-eq v8, v7, :cond_8

    if-ne v9, v7, :cond_d

    :cond_8
    sub-long v12, v25, v14

    cmp-long v27, v25, v1

    if-ltz v27, :cond_a

    if-lez v16, :cond_9

    goto :goto_3

    :cond_9
    const/16 v27, 0x2710

    goto :goto_4

    :cond_a
    :goto_3
    const/16 v27, 0x3e8

    :goto_4
    move/from16 v3, v27

    int-to-long v3, v3

    cmp-long v3, v12, v3

    if-lez v3, :cond_d

    .line 271
    nop

    .line 272
    const-string v3, "0 still"

    const/4 v4, 0x0

    aget v12, v22, v4

    invoke-static {v12}, Lcom/veil/rear/RearPicture;->of(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    add-int/lit8 v16, v16, 0x1

    move/from16 v3, v16

    goto :goto_5

    :cond_b
    const/4 v3, 0x0

    .line 273
    :goto_5
    if-ne v3, v7, :cond_c

    .line 274
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 v12, 0x0

    aget v13, v22, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "LOG:picture_on_main:"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 275
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v4}, Ljava/io/PrintStream;->flush()V

    .line 278
    :cond_c
    move/from16 v16, v3

    move-wide/from16 v14, v25

    :cond_d
    cmp-long v3, v25, v10

    if-gez v3, :cond_e

    if-eq v9, v7, :cond_e

    aget v3, v22, v6

    if-ne v3, v0, :cond_e

    const/4 v3, 0x3

    if-ge v5, v3, :cond_e

    invoke-static/range {p1 .. p1}, Lcom/veil/rear/VeilGuard;->topTaskOn(I)I

    move-result v3

    const/4 v4, 0x0

    aget v12, v22, v4

    if-eq v3, v12, :cond_e

    .line 279
    add-int/lit8 v5, v5, 0x1

    .line 280
    aget v3, v22, v4

    invoke-static {v3}, Lcom/veil/rear/VeilGuard;->bringToFront(I)Z

    .line 281
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget v12, v22, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "LOG:front_dark:"

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 282
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v3}, Ljava/io/PrintStream;->flush()V

    .line 286
    :cond_e
    aget v3, v22, v6

    if-ne v3, v0, :cond_f

    aget v3, v22, v7

    if-nez v3, :cond_f

    if-ne v9, v7, :cond_f

    move v3, v6

    goto :goto_6

    :cond_f
    const/4 v3, 0x0

    .line 289
    :goto_6
    if-nez v3, :cond_10

    const/4 v3, 0x0

    sput-boolean v3, Lcom/veil/rear/VeilGuard;->homeLeft:Z

    const-wide/16 v18, 0x0

    goto/16 :goto_7

    .line 290
    :cond_10
    move-wide/from16 v3, v18

    const-wide/16 v12, 0x0

    cmp-long v18, v3, v12

    if-nez v18, :cond_11

    move-wide/from16 v18, v25

    goto :goto_7

    .line 291
    :cond_11
    sget-boolean v18, Lcom/veil/rear/VeilGuard;->homeLeft:Z

    if-nez v18, :cond_12

    sub-long v18, v25, v3

    const-wide/16 v23, 0x12c

    cmp-long v18, v18, v23

    if-lez v18, :cond_12

    .line 292
    nop

    .line 293
    const/4 v3, 0x0

    aget v4, v22, v3

    invoke-static {v4}, Lcom/veil/rear/VeilGuard;->bringToFront(I)Z

    .line 294
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget v12, v22, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "LOG:front_swipe:"

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 295
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v3}, Ljava/io/PrintStream;->flush()V

    const-wide/16 v18, 0x0

    goto :goto_7

    .line 297
    :cond_12
    sget-wide v12, Lcom/veil/rear/VeilGuard;->lastTouch:J

    invoke-static {v3, v4, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    sub-long v12, v25, v12

    const-wide/16 v18, 0x7530

    cmp-long v12, v12, v18

    if-lez v12, :cond_13

    .line 298
    nop

    .line 299
    const/4 v3, 0x0

    aget v4, v22, v3

    invoke-static {v4}, Lcom/veil/rear/VeilGuard;->bringToFront(I)Z

    .line 300
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget v12, v22, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "LOG:front_idle:"

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 301
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v3}, Ljava/io/PrintStream;->flush()V

    const-wide/16 v18, 0x0

    goto :goto_7

    .line 297
    :cond_13
    move-wide/from16 v18, v3

    .line 304
    :goto_7
    cmp-long v3, v25, v20

    if-gez v3, :cond_14

    aget v3, v22, v6

    if-ne v3, v0, :cond_14

    aget v3, v22, v7

    if-nez v3, :cond_14

    if-ne v9, v7, :cond_14

    .line 305
    const/4 v3, 0x0

    aget v4, v22, v3

    invoke-static {v4}, Lcom/veil/rear/VeilGuard;->bringToFront(I)Z

    .line 306
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget v7, v22, v3

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "LOG:front:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 307
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v4}, Ljava/io/PrintStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_8

    .line 304
    :cond_14
    const/4 v3, 0x0

    # 常亮：背屏不在亮屏态就补一次 KEYCODE_WAKEUP
    invoke-static/range {p1 .. p1}, Lcom/veil/rear/VeilGuard;->kickIfDark(I)V

    .line 309
    :goto_8
    move v7, v3

    move/from16 v17, v5

    move v12, v8

    move v13, v9

    const-wide/16 v3, 0x1f40

    const/4 v5, -0x1

    goto/16 :goto_0

    .line 310
    :catchall_0
    move-exception v0

    .line 311
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LOG:watch_stopped:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 313
    return-void
.end method

.method private static watchTouches()V
    .locals 7

    .line 224
    nop

    .line 225
    const-string v0, "getevent"

    const-string v1, "-i"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/VeilGuard;->run([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v4, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v5, v0, v3

    .line 226
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 227
    const-string v6, "add device"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v4, 0x2f

    invoke-virtual {v5, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 228
    :cond_0
    const-string v6, "name:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "Xiaomi_Touch_Input_1"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    move-object v2, v4

    goto :goto_2

    .line 225
    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 230
    :cond_2
    :goto_2
    if-nez v2, :cond_3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "LOG:no_rear_touch"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    return-void

    .line 231
    :cond_3
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LOG:rear_touch:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 232
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 233
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 234
    const/16 v1, 0x600

    :try_start_1
    new-array v1, v1, [B

    .line 235
    :goto_3
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/veil/rear/VeilGuard;->lastTouch:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 236
    :cond_4
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 239
    goto :goto_5

    .line 233
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 236
    :catchall_2
    move-exception v0

    .line 237
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LOG:touch_stopped:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 238
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 240
    :goto_5
    return-void
.end method
