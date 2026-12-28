.class Lcom/veil/rear/Panel$11;
.super Landroid/view/ContextThemeWrapper;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/Panel;->cardContext(Landroid/content/Context;)Landroid/content/Context;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/Panel;

.field final synthetic val$app:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/veil/rear/Panel;Landroid/content/Context;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 2895
    iput-object p4, p0, Lcom/veil/rear/Panel$11;->val$app:Ljava/lang/String;

    iput-object p1, p0, Lcom/veil/rear/Panel$11;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p0, p2, p3}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public startIntentSender(Landroid/content/IntentSender;Landroid/content/Intent;IIILandroid/os/Bundle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/IntentSender$SendIntentException;
        }
    .end annotation

    .line 2898
    iget-object v0, p0, Lcom/veil/rear/Panel$11;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetpressingLink(Lcom/veil/rear/Panel;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p3, p0, Lcom/veil/rear/Panel$11;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p3}, Lcom/veil/rear/Panel;->-$$Nest$fgetwaker(Lcom/veil/rear/Panel;)Lcom/veil/rear/WidgetWaker;

    move-result-object p3

    iget-object p4, p0, Lcom/veil/rear/Panel$11;->val$app:Ljava/lang/String;

    invoke-virtual {p3, p4, p1, p2}, Lcom/veil/rear/WidgetWaker;->open(Ljava/lang/String;Landroid/content/IntentSender;Landroid/content/Intent;)V

    goto :goto_0

    .line 2899
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/Panel$11;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetrefreshingLink(Lcom/veil/rear/Panel;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p3, p0, Lcom/veil/rear/Panel$11;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p3}, Lcom/veil/rear/Panel;->-$$Nest$fgetwaker(Lcom/veil/rear/Panel;)Lcom/veil/rear/WidgetWaker;

    move-result-object p3

    iget-object p4, p0, Lcom/veil/rear/Panel$11;->val$app:Ljava/lang/String;

    invoke-virtual {p3, p4, p1, p2}, Lcom/veil/rear/WidgetWaker;->look(Ljava/lang/String;Landroid/content/IntentSender;Landroid/content/Intent;)V

    goto :goto_0

    .line 2900
    :cond_1
    invoke-super/range {p0 .. p6}, Landroid/view/ContextThemeWrapper;->startIntentSender(Landroid/content/IntentSender;Landroid/content/Intent;IIILandroid/os/Bundle;)V

    .line 2901
    :goto_0
    return-void
.end method
