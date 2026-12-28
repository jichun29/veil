.class public final synthetic Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/RearRecorder;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/RearRecorder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda4;->f$0:Lcom/veil/rear/RearRecorder;

    return-void
.end method


# virtual methods
.method public final onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda4;->f$0:Lcom/veil/rear/RearRecorder;

    invoke-virtual {v0, p1}, Lcom/veil/rear/RearRecorder;->lambda$textures$3$com-veil-rear-RearRecorder(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method
