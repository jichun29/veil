.class public Lcom/veil/rear/BrandInstall$Click;
.super Ljava/lang/Object;
.source "BrandInstall.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/BrandInstall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Click"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final name:Ljava/lang/String;

.field private final pkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/veil/rear/Panel;Lcom/veil/rear/PresetStore$Preset;)V
    .registers 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/veil/rear/BrandInstall$Click;->activity:Landroid/app/Activity;

    .line 17
    if-eqz p2, :cond_e

    iget-object p1, p2, Lcom/veil/rear/PresetStore$Preset;->name:Ljava/lang/String;

    if-eqz p1, :cond_e

    iget-object p1, p2, Lcom/veil/rear/PresetStore$Preset;->name:Ljava/lang/String;

    goto :goto_10

    :cond_e
    const-string p1, "\u8be5\u54c1\u724c"

    :goto_10
    iput-object p1, p0, Lcom/veil/rear/BrandInstall$Click;->name:Ljava/lang/String;

    .line 18
    if-eqz p2, :cond_1b

    iget-object p1, p2, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    if-eqz p1, :cond_1b

    iget-object p1, p2, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    goto :goto_1d

    :cond_1b
    const-string p1, ""

    :goto_1d
    iput-object p1, p0, Lcom/veil/rear/BrandInstall$Click;->pkg:Ljava/lang/String;

    .line 19
    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 22
    iget-object v0, p0, Lcom/veil/rear/BrandInstall$Click;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/veil/rear/BrandInstall$Click;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/veil/rear/BrandInstall$Click;->pkg:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/veil/rear/BrandInstall;->prompt(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    return-void
.end method
