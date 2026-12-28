.class public final synthetic Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/CastGpuView;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/CastGpuView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda8;->f$0:Lcom/veil/rear/CastGpuView;

    return-void
.end method


# virtual methods
.method public final onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda8;->f$0:Lcom/veil/rear/CastGpuView;

    invoke-virtual {v0, p1}, Lcom/veil/rear/CastGpuView;->lambda$onSurfaceCreated$7$com-veil-rear-CastGpuView(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method
