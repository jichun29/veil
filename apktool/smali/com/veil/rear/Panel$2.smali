.class Lcom/veil/rear/Panel$2;
.super Landroid/content/BroadcastReceiver;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/Panel;


# direct methods
.method constructor <init>(Lcom/veil/rear/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 95
    iput-object p1, p0, Lcom/veil/rear/Panel$2;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 97
    const-string p1, "android.intent.action.USER_PRESENT"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 98
    :cond_0
    const-string p1, "VeilPanel"

    const-string p2, "unlocked"

    invoke-static {p1, p2}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    iget-object p1, p0, Lcom/veil/rear/Panel$2;->this$0:Lcom/veil/rear/Panel;

    iget-boolean p1, p1, Lcom/veil/rear/Panel;->running:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/Panel$2;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/Panel;->-$$Nest$fgetlayer(Lcom/veil/rear/Panel;)Lcom/veil/rear/RearLayer;

    move-result-object p1

    if-eqz p1, :cond_1

    sget-boolean p1, Lcom/veil/rear/KeepAlive;->quiet:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/Panel$2;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/KeepAlive;->quiet(Landroid/content/Context;)V

    .line 100
    :cond_1
    iget-object p1, p0, Lcom/veil/rear/Panel$2;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/Panel;->-$$Nest$mrestoreAfterHome(Lcom/veil/rear/Panel;)V

    .line 101
    iget-object p1, p0, Lcom/veil/rear/Panel$2;->this$0:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->castDraws()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/veil/rear/Panel$2;->this$0:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->watchPrompts()V

    .line 102
    :cond_2
    return-void
.end method
