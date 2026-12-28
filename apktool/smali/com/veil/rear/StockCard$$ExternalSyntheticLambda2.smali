.class public final synthetic Lcom/veil/rear/StockCard$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/StockCard;

.field public final synthetic f$1:Lcom/veil/rear/StockCard$Page;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/StockCard;Lcom/veil/rear/StockCard$Page;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda2;->f$0:Lcom/veil/rear/StockCard;

    iput-object p2, p0, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda2;->f$1:Lcom/veil/rear/StockCard$Page;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda2;->f$0:Lcom/veil/rear/StockCard;

    iget-object v1, p0, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda2;->f$1:Lcom/veil/rear/StockCard$Page;

    invoke-virtual {v0, v1}, Lcom/veil/rear/StockCard;->lambda$show$1$com-veil-rear-StockCard(Lcom/veil/rear/StockCard$Page;)V

    return-void
.end method
