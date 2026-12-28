.class Lcom/veil/rear/U107Panel$1;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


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

    .line 66
    iput-object p1, p0, Lcom/veil/rear/U107Panel$1;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .locals 0

    .line 67
    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 7

    .line 70
    const/4 v0, 0x1

    if-eqz p1, :cond_0

    if-eq p1, v0, :cond_0

    return-void

    .line 71
    :cond_0
    iget-object v1, p0, Lcom/veil/rear/U107Panel$1;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v1}, Lcom/veil/rear/Panel;->-$$Nest$fgetcastDisplayStates(Lcom/veil/rear/Panel;)[I

    move-result-object v1

    aget v1, v1, p1

    .line 72
    iget-object v2, p0, Lcom/veil/rear/U107Panel$1;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v2}, Lcom/veil/rear/Panel;->-$$Nest$fgetcastDisplayStates(Lcom/veil/rear/Panel;)[I

    move-result-object v2

    iget-object v3, p0, Lcom/veil/rear/U107Panel$1;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v3, p1}, Lcom/veil/rear/Panel;->-$$Nest$mcastDisplayState(Lcom/veil/rear/Panel;I)I

    move-result v3

    aput v3, v2, p1

    .line 73
    const/4 v2, 0x2

    if-eq v1, v3, :cond_4

    if-nez p1, :cond_1

    const-string v4, "main"

    goto :goto_0

    :cond_1
    const-string v4, "rear"

    :goto_0
    if-ne v3, v2, :cond_2

    const-string v5, "on"

    goto :goto_1

    :cond_2
    if-ne v3, v0, :cond_3

    const-string v5, "off"

    goto :goto_1

    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "state "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " screen "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "VeilPanel"

    invoke-static {v5, v4}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    :cond_4
    if-ne p1, v0, :cond_5

    if-eq v3, v2, :cond_5

    iget-object v4, p0, Lcom/veil/rear/U107Panel$1;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v4}, Lcom/veil/rear/Panel;->-$$Nest$mlockRear(Lcom/veil/rear/Panel;)V

    .line 75
    :cond_5
    if-ne p1, v0, :cond_9

    iget-object v4, p0, Lcom/veil/rear/U107Panel$1;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v4}, Lcom/veil/rear/Panel;->-$$Nest$fgetsaver(Lcom/veil/rear/Panel;)Lcom/veil/rear/CastSaver;

    move-result-object v4

    if-eqz v4, :cond_9

    const/4 v4, 0x0

    if-ne v1, v2, :cond_6

    move v5, v0

    goto :goto_2

    :cond_6
    move v5, v4

    :goto_2
    if-ne v3, v2, :cond_7

    move v6, v0

    goto :goto_3

    :cond_7
    move v6, v4

    :goto_3
    if-eq v5, v6, :cond_9

    .line 76
    iget-object v5, p0, Lcom/veil/rear/U107Panel$1;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v5}, Lcom/veil/rear/Panel;->-$$Nest$fgetsaver(Lcom/veil/rear/Panel;)Lcom/veil/rear/CastSaver;

    move-result-object v5

    if-ne v3, v2, :cond_8

    move v4, v0

    :cond_8
    invoke-virtual {v5, v4}, Lcom/veil/rear/CastSaver;->rearChanged(Z)V

    .line 78
    :cond_9
    if-ne p1, v0, :cond_a

    if-eq v1, v3, :cond_a

    if-ne v3, v2, :cond_a

    iget-object p1, p0, Lcom/veil/rear/U107Panel$1;->this$0:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->castDraws()Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/veil/rear/U107Panel$1;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p1}, Lcom/veil/rear/Panel;->watchPrompts()V

    .line 79
    :cond_a
    if-eqz v1, :cond_b

    if-eq v1, v2, :cond_b

    if-ne v3, v2, :cond_b

    iget-object p1, p0, Lcom/veil/rear/U107Panel$1;->this$0:Lcom/veil/rear/Panel;

    const-class v0, Landroid/app/KeyguardManager;

    .line 80
    invoke-virtual {p1, v0}, Lcom/veil/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/KeyguardManager;

    invoke-virtual {p1}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p1

    if-nez p1, :cond_b

    .line 81
    iget-object p1, p0, Lcom/veil/rear/U107Panel$1;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/Panel;->-$$Nest$mrestoreAfterHome(Lcom/veil/rear/Panel;)V

    .line 83
    :cond_b
    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    .line 68
    return-void
.end method
