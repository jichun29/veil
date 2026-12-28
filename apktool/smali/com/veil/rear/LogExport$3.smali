.class Lcom/veil/rear/LogExport$3;
.super Ljava/lang/Object;
.source "LogExport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/LogExport;->startExport(Lcom/veil/rear/Panel;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:Lcom/veil/rear/Panel;

.field final synthetic val$progress:Landroid/app/Dialog;

.field final synthetic val$shareFile:Z


# direct methods
.method constructor <init>(Lcom/veil/rear/Panel;ZLandroid/app/Dialog;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lcom/veil/rear/LogExport$3;->val$p:Lcom/veil/rear/Panel;

    iput-boolean p2, p0, Lcom/veil/rear/LogExport$3;->val$shareFile:Z

    iput-object p3, p0, Lcom/veil/rear/LogExport$3;->val$progress:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 80
    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/LogExport$3;->val$p:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/LogExport;->-$$Nest$smbuildReport(Lcom/veil/rear/Panel;)Ljava/lang/String;

    move-result-object v0

    .line 81
    iget-boolean v1, p0, Lcom/veil/rear/LogExport$3;->val$shareFile:Z

    if-nez v1, :cond_17

    .line 82
    invoke-static {}, Lcom/veil/rear/LogExport;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/veil/rear/LogExport$3$1;

    invoke-direct {v2, p0, v0}, Lcom/veil/rear/LogExport$3$1;-><init>(Lcom/veil/rear/LogExport$3;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 90
    return-void

    .line 92
    :cond_17
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyyMMdd-HHmmss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 93
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "veil-log-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".txt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 94
    iget-object v2, p0, Lcom/veil/rear/LogExport$3;->val$p:Lcom/veil/rear/Panel;

    invoke-static {v2}, Lcom/veil/rear/VeilLogProvider;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 95
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_51

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 96
    :cond_51
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 97
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 98
    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 99
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 101
    invoke-static {}, Lcom/veil/rear/LogExport;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/veil/rear/LogExport$3$2;

    invoke-direct {v1, p0, v3}, Lcom/veil/rear/LogExport$3$2;-><init>(Lcom/veil/rear/LogExport$3;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_73} :catch_74

    .line 116
    goto :goto_81

    .line 108
    :catch_74
    move-exception v0

    .line 109
    invoke-static {}, Lcom/veil/rear/LogExport;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/veil/rear/LogExport$3$3;

    invoke-direct {v2, p0, v0}, Lcom/veil/rear/LogExport$3$3;-><init>(Lcom/veil/rear/LogExport$3;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 117
    :goto_81
    return-void
.end method
