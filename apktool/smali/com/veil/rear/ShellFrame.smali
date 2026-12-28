.class final Lcom/veil/rear/ShellFrame;
.super Ljava/lang/Object;
.source "ShellFrame.java"


# static fields
.field private static final FINGERS:Ljava/lang/String; = "backscreen_three_gesture_down"

.field private static final FOLDERS:[Ljava/lang/String;

.field private static final LAYER:I = 0x7fffff40

.field private static final PANEL:Ljava/lang/String; = "Veil rear touch"

.field private static final PORT:Ljava/lang/String; = "veil-rear"

.field private static final WITH:Ljava/lang/String; = "backscreen_shell_style_switch"


# instance fields
.field final picture:Landroid/graphics/Bitmap;

.field final screen:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 30
    const-string v0, "/sdcard/DCIM/Screenshots"

    const-string v1, "/sdcard/Pictures/Screenshots"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/ShellFrame;->FOLDERS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/ShellFrame;->picture:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/veil/rear/ShellFrame;->screen:Landroid/graphics/Rect;

    return-void
.end method

.method private static colour(Landroid/view/SurfaceControl;F)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 165
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 166
    :try_start_0
    const-class v1, Landroid/view/SurfaceControl$Transaction;

    const-string v2, "setColor"

    const-class v3, Landroid/view/SurfaceControl;

    const-class v4, [F

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput p1, v2, v3

    const/4 v3, 0x1

    aput p1, v2, v3

    const/4 v4, 0x2

    aput p1, v2, v4

    filled-new-array {p0, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    invoke-virtual {v0, p0, v3}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->close()V

    .line 169
    return-void

    .line 165
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method static file(Ljava/io/File;Landroid/graphics/Point;Ljava/lang/String;)Ljava/io/File;
    .locals 4

    .line 42
    new-instance v0, Ljava/io/File;

    iget v1, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "shell-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "-"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "x"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".png"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static kept(Landroid/content/Context;ILjava/io/File;Ljava/lang/String;)Lcom/veil/rear/ShellFrame;
    .locals 1

    .line 44
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/Panel;->sizeOf(Landroid/view/Display;)Landroid/graphics/Point;

    move-result-object p0

    invoke-static {p2, p0, p3}, Lcom/veil/rear/ShellFrame;->file(Ljava/io/File;Landroid/graphics/Point;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/ShellFrame;->read(Ljava/io/File;)Lcom/veil/rear/ShellFrame;

    move-result-object p0

    return-object p0
.end method

.method static make(Landroid/content/Context;ILjava/io/File;Ljava/lang/String;)Lcom/veil/rear/ShellFrame;
    .locals 5

    .line 50
    const/4 v0, 0x0

    :try_start_0
    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v1, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v1

    invoke-static {v1}, Lcom/veil/rear/Panel;->sizeOf(Landroid/view/Display;)Landroid/graphics/Point;

    move-result-object v1

    .line 51
    nop

    .line 53
    const/4 v2, 0x0

    move-object v3, v0

    :goto_0
    const/4 v4, 0x2

    if-ge v2, v4, :cond_1

    if-nez v3, :cond_1

    .line 54
    if-lez v2, :cond_0

    const-wide/16 v3, 0xfa0

    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    .line 55
    :cond_0
    invoke-static {p0, p1, v1}, Lcom/veil/rear/ShellFrame;->take(Landroid/content/Context;ILandroid/graphics/Point;)Lcom/veil/rear/ShellFrame;

    move-result-object v3

    .line 53
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 57
    :cond_1
    if-eqz v3, :cond_2

    invoke-static {p2, v1, p3}, Lcom/veil/rear/ShellFrame;->file(Ljava/io/File;Landroid/graphics/Point;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/veil/rear/ShellFrame;->write(Lcom/veil/rear/ShellFrame;Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    :cond_2
    return-object v3

    .line 59
    :catchall_0
    move-exception p0

    .line 60
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    :cond_3
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "LOG:no shell "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 61
    return-object v0
.end method

.method private static names()Ljava/util/Set;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 210
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 211
    sget-object v1, Lcom/veil/rear/ShellFrame;->FOLDERS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_0

    array-length v7, v6

    move v8, v3

    :goto_1
    if-ge v8, v7, :cond_0

    aget-object v9, v6, v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 212
    :cond_1
    return-object v0
.end method

.method private static panel(Landroid/graphics/Point;)Ljava/lang/String;
    .locals 10

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 174
    iget v1, p0, Landroid/graphics/Point;->x:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    filled-new-array {v3, v1}, [I

    move-result-object v4

    iget v1, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v2

    filled-new-array {v2, v1}, [I

    move-result-object v5

    const/16 v1, 0x2f

    const/16 v6, 0x9

    filled-new-array {v1, v6}, [I

    move-result-object v6

    iget v1, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v2

    const/16 v7, 0x35

    filled-new-array {v7, v1}, [I

    move-result-object v7

    iget p0, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr p0, v2

    const/16 v1, 0x36

    filled-new-array {v1, p0}, [I

    move-result-object v8

    const/16 p0, 0x39

    const v1, 0xffff

    filled-new-array {p0, v1}, [I

    move-result-object v9

    filled-new-array/range {v4 .. v9}, [[I

    move-result-object p0

    .line 175
    move v1, v3

    :goto_0
    const/4 v4, 0x6

    if-ge v1, v4, :cond_1

    aget-object v4, p0, v1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-nez v5, :cond_0

    const-string v5, ""

    goto :goto_1

    :cond_0
    const-string v5, ","

    :goto_1
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "{\"code\":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v6, v4, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 176
    const-string v6, ",\"info\":{\"value\":0,\"minimum\":0,\"maximum\":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v4, v4, v2

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",\"fuzz\":0,\"flat\":0,\"resolution\":0}}"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 177
    :cond_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"id\":1,\"command\":\"register\",\"name\":\"Veil rear touch\",\"vid\":4617,\"pid\":19544,\"bus\":\"usb\",\"port\":\"veil-rear\",\"configuration\":[{\"type\":100,\"data\":[1,3]},{\"type\":101,\"data\":[330]},{\"type\":103,\"data\":[0,1,47,53,54,57]},{\"type\":110,\"data\":[1]}],\"abs_info\":["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]}\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static panelReady(I)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 199
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1770

    add-long/2addr v0, v2

    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    const/4 v3, 0x0

    if-gez v2, :cond_3

    .line 200
    nop

    .line 201
    const-string v2, "dumpsys"

    const-string v4, "input"

    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/veil/rear/ShellFrame;->run([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v4, v2

    move v5, v3

    :goto_1
    if-ge v3, v4, :cond_2

    aget-object v6, v2, v3

    .line 202
    const-string v7, "  Device "

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    const-string v5, ": Veil rear touch"

    invoke-virtual {v6, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    goto :goto_2

    .line 203
    :cond_0
    if-eqz v5, :cond_1

    const-string v7, "Viewport"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "displayId="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 p0, 0x1

    return p0

    .line 201
    :cond_1
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 199
    :cond_2
    const-wide/16 v2, 0xc8

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    .line 206
    :cond_3
    return v3
.end method

.method private static pixels(Landroid/graphics/Bitmap;)[I
    .locals 9

    .line 135
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 136
    mul-int v0, v6, v7

    new-array v8, v0, [I

    .line 137
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v8

    move v3, v6

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 138
    return-object v8
.end method

.method private static place(Ljava/io/File;)Ljava/io/File;
    .locals 3

    .line 74
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const-string v1, ".png"

    const-string v2, ".txt"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static read(Ljava/io/File;)Lcom/veil/rear/ShellFrame;
    .locals 8

    .line 66
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 68
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-static {p0}, Lcom/veil/rear/ShellFrame;->place(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 69
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 70
    new-instance v2, Landroid/graphics/Rect;

    const/4 v3, 0x0

    aget-object v4, v0, v3

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    aget-object v5, v0, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x2

    aget-object v6, v0, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x3

    aget-object v0, v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {v2, v4, v5, v6, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 71
    if-eqz p0, :cond_2

    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-direct {v0, v3, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, v2}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/veil/rear/ShellFrame;

    invoke-direct {v0, p0, v2}, Lcom/veil/rear/ShellFrame;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    :cond_2
    :goto_0
    return-object v1

    .line 72
    :catch_0
    move-exception p0

    return-object v1
.end method

.method private static remove(Ljava/io/File;)V
    .locals 8

    .line 232
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/sdcard/"

    const-string v2, "/storage/emulated/0/"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 233
    const-string v1, "content"

    const-string v2, "delete"

    const-string v3, "--uri"

    const-string v4, "content://media/external/images/media"

    const-string v5, "--where"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "_data=\'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\'"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/ShellFrame;->run([Ljava/lang/String;)Ljava/lang/String;

    .line 234
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 235
    goto :goto_0

    :catch_0
    move-exception p0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LOG:left a screenshot "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 236
    :goto_0
    return-void
.end method

.method private static varargs run([Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 244
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-direct {v0, p0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 245
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 246
    const/16 v1, 0x4000

    new-array v1, v1, [B

    .line 247
    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    :goto_0
    :try_start_0
    invoke-virtual {v2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 248
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    .line 249
    const-string p0, "UTF-8"

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 247
    :catchall_0
    move-exception p0

    if-eqz v2, :cond_2

    :try_start_1
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p0
.end method

.method static service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 148
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "$Stub"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v0, Landroid/os/IBinder;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v2, "asInterface"

    invoke-virtual {p1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static set(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 240
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "global"

    const-string v2, "settings"

    if-nez v0, :cond_1

    const-string v0, "null"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 241
    :cond_0
    const-string v0, "put"

    filled-new-array {v2, v0, v1, p0, p1}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/ShellFrame;->run([Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    .line 240
    :cond_1
    :goto_0
    const-string p1, "delete"

    filled-new-array {v2, p1, v1, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/ShellFrame;->run([Ljava/lang/String;)Ljava/lang/String;

    .line 242
    :goto_1
    return-void
.end method

.method private static setting(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 238
    const-string v0, "get"

    const-string v1, "global"

    const-string v2, "settings"

    filled-new-array {v2, v0, v1, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/ShellFrame;->run([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static sheet(ILandroid/graphics/Point;)Landroid/view/SurfaceControl;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 153
    new-instance v0, Landroid/view/SurfaceControl$Builder;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Builder;-><init>()V

    const-string v1, "VeilRear sheet"

    invoke-virtual {v0, v1}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 154
    const-class v1, Landroid/view/SurfaceControl$Builder;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    const-string v4, "setColorLayer"

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    move-result-object v0

    .line 156
    const-string v1, "android.view.accessibility.IAccessibilityManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v5, Landroid/view/SurfaceControl;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    const-string v5, "attachAccessibilityOverlayToDisplay"

    invoke-virtual {v3, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 157
    const-string v4, "accessibility"

    invoke-static {v4, v1}, Lcom/veil/rear/ShellFrame;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v3, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    new-instance p0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {p0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 159
    :try_start_0
    const-class v1, Landroid/view/SurfaceControl$Transaction;

    const-string v3, "setCrop"

    const-class v4, Landroid/view/SurfaceControl;

    const-class v5, Landroid/graphics/Rect;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-instance v3, Landroid/graphics/Rect;

    iget v4, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-direct {v3, v2, v2, v4, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    const p1, 0x7fffff40

    invoke-virtual {p0, v0, p1}, Landroid/view/SurfaceControl$Transaction;->setLayer(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
    invoke-virtual {p0}, Landroid/view/SurfaceControl$Transaction;->close()V

    .line 162
    return-object v0

    .line 158
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {p0}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method

.method static style(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 38
    const-string v0, "0"

    const-string v1, "1"

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "backscreen_shell_style"

    invoke-static {p0, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    move-object v0, v1

    :cond_0
    return-object v0

    .line 39
    :catch_0
    move-exception p0

    return-object v0
.end method

.method private static swap([I)[I
    .locals 6

    .line 142
    array-length v0, p0

    new-array v1, v0, [I

    .line 143
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget v3, p0, v2

    const v4, -0xff0100

    and-int/2addr v4, v3

    shr-int/lit8 v5, v3, 0x10

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v4, v5

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v3, v4

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 144
    :cond_0
    return-object v1
.end method

.method private static swipe(Landroid/graphics/Point;)Ljava/lang/String;
    .locals 11

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 183
    iget v1, p0, Landroid/graphics/Point;->y:I

    div-int/lit8 v1, v1, 0x5

    .line 184
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x10

    if-gt v3, v4, :cond_6

    .line 185
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 186
    move v6, v2

    :goto_1
    const/4 v7, 0x3

    const/16 v8, 0x2c

    if-ge v6, v7, :cond_2

    .line 187
    const-string v7, "3,47,"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 188
    if-nez v3, :cond_0

    const-string v7, "3,57,"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v9, v6, 0x64

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ",3,53,"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v9, p0, Landroid/graphics/Point;->x:I

    mul-int/lit8 v10, v6, 0xd

    add-int/lit8 v10, v10, 0x25

    mul-int/2addr v9, v10

    div-int/lit8 v9, v9, 0x64

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 189
    :cond_0
    if-ne v3, v4, :cond_1

    const-string v7, "3,57,-1,"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_1
    const-string v7, "3,54,"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    mul-int/lit8 v9, v3, 0x14

    add-int/2addr v9, v1

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 186
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 191
    :cond_2
    if-eqz v3, :cond_3

    if-ne v3, v4, :cond_5

    :cond_3
    const-string v4, "1,330,"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez v3, :cond_4

    const/4 v6, 0x1

    goto :goto_3

    :cond_4
    move v6, v2

    :goto_3
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 192
    :cond_5
    const-string v4, "{\"id\":1,\"command\":\"inject\",\"events\":["

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "0,0,0]}\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 193
    const-string v5, "{\"id\":1,\"command\":\"delay\",\"duration\":15}\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 195
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static take(Landroid/content/Context;ILandroid/graphics/Point;)Lcom/veil/rear/ShellFrame;
    .locals 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 84
    move-object/from16 v0, p2

    const-string v1, " "

    const-string v2, "removeUniqueIdAssociationByPort"

    const-string v3, "veil-rear"

    const-string v4, "off"

    const-string v5, "1"

    const-string v6, "backscreen_shell_style_switch"

    invoke-static {v6}, Lcom/veil/rear/ShellFrame;->setting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "backscreen_three_gesture_down"

    invoke-static {v8}, Lcom/veil/rear/ShellFrame;->setting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 85
    nop

    .line 86
    nop

    .line 87
    const/4 v10, 0x2

    new-array v11, v10, [Ljava/io/File;

    .line 88
    const-string v12, "input"

    const-string v13, "android.hardware.input.IInputManager"

    invoke-static {v12, v13}, Lcom/veil/rear/ShellFrame;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    .line 89
    invoke-static {v13}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    .line 91
    const/4 v14, 0x0

    :try_start_0
    invoke-static/range {p1 .. p1}, Lcom/veil/rear/VeilGuard;->wake(I)V

    .line 92
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_17

    if-nez v16, :cond_0

    :try_start_1
    invoke-static {v6, v5}, Lcom/veil/rear/ShellFrame;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 125
    :catchall_0
    move-exception v0

    move-object/from16 v26, v3

    move-object v10, v8

    move-object v8, v9

    move-object/from16 v18, v11

    const/4 v1, 0x0

    const/4 v15, 0x0

    :goto_0
    move-object v3, v0

    move-object v9, v4

    move-object v4, v12

    move-object/from16 v29, v6

    move-object v6, v5

    move-object v5, v7

    move-object/from16 v7, v29

    goto/16 :goto_16

    .line 93
    :cond_0
    :goto_1
    :try_start_2
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_17

    if-eqz v16, :cond_1

    :try_start_3
    const-string v15, "screenshot_rear"

    invoke-static {v8, v15}, Lcom/veil/rear/ShellFrame;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 94
    :cond_1
    :try_start_4
    const-string v15, "android.view.Display"

    invoke-static {v15}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v15

    const-string v10, "getUniqueId"

    move-object/from16 v17, v1

    new-array v1, v14, [Ljava/lang/Class;

    invoke-virtual {v15, v10, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-class v10, Landroid/hardware/display/DisplayManager;

    move-object/from16 v15, p0

    invoke-virtual {v15, v10}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/display/DisplayManager;

    move/from16 v15, p1

    invoke-virtual {v10, v15}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v10

    new-array v15, v14, [Ljava/lang/Object;

    invoke-virtual {v1, v10, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 95
    const-string v10, "addUniqueIdAssociationByPort"

    const-class v15, Ljava/lang/String;

    const-class v14, Ljava/lang/String;

    filled-new-array {v15, v14}, [Ljava/lang/Class;

    move-result-object v14

    invoke-virtual {v13, v10, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v10, v12, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    new-instance v1, Ljava/lang/ProcessBuilder;

    const-string v10, "uinput"

    const-string v14, "-"

    filled-new-array {v10, v14}, [Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v10, 0x1

    invoke-virtual {v1, v10}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    new-instance v14, Ljava/io/File;

    const-string v15, "/dev/null"

    invoke-direct {v14, v15}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v14}, Ljava/lang/ProcessBuilder;->redirectOutput(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_17

    .line 97
    :try_start_5
    invoke-virtual {v1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v14

    .line 98
    invoke-static/range {p2 .. p2}, Lcom/veil/rear/ShellFrame;->panel(Landroid/graphics/Point;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->getBytes()[B

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/io/OutputStream;->write([B)V

    .line 99
    invoke-virtual {v14}, Ljava/io/OutputStream;->flush()V

    .line 100
    invoke-static/range {p1 .. p1}, Lcom/veil/rear/ShellFrame;->panelReady(I)Z

    move-result v15

    if-eqz v15, :cond_15

    .line 101
    invoke-static/range {p1 .. p2}, Lcom/veil/rear/ShellFrame;->sheet(ILandroid/graphics/Point;)Landroid/view/SurfaceControl;

    move-result-object v15
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_16

    .line 102
    :try_start_6
    invoke-static/range {p1 .. p1}, Lcom/veil/rear/VeilGuard;->top(I)Landroid/content/ComponentName;

    move-result-object v18
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_14

    .line 103
    if-nez v18, :cond_2

    :try_start_7
    const-string v18, ""
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_2

    .line 125
    :catchall_1
    move-exception v0

    move-object/from16 v26, v3

    move-object v10, v8

    move-object v8, v9

    move-object/from16 v18, v11

    goto/16 :goto_0

    .line 103
    :cond_2
    :try_start_8
    invoke-virtual/range {v18 .. v18}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v18
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_14

    :goto_2
    move-object/from16 v10, v18

    .line 104
    move-object/from16 v19, v4

    move-object/from16 v18, v8

    const/4 v8, 0x2

    :try_start_9
    new-array v4, v8, [Landroid/graphics/Bitmap;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_13

    .line 105
    move-object/from16 v20, v9

    const/4 v9, 0x0

    :goto_3
    if-ge v9, v8, :cond_6

    .line 106
    if-nez v9, :cond_3

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_3
    const/4 v8, 0x0

    :goto_4
    :try_start_a
    invoke-static {v15, v8}, Lcom/veil/rear/ShellFrame;->colour(Landroid/view/SurfaceControl;F)V

    .line 107
    if-nez v9, :cond_4

    const-wide/16 v21, 0xfa

    goto :goto_5

    :cond_4
    const-wide/16 v21, 0x4b0

    :goto_5
    invoke-static/range {v21 .. v22}, Landroid/os/SystemClock;->sleep(J)V

    .line 108
    invoke-static {}, Lcom/veil/rear/ShellFrame;->names()Ljava/util/Set;

    move-result-object v8

    .line 109
    invoke-static/range {p2 .. p2}, Lcom/veil/rear/ShellFrame;->swipe(Landroid/graphics/Point;)Ljava/lang/String;

    move-result-object v21
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    move-object/from16 v22, v6

    :try_start_b
    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-virtual {v14, v6}, Ljava/io/OutputStream;->write([B)V

    .line 110
    invoke-virtual {v14}, Ljava/io/OutputStream;->flush()V

    .line 111
    invoke-static {v8, v10}, Lcom/veil/rear/ShellFrame;->wait(Ljava/util/Set;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    aput-object v6, v11, v9

    .line 112
    aget-object v6, v11, v9

    if-eqz v6, :cond_5

    .line 113
    aget-object v6, v11, v9

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    aput-object v6, v4, v9

    .line 105
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v6, v22

    const/4 v8, 0x2

    goto :goto_3

    .line 112
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "the system took no screenshot"

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 125
    :catchall_2
    move-exception v0

    goto :goto_6

    :catchall_3
    move-exception v0

    move-object/from16 v22, v6

    :goto_6
    move-object/from16 v26, v3

    move-object v6, v5

    move-object v5, v7

    move-object v4, v12

    move-object/from16 v10, v18

    move-object/from16 v9, v19

    move-object/from16 v8, v20

    move-object/from16 v7, v22

    move-object v3, v0

    move-object/from16 v18, v11

    goto/16 :goto_16

    .line 115
    :cond_6
    move-object/from16 v22, v6

    const/4 v6, 0x0

    :try_start_c
    aget-object v8, v4, v6

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    aget-object v9, v4, v6

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    .line 116
    const/4 v9, 0x1

    aget-object v10, v4, v9

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    if-ne v10, v8, :cond_14

    aget-object v10, v4, v9

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    if-ne v9, v6, :cond_14

    .line 117
    const/4 v9, 0x0

    aget-object v10, v4, v9

    invoke-static {v10}, Lcom/veil/rear/ShellFrame;->pixels(Landroid/graphics/Bitmap;)[I

    move-result-object v23

    const/4 v10, 0x1

    aget-object v4, v4, v10

    invoke-static {v4}, Lcom/veil/rear/ShellFrame;->pixels(Landroid/graphics/Bitmap;)[I

    move-result-object v24

    iget v4, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v25, v8

    move/from16 v26, v6

    move/from16 v27, v4

    move/from16 v28, v0

    invoke-static/range {v23 .. v28}, Lcom/veil/rear/ShellMatte;->of([I[IIIII)Lcom/veil/rear/ShellMatte;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_12

    .line 118
    const-string v4, "x"

    if-nez v0, :cond_d

    :try_start_d
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "LOG:no phone in the screenshots, "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 125
    if-eqz v15, :cond_7

    new-instance v4, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v4}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    const/4 v6, 0x0

    :try_start_e
    invoke-virtual {v4, v15, v6}, Landroid/view/SurfaceControl$Transaction;->reparent(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    invoke-virtual {v4}, Landroid/view/SurfaceControl$Transaction;->close()V

    invoke-virtual {v15}, Landroid/view/SurfaceControl;->release()V

    goto :goto_8

    :catchall_4
    move-exception v0

    move-object v1, v0

    :try_start_f
    invoke-virtual {v4}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v1

    .line 126
    :cond_7
    :goto_8
    if-eqz v1, :cond_8

    :try_start_10
    invoke-virtual {v1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_0

    goto :goto_9

    :catch_0
    move-exception v0

    :goto_9
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 127
    :cond_8
    :try_start_11
    const-class v0, Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v13, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v12, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_1

    goto :goto_a

    :catch_1
    move-exception v0

    .line 128
    :goto_a
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    move-object/from16 v10, v22

    invoke-static {v10, v7}, Lcom/veil/rear/ShellFrame;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    :cond_9
    move-object/from16 v4, v19

    move-object/from16 v14, v20

    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    move-object/from16 v6, v18

    invoke-static {v6, v14}, Lcom/veil/rear/ShellFrame;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    :cond_a
    move v14, v9

    :goto_b
    const/4 v1, 0x2

    if-ge v14, v1, :cond_c

    aget-object v0, v11, v14

    if-eqz v0, :cond_b

    invoke-static {v0}, Lcom/veil/rear/ShellFrame;->remove(Ljava/io/File;)V

    :cond_b
    add-int/lit8 v14, v14, 0x1

    goto :goto_b

    .line 118
    :cond_c
    const/4 v1, 0x0

    return-object v1

    .line 125
    :catchall_6
    move-exception v0

    move-object/from16 v6, v18

    move-object/from16 v4, v19

    move-object/from16 v14, v20

    move-object/from16 v10, v22

    move-object/from16 v26, v3

    move-object v9, v4

    move-object/from16 v18, v11

    move-object v4, v12

    move-object v8, v14

    move-object v3, v0

    move-object/from16 v29, v6

    move-object v6, v5

    move-object v5, v7

    move-object v7, v10

    move-object/from16 v10, v29

    goto/16 :goto_16

    .line 119
    :cond_d
    move-object/from16 v9, v19

    move-object/from16 v14, v20

    move-object/from16 v10, v22

    move-object/from16 v29, v18

    move-object/from16 v18, v11

    move-object/from16 v11, v29

    move-object/from16 v19, v11

    :try_start_12
    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v6, v11}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v11
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_10

    .line 121
    move-object/from16 v20, v9

    :try_start_13
    iget-object v9, v0, Lcom/veil/rear/ShellMatte;->frame:[I

    invoke-static {v9}, Lcom/veil/rear/ShellFrame;->swap([I)[I

    move-result-object v9

    invoke-static {v9}, Ljava/nio/IntBuffer;->wrap([I)Ljava/nio/IntBuffer;

    move-result-object v9

    invoke-virtual {v11, v9}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 122
    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_f

    move-object/from16 v21, v14

    :try_start_14
    iget v14, v0, Lcom/veil/rear/ShellMatte;->left:I
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_e

    move-object/from16 v22, v10

    :try_start_15
    iget v10, v0, Lcom/veil/rear/ShellMatte;->top:I
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_d

    move-object/from16 v23, v5

    :try_start_16
    iget v5, v0, Lcom/veil/rear/ShellMatte;->right:I
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_c

    move-object/from16 v24, v7

    :try_start_17
    iget v7, v0, Lcom/veil/rear/ShellMatte;->bottom:I
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_b

    move-object/from16 v25, v12

    :try_start_18
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_a

    move-object/from16 v26, v3

    :try_start_19
    const-string v3, "LOG:shell "

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " screen "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v4, v17

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 123
    new-instance v3, Lcom/veil/rear/ShellFrame;

    new-instance v4, Landroid/graphics/Rect;

    iget v5, v0, Lcom/veil/rear/ShellMatte;->left:I

    iget v6, v0, Lcom/veil/rear/ShellMatte;->top:I

    iget v7, v0, Lcom/veil/rear/ShellMatte;->right:I

    iget v0, v0, Lcom/veil/rear/ShellMatte;->bottom:I

    invoke-direct {v4, v5, v6, v7, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v3, v11, v4}, Lcom/veil/rear/ShellFrame;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_9

    .line 125
    if-eqz v15, :cond_e

    new-instance v4, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v4}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    const/4 v5, 0x0

    :try_start_1a
    invoke-virtual {v4, v15, v5}, Landroid/view/SurfaceControl$Transaction;->reparent(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_7

    invoke-virtual {v4}, Landroid/view/SurfaceControl$Transaction;->close()V

    invoke-virtual {v15}, Landroid/view/SurfaceControl;->release()V

    goto :goto_d

    :catchall_7
    move-exception v0

    move-object v1, v0

    :try_start_1b
    invoke-virtual {v4}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_8

    goto :goto_c

    :catchall_8
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c
    throw v1

    .line 126
    :cond_e
    :goto_d
    if-eqz v1, :cond_f

    :try_start_1c
    invoke-virtual {v1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_2

    goto :goto_e

    :catch_2
    move-exception v0

    :goto_e
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 127
    :cond_f
    :try_start_1d
    const-class v0, Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v13, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array/range {v26 .. v26}, [Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v4, v25

    invoke-virtual {v0, v4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_3

    goto :goto_f

    :catch_3
    move-exception v0

    .line 128
    :goto_f
    move-object/from16 v6, v23

    move-object/from16 v5, v24

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    move-object/from16 v7, v22

    invoke-static {v7, v5}, Lcom/veil/rear/ShellFrame;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    :cond_10
    move-object/from16 v9, v20

    move-object/from16 v8, v21

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    move-object/from16 v10, v19

    invoke-static {v10, v8}, Lcom/veil/rear/ShellFrame;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    :cond_11
    const/4 v14, 0x0

    :goto_10
    const/4 v1, 0x2

    if-ge v14, v1, :cond_13

    aget-object v0, v18, v14

    if-eqz v0, :cond_12

    invoke-static {v0}, Lcom/veil/rear/ShellFrame;->remove(Ljava/io/File;)V

    :cond_12
    add-int/lit8 v14, v14, 0x1

    goto :goto_10

    .line 123
    :cond_13
    return-object v3

    .line 125
    :catchall_9
    move-exception v0

    goto :goto_11

    :catchall_a
    move-exception v0

    move-object/from16 v26, v3

    :goto_11
    move-object/from16 v10, v19

    move-object/from16 v9, v20

    move-object/from16 v8, v21

    move-object/from16 v7, v22

    move-object/from16 v6, v23

    move-object/from16 v5, v24

    move-object/from16 v4, v25

    goto/16 :goto_13

    :catchall_b
    move-exception v0

    move-object/from16 v26, v3

    move-object v4, v12

    move-object/from16 v10, v19

    move-object/from16 v9, v20

    move-object/from16 v8, v21

    move-object/from16 v7, v22

    move-object/from16 v6, v23

    move-object/from16 v5, v24

    goto/16 :goto_13

    :catchall_c
    move-exception v0

    move-object/from16 v26, v3

    move-object v5, v7

    move-object v4, v12

    move-object/from16 v10, v19

    move-object/from16 v9, v20

    move-object/from16 v8, v21

    move-object/from16 v7, v22

    move-object/from16 v6, v23

    goto/16 :goto_13

    :catchall_d
    move-exception v0

    move-object/from16 v26, v3

    move-object v6, v5

    move-object v5, v7

    move-object v4, v12

    move-object/from16 v10, v19

    move-object/from16 v9, v20

    move-object/from16 v8, v21

    move-object/from16 v7, v22

    goto/16 :goto_13

    :catchall_e
    move-exception v0

    move-object/from16 v26, v3

    move-object v6, v5

    move-object v5, v7

    move-object v7, v10

    move-object v4, v12

    move-object/from16 v10, v19

    move-object/from16 v9, v20

    move-object/from16 v8, v21

    goto/16 :goto_13

    :catchall_f
    move-exception v0

    move-object/from16 v26, v3

    move-object v6, v5

    move-object v5, v7

    move-object v7, v10

    move-object v4, v12

    move-object v8, v14

    move-object/from16 v10, v19

    move-object/from16 v9, v20

    goto/16 :goto_13

    :catchall_10
    move-exception v0

    move-object/from16 v26, v3

    move-object v6, v5

    move-object v5, v7

    move-object v7, v10

    move-object v4, v12

    move-object v8, v14

    move-object/from16 v10, v19

    goto :goto_13

    .line 116
    :cond_14
    move-object/from16 v26, v3

    move-object v6, v5

    move-object v5, v7

    move-object v4, v12

    move-object/from16 v10, v18

    move-object/from16 v9, v19

    move-object/from16 v8, v20

    move-object/from16 v7, v22

    move-object/from16 v18, v11

    :try_start_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v3, "two sizes"

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_11

    .line 125
    :catchall_11
    move-exception v0

    goto :goto_13

    :catchall_12
    move-exception v0

    move-object/from16 v26, v3

    move-object v6, v5

    move-object v5, v7

    move-object v4, v12

    move-object/from16 v10, v18

    move-object/from16 v9, v19

    move-object/from16 v8, v20

    move-object/from16 v7, v22

    move-object/from16 v18, v11

    goto :goto_13

    :catchall_13
    move-exception v0

    move-object/from16 v26, v3

    move-object v8, v9

    move-object v4, v12

    move-object/from16 v10, v18

    move-object/from16 v9, v19

    move-object/from16 v18, v11

    goto :goto_12

    :catchall_14
    move-exception v0

    move-object/from16 v26, v3

    move-object v10, v8

    move-object v8, v9

    move-object/from16 v18, v11

    move-object v9, v4

    move-object v4, v12

    :goto_12
    move-object/from16 v29, v6

    move-object v6, v5

    move-object v5, v7

    move-object/from16 v7, v29

    :goto_13
    move-object v3, v0

    goto :goto_16

    .line 100
    :cond_15
    move-object/from16 v26, v3

    move-object v10, v8

    move-object v8, v9

    move-object/from16 v18, v11

    move-object v9, v4

    move-object v4, v12

    move-object/from16 v29, v6

    move-object v6, v5

    move-object v5, v7

    move-object/from16 v7, v29

    :try_start_1f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v3, "no touch panel on the rear display"

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_15

    .line 125
    :catchall_15
    move-exception v0

    goto :goto_14

    :catchall_16
    move-exception v0

    move-object/from16 v26, v3

    move-object v10, v8

    move-object v8, v9

    move-object/from16 v18, v11

    move-object v9, v4

    move-object v4, v12

    move-object/from16 v29, v6

    move-object v6, v5

    move-object v5, v7

    move-object/from16 v7, v29

    :goto_14
    move-object v3, v0

    goto :goto_15

    :catchall_17
    move-exception v0

    move-object/from16 v26, v3

    move-object v10, v8

    move-object v8, v9

    move-object/from16 v18, v11

    move-object v9, v4

    move-object v4, v12

    move-object/from16 v29, v6

    move-object v6, v5

    move-object v5, v7

    move-object/from16 v7, v29

    move-object v3, v0

    const/4 v1, 0x0

    :goto_15
    const/4 v15, 0x0

    :goto_16
    if-eqz v15, :cond_16

    new-instance v11, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v11}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    const/4 v12, 0x0

    :try_start_20
    invoke-virtual {v11, v15, v12}, Landroid/view/SurfaceControl$Transaction;->reparent(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_18

    invoke-virtual {v11}, Landroid/view/SurfaceControl$Transaction;->close()V

    invoke-virtual {v15}, Landroid/view/SurfaceControl;->release()V

    goto :goto_18

    :catchall_18
    move-exception v0

    move-object v1, v0

    :try_start_21
    invoke-virtual {v11}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_19

    goto :goto_17

    :catchall_19
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_17
    throw v1

    .line 126
    :cond_16
    :goto_18
    if-eqz v1, :cond_17

    :try_start_22
    invoke-virtual {v1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_4

    goto :goto_19

    :catch_4
    move-exception v0

    :goto_19
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 127
    :cond_17
    :try_start_23
    const-class v0, Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v13, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array/range {v26 .. v26}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_5

    goto :goto_1a

    :catch_5
    move-exception v0

    .line 128
    :goto_1a
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    invoke-static {v7, v5}, Lcom/veil/rear/ShellFrame;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    :cond_18
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-static {v10, v8}, Lcom/veil/rear/ShellFrame;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    :cond_19
    const/4 v14, 0x0

    :goto_1b
    const/4 v1, 0x2

    if-ge v14, v1, :cond_1b

    aget-object v0, v18, v14

    if-eqz v0, :cond_1a

    invoke-static {v0}, Lcom/veil/rear/ShellFrame;->remove(Ljava/io/File;)V

    :cond_1a
    add-int/lit8 v14, v14, 0x1

    goto :goto_1b

    .line 131
    :cond_1b
    throw v3
.end method

.method private static wait(Ljava/util/Set;Ljava/lang/String;)Ljava/io/File;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/io/File;"
        }
    .end annotation

    .line 216
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1b58

    add-long/2addr v0, v2

    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_5

    .line 217
    invoke-static {}, Lcom/veil/rear/ShellFrame;->names()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 218
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 219
    invoke-interface {p0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 220
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    .line 221
    const-wide/16 v7, 0x96

    invoke-static {v7, v8}, Landroid/os/SystemClock;->sleep(J)V

    .line 222
    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-eqz v7, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    cmp-long v5, v7, v5

    if-eqz v5, :cond_2

    goto :goto_1

    .line 223
    :cond_2
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 224
    const/4 v6, 0x1

    iput-boolean v6, v5, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 225
    invoke-static {v3, v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 226
    iget v3, v5, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v3, :cond_3

    return-object v4

    .line 227
    :cond_3
    goto :goto_1

    .line 216
    :cond_4
    const-wide/16 v2, 0x64

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    .line 228
    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method private static write(Lcom/veil/rear/ShellFrame;Ljava/io/File;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 76
    const-string v0, " "

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 77
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-static {p1}, Lcom/veil/rear/ShellFrame;->place(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 78
    :try_start_0
    iget-object v2, p0, Lcom/veil/rear/ShellFrame;->screen:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    iget-object v3, p0, Lcom/veil/rear/ShellFrame;->screen:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    iget-object v4, p0, Lcom/veil/rear/ShellFrame;->screen:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    iget-object v5, p0, Lcom/veil/rear/ShellFrame;->screen:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 79
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 80
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_1
    iget-object p0, p0, Lcom/veil/rear/ShellFrame;->picture:Landroid/graphics/Bitmap;

    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {p0, p1, v1, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 81
    return-void

    .line 80
    :catchall_0
    move-exception p0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0

    .line 77
    :catchall_2
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method
