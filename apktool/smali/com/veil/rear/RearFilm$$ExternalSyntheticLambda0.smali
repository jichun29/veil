.class public final synthetic Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:I

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;IZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput p2, p0, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda0;->f$1:I

    iput-boolean p3, p0, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda0;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget v1, p0, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda0;->f$1:I

    iget-boolean v2, p0, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda0;->f$2:Z

    invoke-static {v0, v1, v2}, Lcom/veil/rear/RearFilm;->lambda$start$0(Landroid/content/Context;IZ)V

    return-void
.end method
