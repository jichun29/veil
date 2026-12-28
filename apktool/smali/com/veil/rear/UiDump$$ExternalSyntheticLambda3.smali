.class public final synthetic Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:J

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:F

.field public final synthetic f$6:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/String;ZJLjava/lang/String;FLjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$0:I

    iput-object p2, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$2:Z

    iput-wide p4, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$3:J

    iput-object p6, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    iput p7, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$5:F

    iput-object p8, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$6:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget v0, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$0:I

    iget-object v1, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$2:Z

    iget-wide v3, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$3:J

    iget-object v5, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    iget v6, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$5:F

    iget-object v7, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;->f$6:Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Lcom/veil/rear/UiDump;->lambda$prompts$2(ILjava/lang/String;ZJLjava/lang/String;FLjava/lang/String;)V

    return-void
.end method
