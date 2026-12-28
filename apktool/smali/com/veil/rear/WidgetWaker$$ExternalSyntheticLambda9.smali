.class public final synthetic Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/WidgetWaker;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/WidgetWaker;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda9;->f$0:Lcom/veil/rear/WidgetWaker;

    iput p2, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda9;->f$1:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda9;->f$0:Lcom/veil/rear/WidgetWaker;

    iget v1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda9;->f$1:I

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/veil/rear/WidgetWaker;->lambda$answerPrompts$8$com-veil-rear-WidgetWaker(ILjava/lang/String;)V

    return-void
.end method
