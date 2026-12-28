.class public final synthetic Lcom/veil/rear/CarWidgetControlView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/CarWidgetControlView;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/CarWidgetControlView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/CarWidgetControlView$$ExternalSyntheticLambda0;->f$0:Lcom/veil/rear/CarWidgetControlView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/CarWidgetControlView$$ExternalSyntheticLambda0;->f$0:Lcom/veil/rear/CarWidgetControlView;

    invoke-virtual {v0}, Lcom/veil/rear/CarWidgetControlView;->disable()V

    return-void
.end method
