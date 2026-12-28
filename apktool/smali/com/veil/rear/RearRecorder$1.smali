.class Lcom/veil/rear/RearRecorder$1;
.super Landroid/content/ContextWrapper;
.source "RearRecorder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/RearRecorder;->main([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public getApplicationContext()Landroid/content/Context;
    .locals 0

    .line 53
    return-object p0
.end method

.method public getOpPackageName()Ljava/lang/String;
    .locals 1

    .line 52
    const-string v0, "com.android.shell"

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 51
    const-string v0, "com.android.shell"

    return-object v0
.end method
