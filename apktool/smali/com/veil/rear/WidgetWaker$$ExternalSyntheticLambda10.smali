.class public final synthetic Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/WidgetWaker;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/WidgetWaker;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda10;->f$0:Lcom/veil/rear/WidgetWaker;

    iput p2, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda10;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda10;->f$0:Lcom/veil/rear/WidgetWaker;

    iget v1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda10;->f$1:I

    invoke-virtual {v0, v1}, Lcom/veil/rear/WidgetWaker;->lambda$answerPrompts$11$com-veil-rear-WidgetWaker(I)V

    return-void
.end method
