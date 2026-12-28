.class final Lcom/veil/rear/PresetStore;
.super Ljava/lang/Object;
.source "PresetStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/PresetStore$View;,
        Lcom/veil/rear/PresetStore$Preset;
    }
.end annotation


# static fields
.field static final DEFAULT_ACK:Ljava/lang/String; = "\u6211\u77e5\u9053\u4e86"

.field static final GALAXY:Ljava/lang/String; = "com.geelygalaxy.customer"

.field static final ID_LYNK:Ljava/lang/String; = "lynk"

.field static final KEY_ACTIVE:Ljava/lang/String; = "activePreset"

.field static final KEY_PRESETS:Ljava/lang/String; = "presets"

.field private static final TAG:Ljava/lang/String; = "PresetStore"

.field private static activeId:Ljava/lang/String;

.field private static boundPrefs:Landroid/content/SharedPreferences;

.field private static cache:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/veil/rear/PresetStore$Preset;",
            ">;"
        }
    .end annotation
.end field

.field private static final notes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final reference:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 417
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/veil/rear/PresetStore;->notes:Ljava/util/Map;

    .line 438
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/veil/rear/PresetStore;->reference:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized active(Landroid/content/Context;Landroid/content/SharedPreferences;)Lcom/veil/rear/PresetStore$Preset;
    .locals 1

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 273
    :try_start_0
    invoke-static {p0, p1}, Lcom/veil/rear/PresetStore;->ensure(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 274
    sget-object p0, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    invoke-static {p0}, Lcom/veil/rear/PresetStore;->find(Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;

    move-result-object p0

    .line 275
    if-eqz p0, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    sget-object p0, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/veil/rear/PresetStore$Preset;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :goto_1
    monitor-exit v0

    return-object p0

    .line 272
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized addApp(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 374
    :try_start_0
    invoke-static {p0, p1}, Lcom/veil/rear/PresetStore;->ensure(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 375
    invoke-static {p3, p4}, Lcom/veil/rear/PresetStore;->normalizeActivity(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 376
    const/4 p4, 0x0

    move v10, p4

    :goto_0
    sget-object v1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v10, v1, :cond_7

    .line 377
    sget-object v1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/veil/rear/PresetStore$Preset;

    .line 378
    iget-boolean v2, v1, Lcom/veil/rear/PresetStore$Preset;->builtIn:Z

    if-nez v2, :cond_6

    iget-object v2, v1, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_3

    .line 379
    :cond_0
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    :cond_1
    :goto_1
    goto :goto_2

    :cond_2
    iget-object v2, v1, Lcom/veil/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, v1, Lcom/veil/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    move v3, p4

    .line 380
    :goto_2
    if-nez v3, :cond_4

    goto :goto_3

    .line 381
    :cond_4
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_5

    iget-object p0, v1, Lcom/veil/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    .line 382
    new-instance p0, Lcom/veil/rear/PresetStore$Preset;

    iget-object v2, v1, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    iget-object v3, v1, Lcom/veil/rear/PresetStore$Preset;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    iget-object v6, v1, Lcom/veil/rear/PresetStore$Preset;->rules:Ljava/lang/String;

    iget-object v7, v1, Lcom/veil/rear/PresetStore$Preset;->acknowledge:Lorg/json/JSONArray;

    iget-object v9, v1, Lcom/veil/rear/PresetStore$Preset;->view:Lcom/veil/rear/PresetStore$View;

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v9}, Lcom/veil/rear/PresetStore$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;ZLcom/veil/rear/PresetStore$View;)V

    .line 383
    sget-object p2, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {p2, v10, p0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-object v1, p0

    .line 385
    :cond_5
    iget-object p0, v1, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    sput-object p0, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    .line 386
    invoke-static {p1}, Lcom/veil/rear/PresetStore;->save(Landroid/content/SharedPreferences;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 387
    monitor-exit v0

    return-object v1

    .line 376
    :cond_6
    :goto_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 389
    :cond_7
    if-nez p2, :cond_8

    :try_start_1
    const-string p2, ""

    goto :goto_4

    :cond_8
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 390
    :goto_4
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static {p0, p3}, Lcom/veil/rear/PresetStore;->appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    move-object v3, p0

    goto :goto_5

    :cond_9
    move-object v3, p2

    .line 391
    :goto_5
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p2, 0x28

    if-gt p0, p2, :cond_c

    const-string p0, ".*[\\p{Cntrl}|].*"

    invoke-virtual {v3, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_c

    .line 392
    const-string p0, "[^a-zA-Z0-9_-]"

    const-string p2, "_"

    invoke-virtual {p3, p0, p2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "app-"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 393
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v1, 0x22

    if-le p2, v1, :cond_a

    invoke-virtual {p0, p4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 394
    :cond_a
    invoke-static {p0}, Lcom/veil/rear/PresetStore;->uniqueId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 395
    new-instance p2, Lcom/veil/rear/PresetStore$Preset;

    const/4 p4, 0x0

    invoke-static {p4, p3}, Lcom/veil/rear/PresetStore;->listed(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 396
    const-string p4, "com.lynkco.customer"

    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_b

    invoke-static {p3}, Lcom/veil/rear/PresetStore;->defaultAck(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p4

    goto :goto_6

    :cond_b
    new-instance p4, Lorg/json/JSONArray;

    invoke-direct {p4}, Lorg/json/JSONArray;-><init>()V

    :goto_6
    move-object v7, p4

    const/4 v8, 0x0

    move-object v1, p2

    move-object v2, p0

    move-object v4, p3

    invoke-direct/range {v1 .. v8}, Lcom/veil/rear/PresetStore$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;Z)V

    .line 397
    sget-object p3, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 398
    sput-object p0, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    .line 399
    invoke-static {p1}, Lcom/veil/rear/PresetStore;->save(Landroid/content/SharedPreferences;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 400
    monitor-exit v0

    return-object p2

    .line 391
    :cond_c
    :try_start_2
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "\u9884\u8bbe\u540d\u79f0\u65e0\u6548"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 373
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized all(Landroid/content/Context;Landroid/content/SharedPreferences;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/SharedPreferences;",
            ")",
            "Ljava/util/List<",
            "Lcom/veil/rear/PresetStore$Preset;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 256
    :try_start_0
    invoke-static {p0, p1}, Lcom/veil/rear/PresetStore;->ensure(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 257
    new-instance p0, Ljava/util/ArrayList;

    sget-object p1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 255
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 163
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 164
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 165
    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 166
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 167
    return-object p1
.end method

.method static declared-synchronized apps(Landroid/content/Context;Landroid/content/SharedPreferences;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/SharedPreferences;",
            ")",
            "Ljava/util/List<",
            "Lcom/veil/rear/PresetStore$Preset;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 262
    :try_start_0
    invoke-static {p0, p1}, Lcom/veil/rear/PresetStore;->ensure(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 263
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 264
    sget-object v1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/veil/rear/PresetStore$Preset;

    .line 265
    iget-object v3, v2, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/veil/rear/PresetStore$Preset;

    .line 266
    if-eqz v3, :cond_0

    iget-object v4, v2, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    sget-object v5, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v3, v3, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    sget-object v4, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    .line 267
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, v2, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    iget-object v4, v2, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "lastPreset:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    invoke-interface {p1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    iget-object v3, v2, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-interface {p0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    :cond_1
    goto :goto_0

    .line 269
    :cond_2
    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p1

    .line 261
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static checkName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 406
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 407
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 408
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x28

    if-gt v0, v1, :cond_1

    const-string v0, ".*[\\p{Cntrl}|].*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 409
    return-object p0

    .line 408
    :cond_1
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "\u9884\u8bbe\u540d\u79f0\u65e0\u6548"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 407
    :cond_2
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "\u8bf7\u586b\u5199\u9884\u8bbe\u540d\u79f0"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static defaultAck(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 2

    .line 129
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 130
    const-string v1, "com.lynkco.customer"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "\u6211\u77e5\u9053\u4e86"

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 131
    :cond_0
    return-object v0
.end method

.method static declared-synchronized delete(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)Z
    .locals 2

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 476
    :try_start_0
    invoke-static {p0, p1}, Lcom/veil/rear/PresetStore;->ensure(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 477
    invoke-static {p2}, Lcom/veil/rear/PresetStore;->find(Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;

    move-result-object p0

    .line 478
    if-eqz p0, :cond_1

    iget-boolean p2, p0, Lcom/veil/rear/PresetStore$Preset;->builtIn:Z

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    sget-object v1, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 479
    :cond_0
    sget-object p2, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {p2, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 480
    invoke-static {p1}, Lcom/veil/rear/PresetStore;->save(Landroid/content/SharedPreferences;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 481
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 478
    :cond_1
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 475
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static declared-synchronized ensure(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .locals 3

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 217
    :try_start_0
    sget-object v1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/veil/rear/PresetStore;->boundPrefs:Landroid/content/SharedPreferences;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v1, p1, :cond_0

    monitor-exit v0

    return-void

    .line 218
    :cond_0
    :try_start_1
    sput-object p1, Lcom/veil/rear/PresetStore;->boundPrefs:Landroid/content/SharedPreferences;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 222
    :try_start_2
    const-string v1, "presets.json"

    invoke-static {p0, v1}, Lcom/veil/rear/PresetStore;->readAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 223
    invoke-static {p0}, Lcom/veil/rear/PublishedPresets;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 224
    invoke-static {p0}, Lcom/veil/rear/PresetStore;->reference(Ljava/lang/String;)V

    .line 225
    sget-object v2, Lcom/veil/rear/PresetStore;->notes:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 226
    invoke-static {p0}, Lcom/veil/rear/PresetStore;->notes(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 227
    nop

    .line 230
    :try_start_3
    const-string v2, "catalog"

    invoke-interface {p1, v2, p0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 231
    invoke-static {p0}, Lcom/veil/rear/PublishedPresets;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    sput-object v2, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    .line 232
    invoke-static {p0}, Lcom/veil/rear/PresetStore;->notes(Ljava/lang/String;)V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 234
    :catch_0
    move-exception p0

    :try_start_4
    sput-object v1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    :goto_0
    nop

    .line 250
    const-string p0, "activePreset"

    const-string v1, "lynk"

    invoke-interface {p1, p0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    .line 251
    sget-object p0, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    invoke-static {p0}, Lcom/veil/rear/PresetStore;->find(Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;

    move-result-object p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/veil/rear/PresetStore$Preset;

    iget-object p0, p0, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    sput-object p0, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    .line 252
    :cond_1
    invoke-static {p1}, Lcom/veil/rear/PresetStore;->save(Landroid/content/SharedPreferences;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 253
    monitor-exit v0

    return-void

    .line 227
    :catch_1
    move-exception p0

    :try_start_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "\u5185\u7f6e\u9884\u8bbe\u65e0\u6548"

    invoke-direct {p1, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 216
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static export(Lcom/veil/rear/PresetStore$Preset;)Lorg/json/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 486
    invoke-virtual {p0}, Lcom/veil/rear/PresetStore$Preset;->toJson()Lorg/json/JSONObject;

    move-result-object p0

    .line 487
    const-string v0, "id"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 488
    const-string v0, "builtIn"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 489
    return-object p0
.end method

.method private static find(Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;
    .locals 4

    .line 144
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 145
    :cond_0
    sget-object v1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/veil/rear/PresetStore$Preset;

    iget-object v3, v2, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    .line 146
    :cond_2
    return-object v0
.end method

.method private static findIndex(Ljava/lang/String;)I
    .locals 2

    .line 150
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/veil/rear/PresetStore$Preset;

    iget-object v1, v1, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 151
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static fromJson(Lorg/json/JSONObject;)Lcom/veil/rear/PresetStore$Preset;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 116
    const-string v0, "id"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "name"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "package"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 117
    const-string v0, "activity"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 118
    const-string v0, "rules"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 119
    invoke-static {v0, v4}, Lcom/veil/rear/PresetStore;->listed(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 120
    const-string v0, "acknowledge"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 121
    if-nez v0, :cond_0

    invoke-static {v4}, Lcom/veil/rear/PresetStore;->defaultAck(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    :cond_0
    move-object v7, v0

    .line 122
    nop

    .line 123
    :try_start_0
    const-string v0, "view"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/PresetStore$View;->parse(Lorg/json/JSONObject;)Lcom/veil/rear/PresetStore$View;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 124
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "PresetStore"

    const-string v8, "preset view"

    invoke-static {v1, v8, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    :goto_0
    move-object v9, v0

    .line 125
    new-instance v0, Lcom/veil/rear/PresetStore$Preset;

    const-string v1, "builtIn"

    const/4 v8, 0x0

    invoke-virtual {p0, v1, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/veil/rear/PresetStore$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;ZLcom/veil/rear/PresetStore$View;)V

    return-object v0
.end method

.method static declared-synchronized importJson(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 331
    :try_start_0
    invoke-static {p0, p1}, Lcom/veil/rear/PresetStore;->ensure(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 332
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 335
    const-string p2, "package"

    const-string v2, ""

    invoke-virtual {v1, p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 336
    const-string p2, "activity"

    const-string v2, ""

    invoke-virtual {v1, p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 337
    const-string v2, "name"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 338
    invoke-static {v1, v5}, Lcom/veil/rear/PresetStore;->parseAcknowledge(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 339
    const-string v3, "rules"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "rules"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "rules"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 340
    :cond_0
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "rules \u5fc5\u987b\u662f\u5bf9\u8c61"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 341
    :cond_1
    :goto_0
    const-string v3, "rules"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3, v5}, Lcom/veil/rear/PresetStore;->listed(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 342
    const-string v3, "[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)+"

    invoke-virtual {v5, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 344
    invoke-static {v5, p2}, Lcom/veil/rear/PresetStore;->normalizeActivity(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 345
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 346
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p0, v5}, Lcom/veil/rear/PresetStore;->appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    move-object v4, p0

    goto :goto_1

    :cond_2
    move-object v4, p2

    .line 347
    :goto_1
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p2, 0x28

    if-gt p0, p2, :cond_a

    const-string p0, ".*[\\p{Cntrl}|].*"

    invoke-virtual {v4, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_a

    .line 350
    const-string p0, "id"

    const-string p2, ""

    invoke-virtual {v1, p0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 351
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    const-string p2, "[a-z0-9_-]{1,40}"

    invoke-virtual {p0, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_2

    .line 352
    :cond_3
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "\u9884\u8bbe id \u65e0\u6548"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 353
    :cond_4
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/32 v9, 0x5f5e100

    rem-long/2addr v2, v9

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "p-"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/PresetStore;->uniqueId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 354
    :cond_5
    nop

    .line 355
    const-string p2, "view"

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    const-string p2, "view"

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_7

    .line 356
    const-string p2, "view"

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 357
    const-string p2, "view"

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p2}, Lcom/veil/rear/PresetStore$View;->parse(Lorg/json/JSONObject;)Lcom/veil/rear/PresetStore$View;

    move-result-object p2

    move-object v10, p2

    goto :goto_3

    .line 356
    :cond_6
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "view \u5fc5\u987b\u662f\u5bf9\u8c61"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 359
    :cond_7
    const/4 p2, 0x0

    move-object v10, p2

    :goto_3
    new-instance p2, Lcom/veil/rear/PresetStore$Preset;

    const/4 v9, 0x0

    move-object v2, p2

    move-object v3, p0

    invoke-direct/range {v2 .. v10}, Lcom/veil/rear/PresetStore$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;ZLcom/veil/rear/PresetStore$View;)V

    .line 360
    invoke-static {p0}, Lcom/veil/rear/PresetStore;->findIndex(Ljava/lang/String;)I

    move-result p0

    .line 361
    if-ltz p0, :cond_9

    .line 362
    sget-object v1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/veil/rear/PresetStore$Preset;

    iget-boolean v1, v1, Lcom/veil/rear/PresetStore$Preset;->builtIn:Z

    if-nez v1, :cond_8

    .line 363
    sget-object v1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {v1, p0, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 362
    :cond_8
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "\u4e0d\u80fd\u8986\u76d6\u5185\u7f6e\u9884\u8bbe"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 365
    :cond_9
    sget-object p0, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 367
    :goto_4
    iget-object p0, p2, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    sput-object p0, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    .line 368
    invoke-static {p1}, Lcom/veil/rear/PresetStore;->save(Landroid/content/SharedPreferences;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 369
    monitor-exit v0

    return-object p2

    .line 348
    :cond_a
    :try_start_1
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "\u9884\u8bbe\u540d\u79f0\u65e0\u6548"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 343
    :cond_b
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "\u5305\u540d\u65e0\u6548"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 330
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static listed(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 185
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/veil/rear/PresetStore;->reference:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    .line 186
    :goto_0
    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method static normalizeActivity(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 289
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 290
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 292
    :cond_1
    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 293
    if-ltz v0, :cond_3

    .line 294
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 295
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 296
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 297
    goto :goto_1

    .line 295
    :cond_2
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "Activity \u4e0d\u5c5e\u4e8e\u8be5\u5305\u540d"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 298
    :cond_3
    nop

    .line 300
    :goto_1
    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 301
    :cond_4
    const/16 v1, 0x2e

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 303
    :cond_5
    :goto_2
    const-string v0, "[A-Za-z_$][A-Za-z0-9_$]*(\\.[A-Za-z_$][A-Za-z0-9_$]*)*"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 305
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 304
    :cond_6
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "Activity \u65e0\u6548"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static declared-synchronized note(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 431
    :try_start_0
    sget-object v1, Lcom/veil/rear/PresetStore;->notes:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 432
    if-nez p0, :cond_0

    const-string p0, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-object p0

    .line 430
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static notes(Ljava/lang/String;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 420
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "items"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 421
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 422
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "preset"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 423
    const-string v3, "staticNote"

    const-string v4, "phoneNote"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    move v4, v0

    :goto_1
    const/4 v5, 0x2

    if-ge v4, v5, :cond_2

    aget-object v5, v3, v4

    .line 424
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_2

    .line 425
    :cond_0
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "\\p{Cntrl}+"

    const-string v8, " "

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 426
    sget-object v7, Lcom/veil/rear/PresetStore;->notes:Ljava/util/Map;

    const-string v9, "package"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0x3c

    if-le v8, v9, :cond_1

    invoke-virtual {v6, v0, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    :cond_1
    invoke-interface {v7, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 421
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 429
    :cond_3
    return-void
.end method

.method static parseAcknowledge(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 309
    const-string v0, "acknowledge"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 310
    :cond_0
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 311
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 312
    instance-of v0, p0, Ljava/lang/String;

    const-string v1, "acknowledge \u5fc5\u987b\u662f\u5b57\u7b26\u4e32\u6570\u7ec4"

    if-eqz v0, :cond_1

    invoke-virtual {p1, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 313
    :cond_1
    instance-of p1, p0, Lorg/json/JSONArray;

    if-eqz p1, :cond_7

    move-object p1, p0

    check-cast p1, Lorg/json/JSONArray;

    .line 315
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p0

    const/16 v0, 0x8

    if-gt p0, v0, :cond_6

    .line 316
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 317
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 318
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 319
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 320
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_4

    .line 321
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 322
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x18

    if-gt v4, v5, :cond_3

    const-string v4, ".*[\\p{Cntrl}|].*"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 324
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 318
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 323
    :cond_3
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "\u81ea\u52a8\u70b9\u51fb\u63d0\u793a\u6587\u5b57\u65e0\u6548"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 320
    :cond_4
    new-instance p0, Lorg/json/JSONException;

    invoke-direct {p0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 326
    :cond_5
    return-object p0

    .line 315
    :cond_6
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "acknowledge \u6700\u591a 8 \u9879"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 314
    :cond_7
    new-instance p0, Lorg/json/JSONException;

    invoke-direct {p0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 309
    :cond_8
    :goto_2
    invoke-static {p1}, Lcom/veil/rear/PresetStore;->defaultAck(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method static phoneNote(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 435
    const-string v0, "phoneNote"

    invoke-static {v0, p0}, Lcom/veil/rear/PresetStore;->note(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized publish(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/veil/rear/PresetStore$Preset;",
            ">;)Z"
        }
    .end annotation

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 204
    :try_start_0
    sget-object v1, Lcom/veil/rear/PresetStore;->boundPrefs:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    if-ne p0, v1, :cond_4

    const-string v1, "catalog"

    const/4 v3, 0x0

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 205
    :cond_0
    sget-object v1, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    invoke-static {v1}, Lcom/veil/rear/PresetStore;->find(Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;

    move-result-object v1

    .line 206
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "catalog"

    invoke-interface {p0, v3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 207
    sput-object p2, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    :try_start_1
    invoke-static {p1}, Lcom/veil/rear/PresetStore;->notes(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    const-string p2, "PresetStore"

    const-string v3, "notes"

    invoke-static {p2, v3, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 209
    :goto_0
    sget-object p1, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    invoke-static {p1}, Lcom/veil/rear/PresetStore;->find(Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;

    move-result-object p1

    if-nez p1, :cond_1

    sget-object p1, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/veil/rear/PresetStore$Preset;

    iget-object p1, p1, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    sput-object p1, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    .line 210
    :cond_1
    const-string p1, "activePreset"

    sget-object p2, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 211
    sget-object p0, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    invoke-static {p0}, Lcom/veil/rear/PresetStore;->find(Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;

    move-result-object p0

    .line 212
    if-eqz v1, :cond_2

    iget-object p1, v1, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    iget-object p2, p0, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, v1, Lcom/veil/rear/PresetStore$Preset;->name:Ljava/lang/String;

    iget-object p2, p0, Lcom/veil/rear/PresetStore$Preset;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, v1, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    iget-object p2, p0, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, v1, Lcom/veil/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    iget-object p2, p0, Lcom/veil/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    .line 213
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, v1, Lcom/veil/rear/PresetStore$Preset;->view:Lcom/veil/rear/PresetStore$View;

    iget-object p0, p0, Lcom/veil/rear/PresetStore$Preset;->view:Lcom/veil/rear/PresetStore$View;

    invoke-virtual {p1, p0}, Lcom/veil/rear/PresetStore$View;->same(Lcom/veil/rear/PresetStore$View;)Z

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez p0, :cond_3

    :cond_2
    const/4 v2, 0x1

    .line 212
    :cond_3
    monitor-exit v0

    return v2

    .line 204
    :cond_4
    :goto_1
    monitor-exit v0

    return v2

    .line 203
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static readAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 135
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 136
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 137
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 138
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 139
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 139
    :cond_1
    return-object p1

    .line 135
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method

.method private static reference(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 440
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "items"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 441
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 442
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "preset"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "rules"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 443
    sget-object v2, Lcom/veil/rear/PresetStore;->reference:Ljava/util/Map;

    const-string v3, "package"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 441
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 445
    :cond_0
    return-void
.end method

.method private static save(Landroid/content/SharedPreferences;)V
    .locals 2

    .line 172
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "activePreset"

    sget-object v1, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 173
    return-void
.end method

.method static declared-synchronized saveAs(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Lcom/veil/rear/PresetStore$View;)Lcom/veil/rear/PresetStore$Preset;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 465
    :try_start_0
    invoke-static {p0, p1}, Lcom/veil/rear/PresetStore;->active(Landroid/content/Context;Landroid/content/SharedPreferences;)Lcom/veil/rear/PresetStore$Preset;

    move-result-object p0

    .line 466
    new-instance v10, Lcom/veil/rear/PresetStore$Preset;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/32 v3, 0x5f5e100

    rem-long/2addr v1, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "p-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/veil/rear/PresetStore;->uniqueId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2}, Lcom/veil/rear/PresetStore;->checkName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    iget-object v5, p0, Lcom/veil/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    iget-object v6, p0, Lcom/veil/rear/PresetStore$Preset;->rules:Ljava/lang/String;

    iget-object v7, p0, Lcom/veil/rear/PresetStore$Preset;->acknowledge:Lorg/json/JSONArray;

    const/4 v8, 0x0

    move-object v1, v10

    move-object v9, p3

    invoke-direct/range {v1 .. v9}, Lcom/veil/rear/PresetStore$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;ZLcom/veil/rear/PresetStore$View;)V

    .line 468
    sget-object p0, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {p0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 469
    iget-object p0, v10, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    sput-object p0, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    .line 470
    invoke-static {p1}, Lcom/veil/rear/PresetStore;->save(Landroid/content/SharedPreferences;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 471
    monitor-exit v0

    return-object v10

    .line 464
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized saveView(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Lcom/veil/rear/PresetStore$View;)Lcom/veil/rear/PresetStore$Preset;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 452
    :try_start_0
    invoke-static {p0, p1}, Lcom/veil/rear/PresetStore;->ensure(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 453
    invoke-static {p2}, Lcom/veil/rear/PresetStore;->findIndex(Ljava/lang/String;)I

    move-result p0

    .line 454
    if-ltz p0, :cond_1

    .line 455
    sget-object p2, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {p2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/veil/rear/PresetStore$Preset;

    .line 456
    new-instance v10, Lcom/veil/rear/PresetStore$Preset;

    iget-object v2, p2, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    if-nez p3, :cond_0

    iget-object p3, p2, Lcom/veil/rear/PresetStore$Preset;->name:Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-static {p3}, Lcom/veil/rear/PresetStore;->checkName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :goto_0
    move-object v3, p3

    iget-object v4, p2, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    iget-object v5, p2, Lcom/veil/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    iget-object v6, p2, Lcom/veil/rear/PresetStore$Preset;->rules:Ljava/lang/String;

    iget-object v7, p2, Lcom/veil/rear/PresetStore$Preset;->acknowledge:Lorg/json/JSONArray;

    iget-boolean v8, p2, Lcom/veil/rear/PresetStore$Preset;->builtIn:Z

    move-object v1, v10

    move-object v9, p4

    invoke-direct/range {v1 .. v9}, Lcom/veil/rear/PresetStore$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;ZLcom/veil/rear/PresetStore$View;)V

    .line 458
    sget-object p2, Lcom/veil/rear/PresetStore;->cache:Ljava/util/List;

    invoke-interface {p2, p0, v10}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 459
    invoke-static {p1}, Lcom/veil/rear/PresetStore;->save(Landroid/content/SharedPreferences;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 460
    monitor-exit v0

    return-object v10

    .line 454
    :cond_1
    :try_start_1
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "\u627e\u4e0d\u5230\u9884\u8bbe"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 451
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized select(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;
    .locals 4

    const-class v0, Lcom/veil/rear/PresetStore;

    monitor-enter v0

    .line 279
    :try_start_0
    invoke-static {p0, p1}, Lcom/veil/rear/PresetStore;->ensure(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 280
    invoke-static {p2}, Lcom/veil/rear/PresetStore;->find(Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;

    move-result-object p2

    .line 281
    if-nez p2, :cond_0

    invoke-static {p0, p1}, Lcom/veil/rear/PresetStore;->active(Landroid/content/Context;Landroid/content/SharedPreferences;)Lcom/veil/rear/PresetStore$Preset;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 282
    :cond_0
    :try_start_1
    iget-object p0, p2, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    sput-object p0, Lcom/veil/rear/PresetStore;->activeId:Ljava/lang/String;

    .line 283
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    iget-object v1, p2, Lcom/veil/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "lastPreset:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p2, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 284
    invoke-static {p1}, Lcom/veil/rear/PresetStore;->save(Landroid/content/SharedPreferences;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 285
    monitor-exit v0

    return-object p2

    .line 278
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static staticNote(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 434
    const-string v0, "staticNote"

    invoke-static {v0, p0}, Lcom/veil/rear/PresetStore;->note(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static uniqueId(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 155
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string p0, "p"

    .line 156
    :cond_1
    nop

    .line 157
    const/4 v0, 0x2

    move-object v1, p0

    :goto_0
    invoke-static {v1}, Lcom/veil/rear/PresetStore;->find(Ljava/lang/String;)Lcom/veil/rear/PresetStore$Preset;

    move-result-object v2

    if-eqz v2, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 158
    :cond_2
    return-object v1
.end method
