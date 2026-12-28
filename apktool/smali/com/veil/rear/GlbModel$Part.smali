.class final Lcom/veil/rear/GlbModel$Part;
.super Ljava/lang/Object;
.source "GlbModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/GlbModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Part"
.end annotation


# instance fields
.field final centre:[F

.field count:I

.field first:I

.field material:Lcom/veil/rear/GlbModel$Material;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    const/4 v0, 0x3

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/veil/rear/GlbModel$Part;->centre:[F

    return-void
.end method
