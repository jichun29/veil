.class Lcom/veil/rear/Panel$14;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Lcom/veil/rear/CastGl$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/Panel;->fill(Landroid/content/Context;Landroid/widget/FrameLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/Panel;

.field final synthetic val$page:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/veil/rear/Panel;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3850
    iput-object p2, p0, Lcom/veil/rear/Panel$14;->val$page:Ljava/lang/Object;

    iput-object p1, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public gone(Landroid/view/Surface;)V
    .locals 2

    .line 3857
    iget-object v0, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->pending:Landroid/view/Surface;

    if-eq p1, v0, :cond_0

    return-void

    .line 3858
    :cond_0
    iget-object p1, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object p1, p1, Lcom/veil/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->refreshPreview:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3859
    iget-object p1, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/veil/rear/Panel;->pending:Landroid/view/Surface;

    .line 3860
    iget-object p1, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    iput-object v0, p1, Lcom/veil/rear/Panel;->surface:Landroid/view/Surface;

    .line 3861
    iget-object p1, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    const/4 v1, 0x0

    iput-boolean v1, p1, Lcom/veil/rear/Panel;->tracking:Z

    .line 3862
    iget-object p1, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object p1, p1, Lcom/veil/rear/Panel;->virtual:Lcom/veil/rear/ShellDisplay;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/Panel;->-$$Nest$fgetframer(Lcom/veil/rear/Panel;)Lcom/veil/rear/FramePicker;

    move-result-object p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object p1, p1, Lcom/veil/rear/Panel;->virtual:Lcom/veil/rear/ShellDisplay;

    invoke-virtual {p1, v0}, Lcom/veil/rear/ShellDisplay;->setSurface(Landroid/view/Surface;)V

    .line 3863
    :cond_1
    iget-object p1, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/Panel;->-$$Nest$fgetsaver(Lcom/veil/rear/Panel;)Lcom/veil/rear/CastSaver;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/Panel;->-$$Nest$fgetsaver(Lcom/veil/rear/Panel;)Lcom/veil/rear/CastSaver;

    move-result-object p1

    invoke-virtual {p1}, Lcom/veil/rear/CastSaver;->ended()V

    .line 3864
    :cond_2
    return-void
.end method

.method public ready(Landroid/view/Surface;)V
    .locals 2

    .line 3852
    iget-object v0, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v0, v0, Lcom/veil/rear/Panel;->running:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetlayer(Lcom/veil/rear/Panel;)Lcom/veil/rear/RearLayer;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetlayer(Lcom/veil/rear/Panel;)Lcom/veil/rear/RearLayer;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->rear:Lcom/veil/rear/Screen;

    :goto_0
    iget-object v1, p0, Lcom/veil/rear/Panel$14;->val$page:Ljava/lang/Object;

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 3853
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    iput-object p1, v0, Lcom/veil/rear/Panel;->pending:Landroid/view/Surface;

    .line 3854
    iget-object p1, p0, Lcom/veil/rear/Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->openSurface()V

    .line 3855
    return-void

    .line 3852
    :cond_2
    :goto_1
    return-void
.end method
