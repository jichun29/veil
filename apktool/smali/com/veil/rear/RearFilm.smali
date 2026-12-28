.class final Lcom/veil/rear/RearFilm;
.super Ljava/lang/Object;
.source "RearFilm.java"


# static fields
.field static final FILMING:I = 0x2

.field static final IDLE:I = 0x0

.field private static final MAIN:Landroid/os/Handler;

.field static final PREPARING:I = 0x1

.field static final SAVING:I = 0x3

.field private static asked:Z

.field private static framed:Z

.field private static input:Ljava/io/OutputStream;

.field static listener:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static volatile none:Ljava/lang/String;

.field private static since:J

.field private static state:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 26
    const-string v0, ""

    sput-object v0, Lcom/veil/rear/RearFilm;->none:Ljava/lang/String;

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/veil/rear/RearFilm;->MAIN:Landroid/os/Handler;

    .line 29
    const/4 v0, 0x0

    sput v0, Lcom/veil/rear/RearFilm;->state:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static keep(Landroid/content/Context;Ljava/io/File;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 114
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyyMMdd_HHmmss"

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Veil_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".mp4"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "_display_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    const-string v1, "mime_type"

    const-string v2, "video/mp4"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    const-string v1, "relative_path"

    const-string v2, "Movies/Veil"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_pending"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 118
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "external_primary"

    invoke-static {v3}, Landroid/provider/MediaStore$Video$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v1, v3, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    .line 119
    const-string v3, "\u76f8\u518c\u6ca1\u6709\u54cd\u5e94"

    if-eqz v1, :cond_4

    .line 121
    const/4 v4, 0x0

    :try_start_0
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 122
    if-eqz p1, :cond_2

    .line 123
    const/high16 v3, 0x10000

    :try_start_2
    new-array v3, v3, [B

    .line 124
    :goto_0
    invoke-virtual {v5, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, 0x0

    if-lez v6, :cond_0

    invoke-virtual {p1, v3, v7, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 125
    :cond_0
    if-eqz p1, :cond_1

    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_1
    :try_start_4
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 126
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 127
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 128
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v1, v0, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 132
    nop

    .line 133
    return-void

    .line 121
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 122
    :cond_2
    :try_start_5
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 121
    :goto_1
    if-eqz p1, :cond_3

    :try_start_6
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_7
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_8
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :try_start_9
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_0

    .line 129
    :catch_0
    move-exception p1

    .line 130
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, v1, v4, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 131
    throw p1

    .line 119
    :cond_4
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$start$0(Landroid/content/Context;IZ)V
    .locals 0

    .line 56
    invoke-static {p0, p1, p2}, Lcom/veil/rear/RearFilm;->run(Landroid/content/Context;IZ)V

    return-void
.end method

.method static synthetic lambda$stop$1(Ljava/io/OutputStream;)V
    .locals 0

    .line 65
    :try_start_0
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    return-void
.end method

.method static synthetic lambda$to$2(ILjava/lang/String;)V
    .locals 2

    .line 71
    sput p0, Lcom/veil/rear/RearFilm;->state:I

    .line 72
    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/veil/rear/RearFilm;->since:J

    .line 73
    :cond_0
    sget-object p0, Lcom/veil/rear/RearFilm;->listener:Ljava/util/function/Consumer;

    if-eqz p0, :cond_1

    sget-object p0, Lcom/veil/rear/RearFilm;->listener:Ljava/util/function/Consumer;

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 74
    :cond_1
    return-void
.end method

.method static prepared(Landroid/content/Context;)Z
    .locals 1

    .line 41
    invoke-static {p0}, Lcom/veil/rear/ShellFrame;->style(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/veil/rear/RearFilm;->prepared(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static prepared(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 43
    const-string v0, "film"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 44
    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p0

    .line 45
    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/veil/rear/Panel;->sizeOf(Landroid/view/Display;)Landroid/graphics/Point;

    move-result-object p0

    invoke-static {v0, p0, p1}, Lcom/veil/rear/ShellFrame;->file(Ljava/io/File;Landroid/graphics/Point;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static run(Landroid/content/Context;IZ)V
    .locals 12

    .line 78
    const-string v0, "\u5f55\u5236\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    const-string v1, "VeilFilm"

    const-string v2, "film"

    .line 79
    nop

    .line 81
    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {p0, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 82
    if-eqz v5, :cond_e

    .line 83
    const-string v6, "record"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    if-eqz p2, :cond_0

    const-string v7, "prepare"

    goto :goto_0

    :cond_0
    move-object v7, v2

    :goto_0
    invoke-static {p0}, Lcom/veil/rear/ShellFrame;->style(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v6, p1, v5, v7, v8}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/veil/rear/Shizuku;->spawn(Landroid/content/Context;[Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 84
    nop

    .line 85
    :try_start_1
    new-instance v5, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    invoke-interface {p1}, Lmoe/shizuku/server/IRemoteProcess;->getOutputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    sput-object v5, Lcom/veil/rear/RearFilm;->input:Ljava/io/OutputStream;

    .line 86
    sget-boolean v5, Lcom/veil/rear/RearFilm;->asked:Z

    if-eqz v5, :cond_1

    if-nez p2, :cond_1

    sget-object v5, Lcom/veil/rear/RearFilm;->input:Ljava/io/OutputStream;

    sput-object v4, Lcom/veil/rear/RearFilm;->input:Ljava/io/OutputStream;

    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    .line 87
    :cond_1
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    new-instance v7, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-interface {p1}, Lmoe/shizuku/server/IRemoteProcess;->getInputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    invoke-direct {v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    move v7, v3

    move-object v6, v4

    move-object v8, v6

    .line 88
    :cond_2
    :goto_1
    :try_start_2
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    if-eqz v9, :cond_6

    .line 89
    invoke-static {v1, v9}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    const-string v11, "OK:prepared"

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    move v7, v10

    goto :goto_1

    .line 91
    :cond_3
    const-string v10, "OK:recording"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_4

    const-string v10, "framed"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    sput-boolean v9, Lcom/veil/rear/RearFilm;->framed:Z

    sget-boolean v9, Lcom/veil/rear/RearFilm;->asked:Z

    if-nez v9, :cond_2

    const/4 v9, 0x2

    invoke-static {v9, v4}, Lcom/veil/rear/RearFilm;->to(ILjava/lang/String;)V

    goto :goto_1

    .line 92
    :cond_4
    const-string v10, "DONE:"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    const/4 v11, 0x5

    if-eqz v10, :cond_5

    invoke-virtual {v9, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    .line 93
    :cond_5
    const-string v10, "FAIL:"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-virtual {v9, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    goto :goto_1

    .line 95
    :cond_6
    :try_start_3
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    .line 96
    if-eqz p2, :cond_a

    if-eqz v7, :cond_7

    const-string p0, ""

    goto :goto_2

    :cond_7
    invoke-static {p0}, Lcom/veil/rear/ShellFrame;->style(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    :goto_2
    sput-object p0, Lcom/veil/rear/RearFilm;->none:Ljava/lang/String;

    if-eqz v7, :cond_8

    const-string p0, "\u51c6\u5907\u597d\u4e86\uff0c\u53ef\u4ee5\u5f00\u59cb\u5f55\u5236"

    goto :goto_3

    :cond_8
    const-string p0, "\u6ca1\u53d6\u5230\u624b\u673a\u5916\u58f3\uff0c\u53ef\u4ee5\u76f4\u63a5\u5f55\u4e0d\u5e26\u58f3\u7684"

    :goto_3
    invoke-static {v3, p0}, Lcom/veil/rear/RearFilm;->to(ILjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 107
    sput-object v4, Lcom/veil/rear/RearFilm;->input:Ljava/io/OutputStream;

    .line 108
    if-eqz p1, :cond_9

    :try_start_4
    invoke-interface {p1}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p0

    .line 96
    :cond_9
    :goto_4
    return-void

    .line 97
    :cond_a
    if-nez v6, :cond_c

    :try_start_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "no film: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3, v0}, Lcom/veil/rear/RearFilm;->to(ILjava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 107
    sput-object v4, Lcom/veil/rear/RearFilm;->input:Ljava/io/OutputStream;

    .line 108
    if-eqz p1, :cond_b

    :try_start_6
    invoke-interface {p1}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p0

    .line 97
    :cond_b
    :goto_5
    return-void

    .line 98
    :cond_c
    const/4 p2, 0x3

    :try_start_7
    invoke-static {p2, v4}, Lcom/veil/rear/RearFilm;->to(ILjava/lang/String;)V

    .line 99
    new-instance p2, Ljava/io/File;

    const/16 v5, 0x3a

    invoke-virtual {v6, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    add-int/2addr v5, v10

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 100
    invoke-static {p0, p2}, Lcom/veil/rear/RearFilm;->keep(Landroid/content/Context;Ljava/io/File;)V

    .line 101
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 102
    sget-boolean p0, Lcom/veil/rear/RearFilm;->framed:Z

    if-eqz p0, :cond_d

    const-string p0, "\u5df2\u4fdd\u5b58\u5230\u76f8\u518c"

    goto :goto_6

    :cond_d
    const-string p0, "\u5df2\u4fdd\u5b58\u5230\u76f8\u518c\uff08\u4e0d\u5e26\u624b\u673a\u5916\u58f3\uff09"

    :goto_6
    invoke-static {v3, p0}, Lcom/veil/rear/RearFilm;->to(ILjava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 107
    sput-object v4, Lcom/veil/rear/RearFilm;->input:Ljava/io/OutputStream;

    .line 108
    if-eqz p1, :cond_f

    :try_start_8
    invoke-interface {p1}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_9

    :catchall_2
    move-exception p0

    goto :goto_9

    .line 87
    :catchall_3
    move-exception p0

    :try_start_9
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception p2

    :try_start_a
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 103
    :catchall_5
    move-exception p0

    goto :goto_8

    .line 82
    :cond_e
    :try_start_b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u5b58\u50a8\u4e0d\u53ef\u7528"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 103
    :catchall_6
    move-exception p0

    move-object p1, v4

    .line 104
    :goto_8
    :try_start_c
    invoke-static {v1, v2, p0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 105
    invoke-static {v3, v0}, Lcom/veil/rear/RearFilm;->to(ILjava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    .line 107
    sput-object v4, Lcom/veil/rear/RearFilm;->input:Ljava/io/OutputStream;

    .line 108
    if-eqz p1, :cond_f

    :try_start_d
    invoke-interface {p1}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 110
    :cond_f
    :goto_9
    return-void

    .line 107
    :catchall_7
    move-exception p0

    sput-object v4, Lcom/veil/rear/RearFilm;->input:Ljava/io/OutputStream;

    .line 108
    if-eqz p1, :cond_10

    :try_start_e
    invoke-interface {p1}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    goto :goto_a

    :catchall_8
    move-exception p1

    .line 109
    :cond_10
    :goto_a
    throw p0
.end method

.method static seconds()I
    .locals 4

    .line 38
    sget v0, Lcom/veil/rear/RearFilm;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/veil/rear/RearFilm;->since:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static start(Landroid/content/Context;IZ)V
    .locals 3

    .line 50
    sget v0, Lcom/veil/rear/RearFilm;->state:I

    if-eqz v0, :cond_0

    return-void

    .line 51
    :cond_0
    const/4 v0, 0x1

    if-eqz p2, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    :goto_0
    sput v1, Lcom/veil/rear/RearFilm;->state:I

    .line 52
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sput-wide v1, Lcom/veil/rear/RearFilm;->since:J

    .line 53
    const/4 v1, 0x0

    sput-boolean v1, Lcom/veil/rear/RearFilm;->asked:Z

    .line 54
    sget-object v1, Lcom/veil/rear/RearFilm;->listener:Ljava/util/function/Consumer;

    if-eqz v1, :cond_2

    sget-object v1, Lcom/veil/rear/RearFilm;->listener:Ljava/util/function/Consumer;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 55
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 56
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, p2}, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;IZ)V

    const-string p0, "rear-film"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 57
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 58
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 59
    return-void
.end method

.method static state()I
    .locals 1

    .line 37
    sget v0, Lcom/veil/rear/RearFilm;->state:I

    return v0
.end method

.method static stop()V
    .locals 4

    .line 61
    sget v0, Lcom/veil/rear/RearFilm;->state:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    return-void

    .line 62
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/veil/rear/RearFilm;->asked:Z

    .line 63
    sget-object v0, Lcom/veil/rear/RearFilm;->input:Ljava/io/OutputStream;

    .line 64
    const/4 v1, 0x0

    sput-object v1, Lcom/veil/rear/RearFilm;->input:Ljava/io/OutputStream;

    .line 65
    if-eqz v0, :cond_1

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0}, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda2;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 66
    :cond_1
    const/4 v0, 0x3

    invoke-static {v0, v1}, Lcom/veil/rear/RearFilm;->to(ILjava/lang/String;)V

    .line 67
    return-void
.end method

.method private static to(ILjava/lang/String;)V
    .locals 2

    .line 70
    sget-object v0, Lcom/veil/rear/RearFilm;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda1;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 75
    return-void
.end method
