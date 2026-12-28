.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Landroid/appwidget/AppWidgetManager;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/appwidget/AppWidgetProviderInfo;

.field public final synthetic f$4:Landroid/app/AlertDialog;

.field public final synthetic f$5:Lcom/veil/rear/CarWidgetControlView;

.field public final synthetic f$6:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Landroid/appwidget/AppWidgetManager;ILandroid/appwidget/AppWidgetProviderInfo;Landroid/app/AlertDialog;Lcom/veil/rear/CarWidgetControlView;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$1:Landroid/appwidget/AppWidgetManager;

    iput p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$2:I

    iput-object p4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$3:Landroid/appwidget/AppWidgetProviderInfo;

    iput-object p5, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$4:Landroid/app/AlertDialog;

    iput-object p6, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$5:Lcom/veil/rear/CarWidgetControlView;

    iput-object p7, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$6:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$1:Landroid/appwidget/AppWidgetManager;

    iget v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$2:I

    iget-object v3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$3:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$4:Landroid/app/AlertDialog;

    iget-object v5, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$5:Lcom/veil/rear/CarWidgetControlView;

    iget-object v6, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda102;->f$6:Landroid/widget/TextView;

    move-object v7, p1

    invoke-virtual/range {v0 .. v7}, Lcom/veil/rear/Panel;->lambda$openCarWidgetControls$153$com-veil-rear-Panel(Landroid/appwidget/AppWidgetManager;ILandroid/appwidget/AppWidgetProviderInfo;Landroid/app/AlertDialog;Lcom/veil/rear/CarWidgetControlView;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
