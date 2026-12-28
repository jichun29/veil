.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Lcom/veil/rear/ShellDisplay;

.field public final synthetic f$10:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Z

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Ljava/lang/String;

.field public final synthetic f$8:Landroid/content/ComponentName;

.field public final synthetic f$9:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Lcom/veil/rear/ShellDisplay;Ljava/lang/String;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$1:Lcom/veil/rear/ShellDisplay;

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$3:I

    iput-object p5, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$4:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$5:Z

    iput-object p7, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$6:Ljava/lang/String;

    iput-object p8, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$7:Ljava/lang/String;

    iput-object p9, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$8:Landroid/content/ComponentName;

    iput-object p10, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$9:Ljava/lang/String;

    iput-object p11, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$10:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$1:Lcom/veil/rear/ShellDisplay;

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$3:I

    iget-object v4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$4:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$5:Z

    iget-object v6, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$6:Ljava/lang/String;

    iget-object v7, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$7:Ljava/lang/String;

    iget-object v8, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$8:Landroid/content/ComponentName;

    iget-object v9, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$9:Ljava/lang/String;

    iget-object v10, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda66;->f$10:Ljava/lang/String;

    invoke-virtual/range {v0 .. v10}, Lcom/veil/rear/Panel;->lambda$launch$174$com-veil-rear-Panel(Lcom/veil/rear/ShellDisplay;Ljava/lang/String;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
