.class final Lcom/veil/rear/CarModel$Look;
.super Ljava/lang/Object;
.source "CarModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/CarModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Look"
.end annotation


# instance fields
.field final dark:Z

.field final green:Z

.field final pitch:F

.field final tip:I

.field final yaw:F


# direct methods
.method constructor <init>(FFIZZ)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Lcom/veil/rear/CarModel$Look;->yaw:F

    iput p2, p0, Lcom/veil/rear/CarModel$Look;->pitch:F

    iput p3, p0, Lcom/veil/rear/CarModel$Look;->tip:I

    iput-boolean p4, p0, Lcom/veil/rear/CarModel$Look;->dark:Z

    iput-boolean p5, p0, Lcom/veil/rear/CarModel$Look;->green:Z

    .line 44
    return-void
.end method
