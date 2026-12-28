.class public Lcom/veil/rear/RearHelper;
.super Ljava/lang/Object;
.source "RearHelper.java"


# static fields
.field private static final LYNK:Ljava/lang/String; = "com.lynkco.customer"

.field private static atm:Ljava/lang/Object;

.field private static moveRoot:Ljava/lang/reflect/Method;

.field private static rootTasks:Ljava/lang/reflect/Method;

.field private static user:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static debugActivity(I)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    invoke-static {}, Lcom/veil/rear/RearHelper;->initAtm()V

    .line 102
    sget-object v0, Lcom/veil/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    sget-object v1, Lcom/veil/rear/RearHelper;->atm:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 103
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 104
    const-string v3, "displayId"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    if-ne v3, p0, :cond_0

    const-string v3, "visible"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 105
    :cond_1
    const-string v3, "topActivity"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ComponentName;

    .line 106
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 107
    :cond_2
    goto :goto_0

    .line 108
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "\u672a\u627e\u5230\u524d\u53f0\u9875\u9762"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static displayExists(I)Z
    .locals 5

    .line 122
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

    .line 123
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
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 124
    :catchall_0
    move-exception p0

    return v0
.end method

.method private static displayThere(I)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 386
    const-string v0, "android.hardware.display.DisplayManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 387
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getDisplayInfo"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    const-string v4, "getInstance"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v3, 0x0

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method private static fresh(Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 155
    invoke-static {}, Lcom/veil/rear/RearHelper;->initAtm()V

    .line 156
    sget-object v0, Lcom/veil/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    sget-object v1, Lcom/veil/rear/RearHelper;->atm:Ljava/lang/Object;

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

    .line 157
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 158
    const-string v3, "topActivity"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ComponentName;

    .line 159
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "userId"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    sget v4, Lcom/veil/rear/RearHelper;->user:I

    if-ne v3, v4, :cond_0

    const-string v3, "displayId"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 160
    :cond_0
    goto :goto_0

    .line 161
    :cond_1
    new-instance v0, Ljava/lang/ProcessBuilder;

    const-string v1, "--user"

    const-string v2, "0"

    const-string v3, "am"

    const-string v4, "force-stop"

    filled-new-array {v3, v4, v1, v2, p0}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 162
    const-wide/16 v0, 0x5dc

    invoke-static {p0, v0, v1}, Lcom/veil/rear/RearHelper;->waitDead(Ljava/lang/String;J)V

    .line 163
    return-void
.end method

.method private static initAtm()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 91
    sget-object v0, Lcom/veil/rear/RearHelper;->atm:Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-void

    .line 92
    :cond_0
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

    .line 93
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

    sput-object v0, Lcom/veil/rear/RearHelper;->atm:Ljava/lang/Object;

    .line 94
    const-string v0, "android.app.IActivityTaskManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 95
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-string v2, "getAllRootTaskInfos"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lcom/veil/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    .line 96
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "moveRootTaskToDisplay"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/RearHelper;->moveRoot:Ljava/lang/reflect/Method;

    .line 97
    return-void
.end method

.method private static keep(ILjava/lang/String;)V
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 221
    move/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    if-le v0, v2, :cond_18

    .line 222
    invoke-static {}, Lcom/veil/rear/RearHelper;->initAtm()V

    .line 223
    nop

    .line 224
    const/4 v3, 0x0

    move v6, v3

    move v7, v6

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    .line 226
    :goto_0
    if-eqz v6, :cond_0

    const-wide/16 v14, 0x12c

    goto :goto_1

    :cond_0
    const-wide/16 v14, 0x2bc

    :goto_1
    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V

    .line 227
    invoke-static/range {p0 .. p0}, Lcom/veil/rear/RearHelper;->displayExists(I)Z

    move-result v14

    if-nez v14, :cond_1

    return-void

    .line 228
    :cond_1
    nop

    .line 229
    nop

    .line 230
    sget-object v14, Lcom/veil/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    sget-object v15, Lcom/veil/rear/RearHelper;->atm:Ljava/lang/Object;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v14, v15, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move/from16 v16, v3

    move/from16 v18, v16

    const/4 v15, -0x1

    const/16 v17, -0x1

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 231
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    .line 232
    const-string v4, "topActivity"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/ComponentName;

    .line 233
    if-eqz v4, :cond_6

    const-string v5, "userId"

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    move-object/from16 v22, v2

    sget v2, Lcom/veil/rear/RearHelper;->user:I

    if-eq v5, v2, :cond_2

    goto :goto_4

    .line 234
    :cond_2
    const-string v2, "displayId"

    invoke-virtual {v3, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    .line 235
    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 236
    const-string v5, "taskId"

    if-ne v2, v0, :cond_4

    if-eqz v4, :cond_3

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    move v15, v2

    goto :goto_3

    :cond_3
    const/16 v16, 0x1

    goto :goto_3

    .line 237
    :cond_4
    if-nez v2, :cond_5

    if-eqz v4, :cond_5

    .line 238
    invoke-virtual {v3, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    .line 239
    const-string v4, "visible"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    or-int v3, v18, v3

    move/from16 v17, v2

    move/from16 v18, v3

    .line 241
    :cond_5
    :goto_3
    move-object/from16 v2, v22

    const/4 v3, 0x0

    goto :goto_2

    .line 233
    :cond_6
    move-object/from16 v22, v2

    .line 230
    :goto_4
    move-object/from16 v2, v22

    const/4 v3, 0x0

    goto :goto_2

    .line 242
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 243
    if-ltz v15, :cond_8

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    goto/16 :goto_0

    .line 244
    :cond_8
    if-eqz v16, :cond_9

    return-void

    .line 245
    :cond_9
    if-nez v7, :cond_a

    const/4 v2, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 246
    :cond_a
    const-string v4, "OK:closed"

    const-string v5, "LynkKeep"

    if-nez v6, :cond_e

    .line 247
    if-gez v17, :cond_d

    .line 249
    const-wide/16 v14, 0x0

    cmp-long v16, v10, v14

    if-nez v16, :cond_b

    move-wide v10, v2

    .line 250
    :cond_b
    sub-long/2addr v2, v10

    const-wide/16 v14, 0x7d0

    cmp-long v2, v2, v14

    if-gez v2, :cond_c

    const/4 v2, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 251
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ended"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 253
    return-void

    .line 255
    :cond_d
    nop

    .line 256
    nop

    .line 257
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " was opened on the main screen"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    move-wide v8, v2

    const/4 v6, 0x1

    .line 259
    :cond_e
    if-nez v18, :cond_17

    sub-long v14, v2, v8

    const-wide/16 v22, 0x5dc

    cmp-long v14, v14, v22

    if-gez v14, :cond_f

    const/4 v3, 0x0

    goto/16 :goto_7

    .line 260
    :cond_f
    const-wide/16 v14, 0x0

    cmp-long v16, v12, v14

    if-nez v16, :cond_10

    move-wide v12, v2

    .line 261
    :cond_10
    sub-long/2addr v2, v12

    const-wide/16 v20, 0x320

    cmp-long v2, v2, v20

    if-gez v2, :cond_11

    const/4 v2, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 262
    :cond_11
    const-string v2, "com.lynkco.customer"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    .line 264
    new-instance v3, Ljava/lang/ProcessBuilder;

    const-string v12, "-f"

    const-string v13, "RearHelper lend"

    const-string v14, "pgrep"

    filled-new-array {v14, v12, v13}, [Ljava/lang/String;

    move-result-object v12

    invoke-direct {v3, v12}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 265
    invoke-virtual {v3}, Ljava/lang/Process;->waitFor()I

    move-result v3

    if-nez v3, :cond_12

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-wide/16 v12, 0x0

    goto/16 :goto_0

    .line 267
    :cond_12
    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/veil/rear/RearHelper;->removeTasks(Ljava/lang/String;I)V

    .line 268
    const-wide/16 v6, 0x9c4

    invoke-static {v2, v6, v7}, Lcom/veil/rear/RearHelper;->waitDead(Ljava/lang/String;J)V

    .line 269
    const/4 v14, -0x1

    goto :goto_5

    .line 262
    :cond_13
    move/from16 v14, v17

    .line 271
    :goto_5
    if-ltz v14, :cond_14

    sget-object v2, Lcom/veil/rear/RearHelper;->moveRoot:Ljava/lang/reflect/Method;

    sget-object v3, Lcom/veil/rear/RearHelper;->atm:Ljava/lang/Object;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v2, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    :cond_14
    if-ltz v14, :cond_15

    const-string v2, " moved back to "

    goto :goto_6

    :cond_15
    const-string v2, " to be started again on "

    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    if-ltz v14, :cond_16

    const-string v4, "OK:returned"

    :cond_16
    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 274
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 275
    return-void

    .line 259
    :cond_17
    const/4 v3, 0x0

    :goto_7
    const/4 v2, 0x1

    const-wide/16 v12, 0x0

    goto/16 :goto_0

    .line 221
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static launchVehicle(IZZ)V
    .locals 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 305
    move/from16 v0, p0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1b

    .line 306
    const-string v2, "android.os.ServiceManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    .line 307
    const-string v4, "getService"

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "activity_task"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 308
    const-string v3, "android.app.IActivityTaskManager$Stub"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-class v5, Landroid/os/IBinder;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    .line 309
    const-string v6, "asInterface"

    invoke-virtual {v3, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 310
    const-string v3, "android.app.IActivityTaskManager"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 311
    const-string v4, "getAllRootTaskInfos"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 312
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v7}, [Ljava/lang/Class;

    move-result-object v6

    const-string v7, "moveRootTaskToDisplay"

    invoke-virtual {v3, v7, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 313
    nop

    .line 314
    const-string v6, "taskId"

    const-string v7, "displayId"

    const-string v8, "LynkCoTabMainActivity"

    const-string v9, "userId"

    const-string v10, "topActivity"

    const-string v11, "LynkMove"

    const-string v12, "com.lynkco.customer"

    if-eqz p1, :cond_6

    .line 315
    new-array v13, v5, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_5

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 316
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    .line 317
    invoke-virtual {v15, v10}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/ComponentName;

    .line 318
    if-eqz v5, :cond_4

    invoke-virtual {v15, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    move-object/from16 p1, v13

    sget v13, Lcom/veil/rear/RearHelper;->user:I

    if-ne v1, v13, :cond_3

    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v5}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 319
    :cond_0
    invoke-virtual {v15, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    .line 320
    if-ne v1, v0, :cond_1

    .line 321
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Reused virtual display "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    return-void

    .line 324
    :cond_1
    if-nez v1, :cond_2

    .line 325
    invoke-virtual {v15, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v1, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Reused existing vehicle task on "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    return-void

    .line 329
    :cond_2
    move-object/from16 v13, p1

    const/4 v1, 0x1

    const/4 v5, 0x0

    goto/16 :goto_0

    .line 318
    :cond_3
    :goto_1
    move-object/from16 v13, p1

    goto :goto_2

    :cond_4
    move-object/from16 p1, v13

    :goto_2
    const/4 v1, 0x1

    const/4 v5, 0x0

    goto/16 :goto_0

    .line 330
    :cond_5
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 332
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    .line 333
    new-instance v1, Ljava/lang/ProcessBuilder;

    sget v5, Lcom/veil/rear/RearHelper;->user:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v19

    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v21

    .line 334
    if-eqz p2, :cond_7

    const-string v5, "0x10800000"

    goto :goto_3

    :cond_7
    const-string v5, "0x10000000"

    :goto_3
    move-object/from16 v24, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v15, "/com.geely.lynkco.main.activity.LynkCoEntranceActivity"

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v29

    const-string v16, "am"

    const-string v17, "start"

    const-string v18, "--user"

    const-string v20, "--display"

    const-string v22, "--activity-no-animation"

    const-string v23, "-f"

    const-string v25, "--ei"

    const-string v26, "CurrentIndex"

    const-string v27, "2"

    const-string v28, "-n"

    filled-new-array/range {v16 .. v29}, [Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 335
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->inheritIO()Ljava/lang/ProcessBuilder;

    move-result-object v1

    .line 336
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v5

    .line 337
    nop

    .line 338
    nop

    .line 339
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p1, v5

    const-string v5, "Cold launch on "

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v11, v5}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    nop

    .line 341
    invoke-static/range {p0 .. p0}, Lcom/veil/rear/RearHelper;->displayThere(I)Z

    move-result v5

    const-wide/16 v16, 0x0

    move-wide v14, v13

    move-wide/from16 v20, v16

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v13, p1

    move-object/from16 p1, v1

    const/4 v1, 0x0

    .line 342
    :goto_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v22

    sub-long v22, v22, v14

    const-wide/16 v24, 0x1f40

    cmp-long v22, v22, v24

    if-gez v22, :cond_19

    .line 343
    if-eqz v5, :cond_8

    invoke-static/range {p0 .. p0}, Lcom/veil/rear/RearHelper;->displayThere(I)Z

    move-result v18

    if-nez v18, :cond_8

    .line 345
    invoke-virtual {v13}, Ljava/lang/Process;->destroy()V

    .line 346
    move/from16 p2, v5

    new-instance v5, Ljava/lang/ProcessBuilder;

    sget v18, Lcom/veil/rear/RearHelper;->user:I

    move/from16 v22, v1

    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v23, v13

    const-string v13, "am"

    move-object/from16 v24, v8

    const-string v8, "force-stop"

    move-wide/from16 v25, v14

    const-string v14, "--user"

    filled-new-array {v13, v8, v14, v1, v12}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I

    .line 347
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Display "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " is gone"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    goto :goto_5

    .line 343
    :cond_8
    move/from16 v22, v1

    move/from16 p2, v5

    move-object/from16 v24, v8

    move-object/from16 v23, v13

    move-wide/from16 v25, v14

    .line 350
    :goto_5
    nop

    .line 351
    nop

    .line 352
    const/4 v1, 0x0

    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v8, v1

    move v13, v8

    move/from16 v18, v13

    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_10

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 353
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    .line 354
    invoke-virtual {v15, v10}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ComponentName;

    .line 355
    if-eqz v1, :cond_e

    move-object/from16 v27, v4

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-virtual {v15, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    move-object/from16 v28, v5

    sget v5, Lcom/veil/rear/RearHelper;->user:I

    if-eq v4, v5, :cond_9

    move-object/from16 v4, v24

    goto/16 :goto_8

    .line 356
    :cond_9
    invoke-virtual {v15, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    .line 357
    nop

    .line 358
    if-ne v4, v0, :cond_a

    const/16 v18, 0x1

    .line 359
    :cond_a
    if-nez v4, :cond_b

    const-string v5, "visible"

    invoke-virtual {v15, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 360
    invoke-virtual {v15, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v1, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long v4, v4, v25

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Moved at "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " ms"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v4, v24

    goto :goto_7

    .line 362
    :cond_b
    if-ne v4, v0, :cond_c

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v4, v24

    invoke-virtual {v1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 363
    const/4 v13, 0x1

    goto :goto_7

    .line 362
    :cond_c
    move-object/from16 v4, v24

    .line 365
    :cond_d
    :goto_7
    move-object/from16 v24, v4

    move-object/from16 v4, v27

    move-object/from16 v5, v28

    const/4 v1, 0x0

    const/4 v8, 0x1

    goto/16 :goto_6

    .line 355
    :cond_e
    move-object/from16 v27, v4

    :cond_f
    move-object/from16 v28, v5

    move-object/from16 v4, v24

    .line 352
    :goto_8
    move-object/from16 v24, v4

    move-object/from16 v4, v27

    move-object/from16 v5, v28

    const/4 v1, 0x0

    goto/16 :goto_6

    .line 367
    :cond_10
    move-object/from16 v27, v4

    move-object/from16 v4, v24

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    .line 368
    if-nez v8, :cond_15

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Process;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_11

    move/from16 v5, v22

    goto :goto_9

    .line 369
    :cond_11
    cmp-long v1, v20, v16

    if-nez v1, :cond_12

    move-wide/from16 v20, v14

    move/from16 v1, v22

    move-wide/from16 v14, v25

    goto :goto_a

    .line 370
    :cond_12
    sub-long v28, v14, v20

    const-wide/16 v30, 0x2bc

    cmp-long v1, v28, v30

    if-lez v1, :cond_13

    const/4 v1, 0x3

    move/from16 v5, v22

    if-ge v5, v1, :cond_14

    .line 371
    add-int/lit8 v1, v5, 0x1

    .line 372
    nop

    .line 373
    nop

    .line 374
    invoke-virtual/range {p1 .. p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v5

    .line 375
    const-string v8, "Its page is gone, start again"

    invoke-static {v11, v8}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v23, v5

    move-wide/from16 v20, v16

    goto :goto_a

    .line 370
    :cond_13
    move/from16 v5, v22

    .line 377
    :cond_14
    move v1, v5

    move-wide/from16 v14, v25

    goto :goto_a

    .line 368
    :cond_15
    move/from16 v5, v22

    :goto_9
    move v1, v5

    move-wide/from16 v20, v16

    move-wide/from16 v14, v25

    .line 377
    :goto_a
    if-eqz v13, :cond_16

    const/4 v5, 0x1

    add-int/lit8 v19, v19, 0x1

    move/from16 v8, v19

    goto :goto_b

    :cond_16
    const/4 v5, 0x1

    const/4 v8, 0x0

    .line 378
    :goto_b
    const/16 v5, 0xa

    if-lt v8, v5, :cond_17

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Process;->isAlive()Z

    move-result v5

    if-nez v5, :cond_17

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Process;->exitValue()I

    move-result v5

    if-nez v5, :cond_17

    return-void

    .line 379
    :cond_17
    if-eqz v13, :cond_18

    const-wide/16 v24, 0x2d

    goto :goto_c

    :cond_18
    const-wide/16 v24, 0x10

    :goto_c
    invoke-static/range {v24 .. v25}, Ljava/lang/Thread;->sleep(J)V

    .line 380
    move/from16 v5, p2

    move/from16 v19, v8

    move-object/from16 v13, v23

    move-object v8, v4

    move-object/from16 v4, v27

    goto/16 :goto_4

    .line 382
    :cond_19
    if-eqz v18, :cond_1a

    const-string v0, "It stays on another page"

    invoke-static {v11, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 383
    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u7231\u8f66\u9875\u9762\u672a\u8fdb\u5165\u865a\u62df\u5c4f"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 305
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid display"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static lend(IZ)V
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 179
    move/from16 v0, p0

    invoke-static {}, Lcom/veil/rear/RearHelper;->initAtm()V

    .line 180
    invoke-static {}, Lcom/veil/rear/RearHelper;->lynkTask()[I

    move-result-object v1

    .line 181
    const-wide/16 v2, 0x9c4

    const-string v4, "com.lynkco.customer"

    const/4 v5, 0x1

    if-eqz v1, :cond_0

    aget v6, v1, v5

    if-eqz v6, :cond_0

    .line 182
    aget v1, v1, v5

    invoke-static {v4, v1}, Lcom/veil/rear/RearHelper;->removeTasks(Ljava/lang/String;I)V

    .line 183
    invoke-static {v4, v2, v3}, Lcom/veil/rear/RearHelper;->waitDead(Ljava/lang/String;J)V

    .line 185
    :cond_0
    invoke-static {}, Lcom/veil/rear/RearHelper;->openOnMain()V

    .line 186
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v6, "OK:lent"

    invoke-virtual {v1, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 187
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1}, Ljava/io/PrintStream;->flush()V

    .line 188
    if-le v0, v5, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ", cast "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " waits"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v1, ""

    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "opened on the main screen"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v6, "LynkLend"

    invoke-static {v6, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    if-gt v0, v5, :cond_2

    return-void

    .line 190
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    move-wide v11, v9

    move-wide v13, v11

    .line 192
    :goto_1
    const-wide/16 v15, 0x12c

    invoke-static/range {v15 .. v16}, Ljava/lang/Thread;->sleep(J)V

    .line 193
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v15

    .line 194
    invoke-static/range {p0 .. p0}, Lcom/veil/rear/RearHelper;->displayExists(I)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "cast ended"

    invoke-static {v6, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 195
    :cond_3
    sub-long v17, v15, v7

    cmp-long v1, v17, v2

    if-gez v1, :cond_4

    goto :goto_1

    .line 196
    :cond_4
    invoke-static {}, Lcom/veil/rear/RearHelper;->lynkTask()[I

    move-result-object v1

    .line 197
    if-eqz v1, :cond_5

    aget v2, v1, v5

    if-ne v2, v0, :cond_5

    return-void

    .line 198
    :cond_5
    const/4 v2, 0x0

    if-nez v1, :cond_6

    move v3, v5

    goto :goto_2

    :cond_6
    move v3, v2

    .line 199
    :goto_2
    if-nez v3, :cond_7

    move-wide v11, v9

    goto :goto_3

    .line 200
    :cond_7
    cmp-long v19, v11, v9

    if-nez v19, :cond_8

    move-wide v11, v15

    .line 201
    :cond_8
    :goto_3
    if-nez v3, :cond_9

    const/16 v19, 0x2

    aget v1, v1, v19

    if-nez v1, :cond_9

    move v1, v5

    goto :goto_4

    :cond_9
    move v1, v2

    .line 202
    :goto_4
    if-nez v1, :cond_a

    move-wide v13, v9

    goto :goto_5

    .line 203
    :cond_a
    cmp-long v19, v13, v9

    if-nez v19, :cond_b

    move-wide v13, v15

    .line 204
    :cond_b
    :goto_5
    if-eqz v3, :cond_c

    sub-long v19, v15, v11

    const-wide/16 v21, 0x1f4

    cmp-long v19, v19, v21

    if-gtz v19, :cond_d

    :cond_c
    if-eqz v1, :cond_10

    sub-long/2addr v15, v13

    const-wide/16 v19, 0x258

    cmp-long v1, v15, v19

    if-lez v1, :cond_10

    .line 205
    :cond_d
    if-eqz v3, :cond_e

    const-string v1, "closed"

    goto :goto_6

    :cond_e
    const-string v1, "left"

    :goto_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " on the main screen: back to the cast"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    if-nez v3, :cond_f

    invoke-static {v4, v2}, Lcom/veil/rear/RearHelper;->removeTasks(Ljava/lang/String;I)V

    .line 207
    :cond_f
    const-wide/16 v5, 0x9c4

    invoke-static {v4, v5, v6}, Lcom/veil/rear/RearHelper;->waitDead(Ljava/lang/String;J)V

    .line 208
    move/from16 v1, p1

    :try_start_0
    invoke-static {v0, v2, v1}, Lcom/veil/rear/RearHelper;->launchVehicle(IZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    .line 209
    :goto_7
    return-void

    .line 204
    :cond_10
    move/from16 v1, p1

    const-wide/16 v2, 0x9c4

    .line 211
    goto/16 :goto_1
.end method

.method private static lynkTask()[I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 111
    sget-object v0, Lcom/veil/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    sget-object v1, Lcom/veil/rear/RearHelper;->atm:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 112
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 113
    const-string v3, "topActivity"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ComponentName;

    .line 114
    if-eqz v3, :cond_0

    const-string v4, "com.lynkco.customer"

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "userId"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    sget v4, Lcom/veil/rear/RearHelper;->user:I

    if-eq v3, v4, :cond_1

    goto :goto_0

    .line 115
    :cond_1
    const-string v0, "taskId"

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    const-string v3, "displayId"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    const-string v4, "visible"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v1

    filled-new-array {v0, v3, v1}, [I

    move-result-object v0

    return-object v0

    .line 117
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 5
    move-object/from16 v0, p0

    array-length v1, v0

    const/4 v2, 0x5

    const/4 v3, 0x1

    if-le v1, v3, :cond_0

    array-length v1, v0

    sub-int/2addr v1, v3

    aget-object v1, v0, v1

    const-string v4, "user="

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 6
    array-length v1, v0

    sub-int/2addr v1, v3

    aget-object v1, v0, v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/veil/rear/RearHelper;->user:I

    .line 7
    array-length v1, v0

    sub-int/2addr v1, v3

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 9
    :cond_0
    const-string v1, "debug-screen"

    const/4 v4, 0x0

    aget-object v5, v0, v4

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v5, 0x2

    if-eqz v1, :cond_1

    .line 10
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget-object v2, v0, v3

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aget-object v0, v0, v5

    invoke-static {v2, v0}, Lcom/veil/rear/DebugSnapshot;->screen(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OK:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 11
    invoke-static {v4}, Ljava/lang/System;->exit(I)V

    .line 12
    return-void

    .line 14
    :cond_1
    const-string v1, "overlay"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 15
    new-instance v1, Ljava/lang/ProcessBuilder;

    aget-object v6, v0, v3

    const-string v7, "SYSTEM_ALERT_WINDOW"

    const-string v8, "allow"

    const-string v9, "appops"

    const-string v10, "set"

    filled-new-array {v9, v10, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->inheritIO()Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 16
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I

    move-result v1

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 18
    :cond_2
    const-string v1, "debug-tree"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v6, "debug-capture"

    if-nez v1, :cond_1f

    aget-object v1, v0, v4

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_a

    .line 24
    :cond_3
    const-string v1, "guard"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-string v1, "front"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto/16 :goto_9

    .line 28
    :cond_4
    const-string v1, "codes"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v6, 0x3

    const/4 v7, 0x0

    if-eqz v1, :cond_6

    .line 29
    const-string v0, "android.hardware.display.IDisplayManager$Stub"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OK:codes"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31
    const-string v2, "setVirtualDisplaySurface"

    const-string v5, "releaseVirtualDisplay"

    const-string v8, "createVirtualDisplay"

    filled-new-array {v8, v2, v5}, [Ljava/lang/String;

    move-result-object v2

    :goto_0
    if-ge v4, v6, :cond_5

    aget-object v5, v2, v4

    .line 32
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "TRANSACTION_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 33
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 34
    const/16 v8, 0x3a

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v5, v7}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 31
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 36
    :cond_5
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 37
    return-void

    .line 39
    :cond_6
    const-string v1, "carpage"

    aget-object v8, v0, v4

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 40
    aget-object v1, v0, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aget-object v0, v0, v5

    invoke-static {v1, v0}, Lcom/veil/rear/UiDump;->carPage(ILjava/lang/String;)V

    .line 41
    return-void

    .line 43
    :cond_7
    const-string v1, "prompt"

    aget-object v8, v0, v4

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 45
    const-string v1, "fill"

    aget-object v8, v0, v6

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 46
    if-eqz v1, :cond_8

    new-instance v8, Ljava/io/BufferedReader;

    new-instance v9, Ljava/io/InputStreamReader;

    sget-object v10, Ljava/lang/System;->in:Ljava/io/InputStream;

    invoke-direct {v9, v10}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v8, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v8}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_8
    move-object v8, v7

    :goto_1
    sput-object v8, Lcom/veil/rear/UiDump;->code:Ljava/lang/String;

    .line 47
    aget-object v8, v0, v3

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    aget-object v10, v0, v5

    if-nez v1, :cond_a

    const-string v1, "press"

    aget-object v5, v0, v6

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_2

    :cond_9
    move v11, v4

    goto :goto_3

    :cond_a
    :goto_2
    move v11, v3

    :goto_3
    const/4 v1, 0x4

    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    .line 48
    array-length v1, v0

    const/4 v3, 0x6

    if-le v1, v3, :cond_b

    aget-object v7, v0, v2

    :cond_b
    move-object v14, v7

    array-length v1, v0

    if-le v1, v3, :cond_c

    aget-object v1, v0, v3

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    goto :goto_4

    :cond_c
    const/4 v1, 0x0

    :goto_4
    move v15, v1

    array-length v1, v0

    const/4 v2, 0x7

    if-le v1, v2, :cond_d

    aget-object v0, v0, v2

    goto :goto_5

    :cond_d
    const-string v0, ""

    :goto_5
    move-object/from16 v16, v0

    .line 47
    invoke-static/range {v9 .. v16}, Lcom/veil/rear/UiDump;->prompts(ILjava/lang/String;ZJLjava/lang/String;FLjava/lang/String;)V

    .line 49
    return-void

    .line 51
    :cond_e
    const-string v1, "ui"

    aget-object v2, v0, v4

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 52
    aget-object v1, v0, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    array-length v2, v0

    if-le v2, v5, :cond_f

    aget-object v7, v0, v5

    :cond_f
    invoke-static {v1, v7}, Lcom/veil/rear/UiDump;->run(ILjava/lang/String;)V

    .line 53
    invoke-static {v4}, Ljava/lang/System;->exit(I)V

    .line 55
    :cond_10
    const-string v1, "lend"

    aget-object v2, v0, v4

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "hide"

    if-eqz v1, :cond_12

    .line 56
    aget-object v1, v0, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    array-length v6, v0

    if-le v6, v5, :cond_11

    aget-object v0, v0, v5

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_6

    :cond_11
    move v3, v4

    :goto_6
    invoke-static {v1, v3}, Lcom/veil/rear/RearHelper;->lend(IZ)V

    .line 57
    return-void

    .line 59
    :cond_12
    const-string v1, "fresh"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 60
    aget-object v0, v0, v3

    invoke-static {v0}, Lcom/veil/rear/RearHelper;->fresh(Ljava/lang/String;)V

    .line 61
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "OK:fresh"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 62
    return-void

    .line 64
    :cond_13
    const-string v1, "keep"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 65
    aget-object v1, v0, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aget-object v0, v0, v5

    invoke-static {v1, v0}, Lcom/veil/rear/RearHelper;->keep(ILjava/lang/String;)V

    .line 66
    return-void

    .line 68
    :cond_14
    const-string v1, "record"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-static {v0}, Lcom/veil/rear/RearRecorder;->main([Ljava/lang/String;)V

    return-void

    .line 69
    :cond_15
    const-string v1, "frozen"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-static {v0}, Lcom/veil/rear/FrozenWatch;->print([Ljava/lang/String;)V

    return-void

    .line 70
    :cond_16
    const-string v1, "sleep"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/veil/rear/VeilGuard;->sleep(I)Z

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "asleep "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    .line 71
    :cond_17
    const-string v1, "quiet"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    aget-object v0, v0, v3

    invoke-static {v0}, Lcom/veil/rear/RearHelper;->quiet(Ljava/lang/String;)V

    return-void

    .line 72
    :cond_18
    const-string v1, "thaw"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    aget-object v1, v0, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aget-object v0, v0, v5

    invoke-static {v1, v0}, Lcom/veil/rear/FrozenWatch;->thaw(ILjava/lang/String;)V

    return-void

    .line 73
    :cond_19
    const-string v1, "touch"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 74
    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/veil/rear/RearHelper;->streamTouch(I)V

    .line 75
    return-void

    .line 77
    :cond_1a
    const-string v1, "vehicle"

    aget-object v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v6, "restore"

    if-nez v1, :cond_1c

    aget-object v1, v0, v4

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_7

    .line 81
    :cond_1b
    new-instance v1, Ljava/lang/ProcessBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->inheritIO()Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    move-result v0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 83
    return-void

    .line 78
    :cond_1c
    :goto_7
    aget-object v1, v0, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aget-object v7, v0, v4

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    array-length v7, v0

    if-le v7, v5, :cond_1d

    aget-object v0, v0, v5

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_8

    :cond_1d
    move v3, v4

    :goto_8
    invoke-static {v1, v6, v3}, Lcom/veil/rear/RearHelper;->launchVehicle(IZZ)V

    .line 79
    return-void

    .line 25
    :cond_1e
    :goto_9
    invoke-static {v0}, Lcom/veil/rear/VeilGuard;->main([Ljava/lang/String;)V

    .line 26
    return-void

    .line 19
    :cond_1f
    :goto_a
    aget-object v1, v0, v4

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    sput-boolean v1, Lcom/veil/rear/UiDump;->debugImage:Z

    .line 20
    sput-boolean v3, Lcom/veil/rear/UiDump;->debugOnly:Z

    .line 21
    aget-object v1, v0, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aget-object v0, v0, v5

    invoke-static {v1, v0}, Lcom/veil/rear/UiDump;->run(ILjava/lang/String;)V

    .line 22
    return-void
.end method

.method private static openOnMain()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 166
    new-instance v0, Ljava/lang/ProcessBuilder;

    const-string v8, "-n"

    const-string v9, "com.lynkco.customer/com.geely.lynkco.main.activity.LynkCoEntranceActivity"

    const-string v1, "am"

    const-string v2, "start"

    const-string v3, "-W"

    const-string v4, "--user"

    const-string v5, "0"

    const-string v6, "--display"

    const-string v7, "0"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 167
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 168
    return-void
.end method

.method private static quiet(Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 395
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "notification"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 396
    const-string v1, "android.app.INotificationManager$Stub"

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

    .line 397
    const-string v1, "android.app.INotificationManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 399
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "com.android.server.wm.AlertWindowNotification - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 400
    new-instance v2, Landroid/app/NotificationChannel;

    const-string v3, "Veil \u663e\u793a\u5728\u5176\u4ed6\u5e94\u7528\u4e0a\u5c42"

    const/4 v4, 0x0

    invoke-direct {v2, p0, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 401
    const-class p0, Landroid/app/NotificationChannel;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "lockFields"

    invoke-virtual {p0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 403
    :try_start_0
    const-string p0, "updateNotificationChannelForPackage"

    const-class v3, Ljava/lang/String;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v5, Landroid/app/NotificationChannel;

    filled-new-array {v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, p0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const-string v1, "android"

    .line 404
    const/16 v3, 0x3e8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v3, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 405
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "quiet"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 406
    goto :goto_0

    :catch_0
    move-exception p0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "not quiet: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 407
    :goto_0
    return-void
.end method

.method private static removeTasks(Ljava/lang/String;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    const-string v0, "android.app.IActivityTaskManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "removeTask"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 129
    sget-object v1, Lcom/veil/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    sget-object v2, Lcom/veil/rear/RearHelper;->atm:Ljava/lang/Object;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 130
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    .line 131
    const-string v4, "topActivity"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/ComponentName;

    .line 132
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "userId"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    sget v5, Lcom/veil/rear/RearHelper;->user:I

    if-ne v4, v5, :cond_0

    const-string v4, "displayId"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    if-ne v4, p1, :cond_0

    .line 133
    sget-object v4, Lcom/veil/rear/RearHelper;->atm:Ljava/lang/Object;

    const-string v5, "taskId"

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    :cond_0
    goto :goto_0

    .line 135
    :cond_1
    return-void
.end method

.method private static streamTouch(I)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 280
    const/4 v0, 0x1

    move/from16 v1, p0

    if-le v1, v0, :cond_5

    .line 281
    const-string v2, "android.hardware.input.InputManagerGlobal"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 282
    const-string v3, "getInstance"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v5, 0x0

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 283
    const-class v5, Landroid/view/InputEvent;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    const-string v6, "injectInputEvent"

    invoke-virtual {v2, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 284
    const-class v5, Landroid/view/InputEvent;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    const-string v7, "setDisplayId"

    invoke-virtual {v5, v7, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 285
    new-instance v6, Ljava/io/DataInputStream;

    sget-object v7, Ljava/lang/System;->in:Ljava/io/InputStream;

    invoke-direct {v6, v7}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 286
    nop

    .line 287
    const-wide/16 v7, 0x0

    move v9, v4

    .line 289
    :goto_0
    invoke-virtual {v6}, Ljava/io/DataInputStream;->read()I

    move-result v15

    .line 290
    if-gez v15, :cond_0

    return-void

    .line 291
    :cond_0
    invoke-virtual {v6}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v18

    .line 292
    invoke-virtual {v6}, Ljava/io/DataInputStream;->readFloat()F

    move-result v16

    .line 293
    invoke-virtual {v6}, Ljava/io/DataInputStream;->readFloat()F

    move-result v17

    .line 294
    if-nez v15, :cond_1

    move v9, v4

    move-wide/from16 v7, v18

    .line 295
    :cond_1
    const/16 v20, 0x0

    move-wide v10, v7

    move-wide/from16 v12, v18

    move v14, v15

    move v0, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v20

    invoke-static/range {v10 .. v17}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v10

    .line 296
    const/16 v11, 0x1002

    invoke-virtual {v10, v11}, Landroid/view/MotionEvent;->setSource(I)V

    .line 297
    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v10, v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v2, v3, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    .line 299
    invoke-virtual {v10}, Landroid/view/MotionEvent;->recycle()V

    .line 300
    const/4 v10, 0x2

    if-ne v0, v10, :cond_2

    add-int/lit8 v9, v9, 0x1

    .line 301
    :cond_2
    if-ne v0, v10, :cond_3

    const/4 v10, 0x1

    if-ne v9, v10, :cond_4

    goto :goto_1

    :cond_3
    const/4 v10, 0x1

    :goto_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    sub-long v12, v12, v18

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "action="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v14, " sent="

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " moves="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " delay="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v11, "LynkTouch"

    invoke-static {v11, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    :cond_4
    move v0, v10

    goto/16 :goto_0

    .line 280
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static waitDead(Ljava/lang/String;J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 139
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 140
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    cmp-long p1, p1, v0

    if-gez p1, :cond_1

    .line 141
    new-instance p1, Ljava/lang/ProcessBuilder;

    const-string p2, "-o"

    const-string v2, "USER,NAME"

    const-string v3, "ps"

    const-string v4, "-A"

    filled-new-array {v3, v4, p2, v2}, [Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 142
    new-instance p2, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/InputStream;->readAllBytes()[B

    move-result-object v2

    invoke-direct {p2, v2}, Ljava/lang/String;-><init>([B)V

    .line 143
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    .line 144
    sget p1, Lcom/veil/rear/RearHelper;->user:I

    invoke-static {p0}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "(?m)^u"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "_\\S+\\s+"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\\s*$"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 145
    :cond_0
    const-wide/16 p1, 0x3c

    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V

    .line 146
    goto :goto_0

    .line 147
    :cond_1
    return-void
.end method
