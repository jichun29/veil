.class public final Lcom/veil/rear/StockCardTap;
.super Landroid/content/BroadcastReceiver;
.source "StockCardTap.java"


# static fields
.field static final DOES:Ljava/lang/String; = "does"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 11
    sget-object v0, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    .line 12
    const-string v1, "does"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 13
    if-eqz v0, :cond_0

    iget-boolean v1, v0, Lcom/veil/rear/Panel;->closed:Z

    if-nez v1, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {v0, p2}, Lcom/veil/rear/Panel;->cardTap(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 14
    :goto_0
    if-eqz v0, :cond_1

    const-string v1, ""

    goto :goto_1

    :cond_1
    const-string v1, ": nobody there"

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tap "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "VeilStockCard"

    invoke-static {v1, p2}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    if-nez v0, :cond_2

    invoke-static {p1}, Lcom/veil/rear/StockCard;->clear(Landroid/content/Context;)V

    .line 17
    :cond_2
    return-void
.end method
