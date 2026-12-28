.class public final synthetic Lcom/veil/rear/Shizuku$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmoe/shizuku/server/IRemoteProcess;


# direct methods
.method public synthetic constructor <init>(Lmoe/shizuku/server/IRemoteProcess;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Shizuku$$ExternalSyntheticLambda1;->f$0:Lmoe/shizuku/server/IRemoteProcess;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Shizuku$$ExternalSyntheticLambda1;->f$0:Lmoe/shizuku/server/IRemoteProcess;

    invoke-static {v0}, Lcom/veil/rear/Shizuku;->lambda$startKeepAlive$3(Lmoe/shizuku/server/IRemoteProcess;)V

    return-void
.end method
