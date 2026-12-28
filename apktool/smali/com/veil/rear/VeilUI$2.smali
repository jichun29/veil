.class Lcom/veil/rear/VeilUI$2;
.super Ljava/lang/Object;
.source "VeilUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/VeilUI;->makeBtn(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;Landroid/app/Dialog;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$dlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Ljava/lang/Runnable;Landroid/app/Activity;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lcom/veil/rear/VeilUI$2;->val$dlg:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/veil/rear/VeilUI$2;->val$action:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/veil/rear/VeilUI$2;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 86
    :try_start_0
    iget-object p1, p0, Lcom/veil/rear/VeilUI$2;->val$dlg:Landroid/app/Dialog;

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/veil/rear/VeilUI$2;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_b

    :catch_a
    move-exception p1

    .line 87
    :cond_b
    :goto_b
    iget-object p1, p0, Lcom/veil/rear/VeilUI$2;->val$action:Ljava/lang/Runnable;

    if-eqz p1, :cond_1d

    .line 88
    :try_start_f
    iget-object p1, p0, Lcom/veil/rear/VeilUI$2;->val$action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_14} :catch_15

    goto :goto_1d

    :catch_15
    move-exception p1

    iget-object p1, p0, Lcom/veil/rear/VeilUI$2;->val$a:Landroid/app/Activity;

    const-string v0, "\u64cd\u4f5c\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    invoke-static {p1, v0}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 90
    :cond_1d
    :goto_1d
    return-void
.end method
