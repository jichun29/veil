.class public final synthetic Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/RearRecorder$Work;

.field public final synthetic f$1:[Ljava/lang/Throwable;

.field public final synthetic f$2:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/RearRecorder$Work;[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda1;->f$0:Lcom/veil/rear/RearRecorder$Work;

    iput-object p2, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda1;->f$1:[Ljava/lang/Throwable;

    iput-object p3, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda1;->f$2:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda1;->f$0:Lcom/veil/rear/RearRecorder$Work;

    iget-object v1, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda1;->f$1:[Ljava/lang/Throwable;

    iget-object v2, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda1;->f$2:Ljava/util/concurrent/CountDownLatch;

    invoke-static {v0, v1, v2}, Lcom/veil/rear/RearRecorder;->lambda$on$2(Lcom/veil/rear/RearRecorder$Work;[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method
