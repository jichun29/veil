.class final Lcom/veil/rear/VeilConfig;
.super Ljava/lang/Object;
.source "VeilConfig.java"


# static fields
.field static final DEFAULT_QQ_GROUP:Ljava/lang/String; = "1135269310"

.field static final DOWNLOAD_URL:Ljava/lang/String; = "https://pan.quark.cn/s/7f22cb88ab49"

.field private static final KEY_QQ:Ljava/lang/String; = "qq_group"

.field private static final PREFS:Ljava/lang/String; = "veil_support"

.field static final VERSION_URL:Ljava/lang/String; = "https://veil.jichun29.cc.cd/version.json"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static qqGroup(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 16
    const-string v0, "1135269310"

    if-nez p0, :cond_5

    return-object v0

    .line 18
    :cond_5
    :try_start_5
    const-string v1, "veil_support"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 19
    const-string v1, "qq_group"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 20
    if-nez p0, :cond_17

    const-string p0, ""

    goto :goto_1b

    :cond_17
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_1b} :catch_1c

    :goto_1b
    return-object p0

    .line 21
    :catch_1c
    move-exception p0

    .line 22
    return-object v0
.end method

.method static saveQqGroup(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 27
    if-eqz p0, :cond_38

    if-nez p1, :cond_5

    goto :goto_38

    .line 29
    :cond_5
    :try_start_5
    const-string v0, "[^0-9]"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 30
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_14

    return-void

    .line 31
    :cond_14
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xf

    if-le v0, v2, :cond_21

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 32
    :cond_21
    const-string v0, "veil_support"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "qq_group"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_34} :catch_35

    goto :goto_36

    .line 33
    :catch_35
    move-exception p0

    :goto_36
    nop

    .line 34
    return-void

    .line 27
    :cond_38
    :goto_38
    return-void
.end method
