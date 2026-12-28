.class Lcom/veil/rear/VeilSupport$3;
.super Ljava/lang/Object;
.source "VeilSupport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/VeilSupport;->showGroupDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 100
    iput-object p1, p0, Lcom/veil/rear/VeilSupport$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 101
    iget-object v0, p0, Lcom/veil/rear/VeilSupport$3;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/veil/rear/VeilSupport;->-$$Nest$smsavePoster(Landroid/app/Activity;)V

    return-void
.end method
