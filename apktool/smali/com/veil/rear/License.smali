.class final Lcom/veil/rear/License;
.super Ljava/lang/Object;
.source "License.java"


# static fields
.field static final API:Ljava/lang/String; = ""

.field static final TEST:Ljava/lang/String; = "licenseTest"

.field private static volatile busy:Z

.field private static volatile enforced:Z

.field static volatile locked:Z

.field private static volatile next:J

.field static volatile problem:Ljava/lang/String;

.field static volatile unlocked:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/veil/rear/License;->unlocked:Z

    const/4 v1, 0x0

    sput-boolean v1, Lcom/veil/rear/License;->locked:Z

    sput-boolean v1, Lcom/veil/rear/License;->enforced:Z

    sput-boolean v1, Lcom/veil/rear/License;->busy:Z

    const-string v1, ""

    sput-object v1, Lcom/veil/rear/License;->problem:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static activate(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method static busy()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private static check(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method static identity()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, ""

    return-object v0
.end method

.method static maintain(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method static ok()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method static refused()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method static resume(Landroid/content/Context;Z)V
    .locals 0

    return-void
.end method

.method static saved(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method
