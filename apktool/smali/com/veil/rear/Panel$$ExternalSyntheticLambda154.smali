.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda154;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Landroid/appwidget/AppWidgetProviderInfo;

    invoke-static {p1}, Lcom/veil/rear/Panel;->lambda$pickRearWidget$127(Landroid/appwidget/AppWidgetProviderInfo;)I

    move-result p1

    return p1
.end method
