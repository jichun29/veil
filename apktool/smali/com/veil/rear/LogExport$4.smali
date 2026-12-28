.class Lcom/veil/rear/LogExport$4;
.super Ljava/lang/Object;
.source "LogExport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/LogExport;->readLogcat()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$buf:Ljava/util/concurrent/atomic/AtomicReference;

.field final synthetic val$procRef:[Ljava/lang/Process;


# direct methods
.method constructor <init>([Ljava/lang/Process;Ljava/util/concurrent/atomic/AtomicReference;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 182
    iput-object p1, p0, Lcom/veil/rear/LogExport$4;->val$procRef:[Ljava/lang/Process;

    iput-object p2, p0, Lcom/veil/rear/LogExport$4;->val$buf:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 185
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const-string v1, "logcat"

    const-string v2, "-d"

    const-string v3, "-v"

    const-string v4, "threadtime"

    const-string v5, "-t"

    const-string v6, "1500"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 186
    iget-object v1, p0, Lcom/veil/rear/LogExport$4;->val$procRef:[Ljava/lang/Process;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    .line 187
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 188
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 189
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 191
    :cond_2a
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3d

    .line 192
    invoke-virtual {v1, v4, v2, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 193
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    const v6, 0xdbba0

    if-le v5, v6, :cond_2a

    .line 195
    :cond_3d
    iget-object v2, p0, Lcom/veil/rear/LogExport$4;->val$buf:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_46} :catch_50

    .line 196
    :try_start_46
    invoke-virtual {v0}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_4d} :catch_4e

    goto :goto_51

    :catch_4e
    move-exception v0

    goto :goto_51

    .line 197
    :catch_50
    move-exception v0

    :goto_51
    nop

    .line 198
    return-void
.end method
