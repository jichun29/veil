.class public final synthetic Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/WidgetWaker;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/WidgetWaker;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda5;->f$0:Lcom/veil/rear/WidgetWaker;

    iput-object p2, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda5;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda5;->f$0:Lcom/veil/rear/WidgetWaker;

    iget-object v1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda5;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/WidgetWaker;->lambda$wake$3$com-veil-rear-WidgetWaker(Ljava/lang/String;I)V

    return-void
.end method
