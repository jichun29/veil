.class public final synthetic Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/WidgetWaker;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/WidgetWaker;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda9;->f$0:Lcom/veil/rear/WidgetWaker;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda9;->f$0:Lcom/veil/rear/WidgetWaker;

    invoke-virtual {v0}, Lcom/veil/rear/WidgetWaker;->lambda$answerPrompts$10$com-veil-rear-WidgetWaker()V

    return-void
.end method
