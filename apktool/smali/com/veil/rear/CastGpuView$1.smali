.class Lcom/veil/rear/CastGpuView$1;
.super Landroid/opengl/GLSurfaceView;
.source "CastGpuView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/CastGpuView;-><init>(Landroid/content/Context;IILcom/veil/rear/CastGl$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/CastGpuView;


# direct methods
.method constructor <init>(Lcom/veil/rear/CastGpuView;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 19
    iput-object p1, p0, Lcom/veil/rear/CastGpuView$1;->this$0:Lcom/veil/rear/CastGpuView;

    invoke-direct {p0, p2}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/veil/rear/CastGpuView$1;->this$0:Lcom/veil/rear/CastGpuView;

    invoke-static {v0}, Lcom/veil/rear/CastGpuView;->-$$Nest$fgetgl(Lcom/veil/rear/CastGpuView;)Lcom/veil/rear/CastGl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/veil/rear/CastGl;->end()V

    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onDetachedFromWindow()V

    return-void
.end method
