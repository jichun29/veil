.class final Lcom/veil/rear/GlbModel$Material;
.super Ljava/lang/Object;
.source "GlbModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/GlbModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Material"
.end annotation


# instance fields
.field final base:[F

.field baseImage:I

.field blend:Z

.field coat:F

.field cutoff:F

.field final glow:[F

.field glowImage:I

.field metal:F

.field rough:F

.field surfaceImage:I

.field twoSided:Z

.field unlit:Z

.field uv:[F

.field uvSet:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/veil/rear/GlbModel$Material;->base:[F

    const/4 v0, 0x3

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/veil/rear/GlbModel$Material;->glow:[F

    .line 30
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/veil/rear/GlbModel$Material;->metal:F

    iput v0, p0, Lcom/veil/rear/GlbModel$Material;->rough:F

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/veil/rear/GlbModel$Material;->cutoff:F

    .line 33
    const/4 v0, -0x1

    iput v0, p0, Lcom/veil/rear/GlbModel$Material;->baseImage:I

    iput v0, p0, Lcom/veil/rear/GlbModel$Material;->surfaceImage:I

    iput v0, p0, Lcom/veil/rear/GlbModel$Material;->glowImage:I

    .line 36
    const/4 v0, 0x6

    new-array v0, v0, [F

    fill-array-data v0, :array_2

    iput-object v0, p0, Lcom/veil/rear/GlbModel$Material;->uv:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
