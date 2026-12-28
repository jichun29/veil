.class Lcom/veil/rear/Panel$11;
.super Landroid/content/ContextWrapper;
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


# direct methods
.method constructor <init>(Lcom/veil/rear/Panel;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 3636
    iput-object p1, p0, Lcom/veil/rear/Panel$11;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p0, p2}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public startIntentSender(Landroid/content/IntentSender;Landroid/content/Intent;IIILandroid/os/Bundle;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/IntentSender$SendIntentException;
        }
    .end annotation

    .line 3639
    iget-object v0, p0, Lcom/veil/rear/Panel$11;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetautoRefreshing(Lcom/veil/rear/Panel;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/veil/rear/Panel;->-$$Nest$smopensPage(Landroid/content/IntentSender;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "VeilWidget"

    const-string p2, "its refresh opens a page: left to the user"

    invoke-static {p1, p2}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 3640
    :cond_0
    if-eqz p6, :cond_1

    iget-object v0, p0, Lcom/veil/rear/Panel$11;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetwaker(Lcom/veil/rear/Panel;)Lcom/veil/rear/WidgetWaker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/veil/rear/WidgetWaker;->pagesOn()I

    move-result v0

    const-string v1, "android.activity.launchDisplayId"

    invoke-virtual {p6, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3641
    :cond_1
    invoke-super/range {p0 .. p6}, Landroid/content/ContextWrapper;->startIntentSender(Landroid/content/IntentSender;Landroid/content/Intent;IIILandroid/os/Bundle;)V

    .line 3642
    return-void
.end method
