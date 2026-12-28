.class public Lcom/veil/rear/BrandInstall;
.super Ljava/lang/Object;
.source "BrandInstall.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/BrandInstall$Click;
    }
.end annotation


# direct methods
.method static bridge synthetic -$$Nest$smopenMarket(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/veil/rear/BrandInstall;->openMarket(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static openMarket(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 39
    new-instance p1, Landroid/content/Intent;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "market://details?id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 40
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 41
    nop

    .line 43
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_25
    invoke-virtual {p1, v0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_31

    .line 44
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_2e} :catch_30

    .line 45
    move v2, v1

    goto :goto_31

    .line 47
    :catch_30
    move-exception v0

    :cond_31
    :goto_31
    nop

    .line 48
    if-nez v2, :cond_3a

    .line 50
    :try_start_34
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_37
    .catch Landroid/content/ActivityNotFoundException; {:try_start_34 .. :try_end_37} :catch_39
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_37} :catch_39

    .line 51
    nop

    .line 52
    goto :goto_3b

    :catch_39
    move-exception p1

    .line 54
    :cond_3a
    move v1, v2

    :goto_3b
    if-nez v1, :cond_53

    .line 55
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "https://sj.qq.com/appdetail/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/veil/rear/VeilUI;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 57
    :cond_53
    return-void
.end method

.method static prompt(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    .line 27
    if-nez p0, :cond_3

    return-void

    .line 28
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5f53\u524d\u663e\u793a\u300c\u672a\u5b89\u88c5\u8f66\u4f01APP\u300d\uff0c\u8868\u793a\u624b\u673a\u8fd8\u6ca1\u6709\u5b89\u88c5\u8fd9\u6b3e\u5b98\u65b9\u8f66\u63a7 App\u3002\n\nVeil \u5df2\u7ecf\u5185\u7f6e\u300c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u300d\u7684\u9002\u914d\u9884\u8bbe\uff08\u4e0d\u9700\u8981\u53e6\u5916\u4e0b\u8f7d\u63d2\u4ef6\uff09\uff0c\u4f46\u6295\u5c4f\u753b\u9762\u4e0e\u8f66\u8f86\u6570\u636e\u9700\u8981\u6765\u81ea\u5b98\u65b9 App \u672c\u4f53\u3002\u5b89\u88c5\u5b98\u65b9 App \u540e\uff0c\u767b\u5f55\u8d26\u53f7\u5e76\u7ed1\u5b9a\u8f66\u8f86\uff0c\u518d\u56de\u6765\u300c\u5207\u6362\u5e94\u7528\u300d\u5c31\u80fd\u4e00\u952e\u5207\u6362\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5b89\u88c5\u300c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u300d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/veil/rear/BrandInstall$1;

    invoke-direct {v5, p0, p1, p2}, Lcom/veil/rear/BrandInstall$1;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "\u53d6\u6d88"

    const/4 v9, 0x0

    const-string v4, "\u53bb\u5e94\u7528\u5546\u5e97\u4e0b\u8f7d"

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v9}, Lcom/veil/rear/VeilUI;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/app/Dialog;

    .line 36
    return-void
.end method
