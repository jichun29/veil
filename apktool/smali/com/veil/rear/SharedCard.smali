.class final Lcom/veil/rear/SharedCard;
.super Landroid/appwidget/AppWidgetHostView;
.source "SharedCard.java"


# static fields
.field private static final SHOWN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/veil/rear/SharedCard;",
            ">;"
        }
    .end annotation
.end field

.field private static passing:Z


# instance fields
.field filled:Z

.field onContent:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/veil/rear/SharedCard;->SHOWN:Ljava/util/List;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Landroid/appwidget/AppWidgetHostView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    .line 37
    invoke-super {p0}, Landroid/appwidget/AppWidgetHostView;->onAttachedToWindow()V

    .line 38
    sget-object v0, Lcom/veil/rear/SharedCard;->SHOWN:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/veil/rear/SharedCard;->SHOWN:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 39
    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 42
    sget-object v0, Lcom/veil/rear/SharedCard;->SHOWN:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 43
    invoke-super {p0}, Landroid/appwidget/AppWidgetHostView;->onDetachedFromWindow()V

    .line 44
    return-void
.end method

.method public updateAppWidget(Landroid/widget/RemoteViews;)V
    .locals 5

    .line 24
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHostView;->updateAppWidget(Landroid/widget/RemoteViews;)V

    .line 25
    if-nez p1, :cond_0

    return-void

    .line 26
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/SharedCard;->filled:Z

    .line 27
    iget-object v1, p0, Lcom/veil/rear/SharedCard;->onContent:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/veil/rear/SharedCard;->onContent:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 28
    :cond_1
    sget-boolean v1, Lcom/veil/rear/SharedCard;->passing:Z

    if-eqz v1, :cond_2

    return-void

    .line 29
    :cond_2
    sput-boolean v0, Lcom/veil/rear/SharedCard;->passing:Z

    .line 31
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Lcom/veil/rear/SharedCard;->SHOWN:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/veil/rear/SharedCard;

    .line 32
    if-eq v2, p0, :cond_3

    invoke-virtual {v2}, Lcom/veil/rear/SharedCard;->getAppWidgetId()I

    move-result v3

    invoke-virtual {p0}, Lcom/veil/rear/SharedCard;->getAppWidgetId()I

    move-result v4

    if-ne v3, v4, :cond_3

    invoke-virtual {v2, p1}, Lcom/veil/rear/SharedCard;->updateAppWidget(Landroid/widget/RemoteViews;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 33
    :cond_4
    sput-boolean v0, Lcom/veil/rear/SharedCard;->passing:Z

    .line 34
    return-void

    .line 33
    :catchall_0
    move-exception p1

    sput-boolean v0, Lcom/veil/rear/SharedCard;->passing:Z

    throw p1
.end method
