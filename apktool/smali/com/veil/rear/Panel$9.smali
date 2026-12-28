.class Lcom/veil/rear/Panel$9;
.super Landroid/appwidget/AppWidgetHost;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/Panel;


# direct methods
.method constructor <init>(Lcom/veil/rear/Panel;Landroid/content/Context;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 2612
    iput-object p1, p0, Lcom/veil/rear/Panel$9;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p0, p2, p3}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method protected onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;
    .locals 0

    .line 2613
    new-instance p2, Lcom/veil/rear/SharedCard;

    invoke-direct {p2, p1}, Lcom/veil/rear/SharedCard;-><init>(Landroid/content/Context;)V

    return-object p2
.end method
