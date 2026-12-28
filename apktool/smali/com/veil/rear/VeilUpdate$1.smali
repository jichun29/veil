.class Lcom/veil/rear/VeilUpdate$1;
.super Ljava/lang/Object;
.source "VeilUpdate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/VeilUpdate;->start(Landroid/app/Activity;ZLjava/util/concurrent/ExecutorService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$manual:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lcom/veil/rear/VeilUpdate$1;->val$manual:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 58
    :try_start_0
    invoke-static {}, Lcom/veil/rear/VeilUpdate;->-$$Nest$smfetch()Lorg/json/JSONObject;

    move-result-object v0

    .line 59
    const-string v1, "qq_group"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 60
    if-eqz v1, :cond_12

    .line 61
    iget-object v2, p0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    invoke-static {v2, v1}, Lcom/veil/rear/VeilConfig;->saveQqGroup(Landroid/content/Context;Ljava/lang/String;)V

    .line 64
    :cond_12
    iget-object v1, p0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 65
    iget-object v2, p0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 66
    invoke-virtual {v1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v6

    .line 67
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_29} :catch_97

    const-string v3, ""

    if-nez v2, :cond_2f

    move-object v10, v3

    goto :goto_32

    :cond_2f
    :try_start_2f
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    move-object v10, v1

    .line 69
    :goto_32
    const-string v1, "versionCode"

    const-wide/16 v4, 0x0

    invoke-virtual {v0, v1, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 70
    const-string v1, "versionName"

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 71
    const-string v1, "download_url"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 72
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_57

    const-string v1, "https://pan.quark.cn/s/7f22cb88ab49"

    goto :goto_5b

    :cond_57
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_5b
    move-object v11, v1

    .line 73
    const-string v1, "release_notes"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 74
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_72

    const-string v1, "notes"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 75
    :cond_72
    if-eqz v1, :cond_84

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7f

    goto :goto_84

    .line 76
    :cond_7f
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_86

    :cond_84
    :goto_84
    const-string v0, "\u4f18\u5316\u754c\u9762\u4e0e\u4f7f\u7528\u4f53\u9a8c\uff0c\u5efa\u8bae\u66f4\u65b0\u5230\u6700\u65b0\u7248\u672c\u3002"

    :goto_86
    move-object v8, v0

    .line 78
    invoke-static {}, Lcom/veil/rear/VeilUpdate;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/veil/rear/VeilUpdate$1$1;
    :try_end_8d
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_8d} :catch_97

    move-object v3, p0

    :try_start_8e
    invoke-direct/range {v2 .. v11}, Lcom/veil/rear/VeilUpdate$1$1;-><init>(Lcom/veil/rear/VeilUpdate$1;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_94} :catch_95

    .line 108
    goto :goto_a5

    .line 99
    :catch_95
    move-exception v0

    goto :goto_99

    :catch_97
    move-exception v0

    move-object v3, p0

    .line 100
    :goto_99
    invoke-static {}, Lcom/veil/rear/VeilUpdate;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/veil/rear/VeilUpdate$1$2;

    invoke-direct {v1, p0}, Lcom/veil/rear/VeilUpdate$1$2;-><init>(Lcom/veil/rear/VeilUpdate$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 109
    :goto_a5
    return-void
.end method
