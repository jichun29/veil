.class public final synthetic Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/WidgetWaker;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/WidgetWaker;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$0:Lcom/veil/rear/WidgetWaker;

    iput-object p2, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$3:I

    iput-object p5, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$4:Ljava/lang/String;

    iput p6, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$5:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$0:Lcom/veil/rear/WidgetWaker;

    iget-object v1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$3:I

    iget-object v4, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$4:Ljava/lang/String;

    iget v5, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$5:I

    invoke-virtual/range {v0 .. v5}, Lcom/veil/rear/WidgetWaker;->lambda$answerPrompts$14$com-veil-rear-WidgetWaker(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;I)V

    return-void
.end method
