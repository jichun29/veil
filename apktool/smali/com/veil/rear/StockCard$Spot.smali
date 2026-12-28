.class final Lcom/veil/rear/StockCard$Spot;
.super Ljava/lang/Object;
.source "StockCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/StockCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Spot"
.end annotation


# instance fields
.field final at:Landroid/graphics/Rect;

.field final does:Ljava/lang/String;

.field lit:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/StockCard$Spot;->at:Landroid/graphics/Rect;

    iput-object p2, p0, Lcom/veil/rear/StockCard$Spot;->does:Ljava/lang/String;

    return-void
.end method
