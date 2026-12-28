.class public final synthetic Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/WidgetWaker;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/veil/rear/Shizuku$Result;

.field public final synthetic f$3:Lcom/veil/rear/ShellDisplay$Codes;

.field public final synthetic f$4:Z

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Landroid/content/IntentSender;

.field public final synthetic f$7:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/WidgetWaker;ILcom/veil/rear/Shizuku$Result;Lcom/veil/rear/ShellDisplay$Codes;ZLjava/lang/String;Landroid/content/IntentSender;Landroid/content/Intent;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$0:Lcom/veil/rear/WidgetWaker;

    iput p2, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$1:I

    iput-object p3, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$2:Lcom/veil/rear/Shizuku$Result;

    iput-object p4, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$3:Lcom/veil/rear/ShellDisplay$Codes;

    iput-boolean p5, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$4:Z

    iput-object p6, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$6:Landroid/content/IntentSender;

    iput-object p8, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$7:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$0:Lcom/veil/rear/WidgetWaker;

    iget v1, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$1:I

    iget-object v2, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$2:Lcom/veil/rear/Shizuku$Result;

    iget-object v3, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$3:Lcom/veil/rear/ShellDisplay$Codes;

    iget-boolean v4, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$4:Z

    iget-object v5, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$6:Landroid/content/IntentSender;

    iget-object v7, p0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;->f$7:Landroid/content/Intent;

    invoke-virtual/range {v0 .. v7}, Lcom/veil/rear/WidgetWaker;->lambda$open$5$com-veil-rear-WidgetWaker(ILcom/veil/rear/Shizuku$Result;Lcom/veil/rear/ShellDisplay$Codes;ZLjava/lang/String;Landroid/content/IntentSender;Landroid/content/Intent;)V

    return-void
.end method
