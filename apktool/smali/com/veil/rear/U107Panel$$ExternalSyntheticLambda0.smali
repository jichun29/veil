.class public final synthetic Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/net/Uri;

.field public final synthetic f$3:Ljava/io/File;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;ILandroid/net/Uri;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda0;->f$0:Lcom/veil/rear/Panel;

    iput p2, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda0;->f$2:Landroid/net/Uri;

    iput-object p4, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    iput-object p5, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda0;->f$0:Lcom/veil/rear/Panel;

    iget v1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda0;->f$2:Landroid/net/Uri;

    iget-object v3, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    iget-object v4, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/veil/rear/Panel;->lambdaU107$onActivityResult$189$com-veil-rear-Panel(ILandroid/net/Uri;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method
