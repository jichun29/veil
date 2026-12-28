.class Lcom/veil/rear/VeilSupport$5;
.super Ljava/lang/Object;
.source "VeilSupport.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/VeilSupport;->makeBtn(Landroid/app/Activity;Ljava/lang/String;ZLandroid/app/Dialog;Ljava/lang/Runnable;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$dlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 148
    iput-object p1, p0, Lcom/veil/rear/VeilSupport$5;->val$dlg:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/veil/rear/VeilSupport$5;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 150
    :try_start_0
    iget-object p1, p0, Lcom/veil/rear/VeilSupport$5;->val$dlg:Landroid/app/Dialog;

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/veil/rear/VeilSupport$5;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_b

    :catch_a
    move-exception p1

    .line 151
    :cond_b
    :goto_b
    iget-object p1, p0, Lcom/veil/rear/VeilSupport$5;->val$action:Ljava/lang/Runnable;

    if-eqz p1, :cond_14

    iget-object p1, p0, Lcom/veil/rear/VeilSupport$5;->val$action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 152
    :cond_14
    return-void
.end method
