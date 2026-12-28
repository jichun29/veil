.class public final synthetic Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/WidgetWaker;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/WidgetWaker;ILjava/lang/String;ILjava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$0:Lcom/veil/rear/WidgetWaker;

    iput p2, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$1:I

    iput-object p3, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$3:I

    iput-object p5, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$4:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$5:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$0:Lcom/veil/rear/WidgetWaker;

    iget v1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$1:I

    iget-object v2, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$3:I

    iget-object v4, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$4:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;->f$5:Z

    invoke-virtual/range {v0 .. v5}, Lcom/veil/rear/WidgetWaker;->lambda$revive$8$com-veil-rear-WidgetWaker(ILjava/lang/String;ILjava/lang/String;Z)V

    return-void
.end method
