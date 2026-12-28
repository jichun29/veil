.class public final synthetic Lcom/veil/rear/CastGl$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/CastGl;

.field public final synthetic f$1:Landroid/graphics/SurfaceTexture;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/CastGl;Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda6;->f$0:Lcom/veil/rear/CastGl;

    iput-object p2, p0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda6;->f$1:Landroid/graphics/SurfaceTexture;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda6;->f$0:Lcom/veil/rear/CastGl;

    iget-object v1, p0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda6;->f$1:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, v1}, Lcom/veil/rear/CastGl;->lambda$created$6$com-veil-rear-CastGl(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method
