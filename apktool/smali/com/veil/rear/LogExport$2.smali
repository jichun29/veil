.class Lcom/veil/rear/LogExport$2;
.super Ljava/lang/Object;
.source "LogExport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/LogExport;->ask(Lcom/veil/rear/Panel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:Lcom/veil/rear/Panel;


# direct methods
.method constructor <init>(Lcom/veil/rear/Panel;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 48
    iput-object p1, p0, Lcom/veil/rear/LogExport$2;->val$p:Lcom/veil/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 49
    iget-object v0, p0, Lcom/veil/rear/LogExport$2;->val$p:Lcom/veil/rear/Panel;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/veil/rear/LogExport;->-$$Nest$smstartExport(Lcom/veil/rear/Panel;Z)V

    return-void
.end method
