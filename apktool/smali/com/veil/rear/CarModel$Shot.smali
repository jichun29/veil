.class final Lcom/veil/rear/CarModel$Shot;
.super Ljava/lang/Object;
.source "CarModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/CarModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Shot"
.end annotation


# instance fields
.field final dark:Landroid/graphics/Bitmap;

.field final lit:Landroid/graphics/Bitmap;

.field final look:Lcom/veil/rear/CarModel$Look;

.field final low:F

.field final tall:F


# direct methods
.method constructor <init>(Lcom/veil/rear/CarModel$Look;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FF)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/veil/rear/CarModel$Shot;->look:Lcom/veil/rear/CarModel$Look;

    iput-object p2, p0, Lcom/veil/rear/CarModel$Shot;->lit:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/veil/rear/CarModel$Shot;->dark:Landroid/graphics/Bitmap;

    iput p4, p0, Lcom/veil/rear/CarModel$Shot;->tall:F

    iput p5, p0, Lcom/veil/rear/CarModel$Shot;->low:F

    .line 54
    return-void
.end method
