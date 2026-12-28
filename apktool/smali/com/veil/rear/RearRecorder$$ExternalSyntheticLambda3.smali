.class public final synthetic Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/veil/rear/RearRecorder$Work;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/RearRecorder;

.field public final synthetic f$1:Lcom/veil/rear/ShellFrame;

.field public final synthetic f$2:Landroid/graphics/Point;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/RearRecorder;Lcom/veil/rear/ShellFrame;Landroid/graphics/Point;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda3;->f$0:Lcom/veil/rear/RearRecorder;

    iput-object p2, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda3;->f$1:Lcom/veil/rear/ShellFrame;

    iput-object p3, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda3;->f$2:Landroid/graphics/Point;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda3;->f$0:Lcom/veil/rear/RearRecorder;

    iget-object v1, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda3;->f$1:Lcom/veil/rear/ShellFrame;

    iget-object v2, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda3;->f$2:Landroid/graphics/Point;

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/RearRecorder;->lambda$new$1$com-veil-rear-RearRecorder(Lcom/veil/rear/ShellFrame;Landroid/graphics/Point;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
