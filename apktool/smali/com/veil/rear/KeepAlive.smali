.class public final Lcom/veil/rear/KeepAlive;
.super Landroid/app/Service;
.source "KeepAlive.java"


# static fields
.field private static final HIDE:Ljava/lang/String; = "hideRecents"

.field private static final ON:Ljava/lang/String; = "keepAlive"

.field private static final RETRY_MS:J = 0xea60L

.field private static final TAG:Ljava/lang/String; = "VeilKeep"

.field private static final UNFROZEN:Ljava/lang/String; = "MILLET_NO_RESTRICT_APP"

.field private static final WANTED:Ljava/lang/String; = "castWanted"

.field static volatile quiet:Z

.field private static resuming:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private static allow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 105
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 106
    const-string v1, ""

    invoke-interface {v0, p3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 107
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v4, "set"

    const-string v7, "ignore"

    const-string v2, "cmd"

    const-string v3, "appops"

    move-object v6, p2

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 108
    invoke-static {p0, v1}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v1

    iget v1, v1, Lcom/veil/rear/Shizuku$Result;->code:I

    if-nez v1, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 109
    :cond_0
    const-string v1, "appops"

    const-string v2, "get"

    const-string v3, "cmd"

    filled-new-array {v3, v1, v2, p1, p2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v1

    iget-object v1, v1, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    const-string v2, "ignore"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 110
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 111
    const-string v3, "set"

    const-string v6, "allow"

    const-string v1, "cmd"

    const-string v2, "appops"

    move-object v4, p1

    move-object v5, p2

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object p0

    iget p0, p0, Lcom/veil/rear/Shizuku$Result;->code:I

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "VeilKeep"

    invoke-static {p1, p0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    return-void
.end method

.method static allow(Landroid/content/Context;Z)V
    .locals 6

    .line 47
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    const-string v1, "allow"

    goto :goto_0

    :cond_0
    const-string v1, "default"

    .line 48
    :goto_0
    if-eqz p1, :cond_1

    const-string v2, "+"

    goto :goto_1

    :cond_1
    const-string v2, "-"

    .line 50
    :goto_1
    if-eqz p1, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "; am set-standby-bucket "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " active"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    const-string v3, ""

    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dumpsys deviceidle whitelist "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "; for o in RUN_IN_BACKGROUND RUN_ANY_IN_BACKGROUND 10008; do cmd appops set "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " $o "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; done"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sh"

    const-string v2, "-c"

    filled-new-array {v1, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-static {p0, v0}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object p0

    .line 51
    iget v0, p0, Lcom/veil/rear/Shizuku$Result;->code:I

    iget-object p0, p0, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "allow "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "VeilKeep"

    invoke-static {p1, p0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    return-void
.end method

.method static applyHidden(Landroid/content/Context;)V
    .locals 4

    .line 152
    const-class v0, Landroid/app/ActivityManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {v0}, Landroid/app/ActivityManager;->getAppTasks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$AppTask;

    .line 154
    :try_start_0
    invoke-virtual {v1}, Landroid/app/ActivityManager$AppTask;->getTaskInfo()Landroid/app/ActivityManager$RecentTaskInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/app/ActivityManager$RecentTaskInfo;->baseActivity:Landroid/content/ComponentName;

    .line 155
    if-eqz v2, :cond_0

    const-class v3, Lcom/veil/rear/Screen;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->hidden(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/app/ActivityManager$AppTask;->setExcludeFromRecents(Z)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 156
    :cond_1
    goto :goto_1

    :catch_0
    move-exception v1

    const-string v2, "VeilKeep"

    const-string v3, "recents"

    invoke-static {v2, v3, v1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 157
    :goto_1
    goto :goto_0

    .line 158
    :cond_2
    return-void
.end method

.method static enabled(Landroid/content/Context;)Z
    .locals 2

    .line 21
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "keepAlive"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static hidden(Landroid/content/Context;)Z
    .locals 2

    .line 22
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "hideRecents"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$quiet$0(Landroid/content/Context;)V
    .locals 2

    .line 39
    const-wide/16 v0, 0x4b0

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 40
    invoke-static {}, Lcom/veil/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "quiet"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object p0

    iget-object p0, p0, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    sput-boolean p0, Lcom/veil/rear/KeepAlive;->quiet:Z

    .line 41
    :cond_0
    return-void
.end method

.method static synthetic lambda$resume$1(Landroid/content/Context;)V
    .locals 13

    .line 169
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x14

    if-ge v1, v2, :cond_2

    .line 170
    const-wide/16 v2, 0x1f4

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 171
    sget-object v2, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v2, :cond_0

    .line 182
    const-class v2, Lcom/veil/rear/KeepAlive;

    monitor-enter v2

    :try_start_1
    sput-boolean v0, Lcom/veil/rear/KeepAlive;->resuming:Z

    monitor-exit v2

    .line 171
    return-void

    .line 182
    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 172
    :cond_0
    const/4 v2, 0x6

    if-lt v1, v2, :cond_1

    :try_start_2
    invoke-static {p0}, Lcom/veil/rear/Shizuku;->connect(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/veil/rear/Shizuku;->granted()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 169
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 174
    :cond_2
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 175
    invoke-static {}, Lcom/veil/rear/Shizuku;->granted()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "resumedAt"

    const-wide/16 v5, 0x0

    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    sub-long v3, v1, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    const-wide/32 v5, 0xea60

    cmp-long v3, v3, v5

    if-ltz v3, :cond_4

    .line 176
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "castWanted"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_3

    goto/16 :goto_2

    .line 177
    :cond_3
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "resumedAt"

    invoke-interface {v3, v4, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 178
    const-string v2, "am"

    const-string v3, "start"

    const-string v4, "--display"

    const-string v5, "0"

    const-string v6, "-f"

    const-string v7, "0x10010000"

    const-string v8, "-n"

    .line 179
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-class v9, Lcom/veil/rear/Panel;

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, "/"

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "--ez"

    const-string v11, "quiet"

    const-string v12, "true"

    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v1

    .line 178
    invoke-static {p0, v1}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object p0

    .line 180
    const-string v1, "VeilKeep"

    iget v2, p0, Lcom/veil/rear/Shizuku$Result;->code:I

    iget-object p0, p0, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "resume "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 182
    const-class p0, Lcom/veil/rear/KeepAlive;

    monitor-enter p0

    :try_start_3
    sput-boolean v0, Lcom/veil/rear/KeepAlive;->resuming:Z

    monitor-exit p0

    goto :goto_3

    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :cond_4
    :goto_2
    const-class p0, Lcom/veil/rear/KeepAlive;

    monitor-enter p0

    :try_start_4
    sput-boolean v0, Lcom/veil/rear/KeepAlive;->resuming:Z

    monitor-exit p0

    .line 176
    return-void

    .line 182
    :catchall_2
    move-exception v0

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw v0

    :catchall_3
    move-exception p0

    const-class v1, Lcom/veil/rear/KeepAlive;

    monitor-enter v1

    :try_start_5
    sput-boolean v0, Lcom/veil/rear/KeepAlive;->resuming:Z

    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    throw p0

    :catchall_4
    move-exception p0

    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    throw p0

    .line 181
    :catch_0
    move-exception p0

    .line 182
    const-class p0, Lcom/veil/rear/KeepAlive;

    monitor-enter p0

    :try_start_7
    sput-boolean v0, Lcom/veil/rear/KeepAlive;->resuming:Z

    monitor-exit p0

    .line 183
    :goto_3
    return-void

    .line 182
    :catchall_5
    move-exception v0

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    throw v0
.end method

.method static declared-synchronized letOpen(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const-class v0, Lcom/veil/rear/KeepAlive;

    monitor-enter v0

    .line 101
    :try_start_0
    const-string v1, "10021"

    const-string v2, "popupApp"

    invoke-static {p0, p1, v1, v2}, Lcom/veil/rear/KeepAlive;->allow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    .line 101
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized letWork(Landroid/content/Context;Ljava/lang/String;)V
    .locals 8

    const-class v0, Lcom/veil/rear/KeepAlive;

    monitor-enter v0

    .line 70
    :try_start_0
    invoke-static {p0, p1}, Lcom/veil/rear/KeepAlive;->letOpen(Landroid/content/Context;Ljava/lang/String;)V

    .line 71
    const-string v1, "10008"

    const-string v2, "autostartApp"

    invoke-static {p0, p1, v1, v2}, Lcom/veil/rear/KeepAlive;->allow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 73
    const-string v2, "onlineApp"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 74
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "dumpsys"

    const-string v4, "deviceidle"

    const-string v5, "whitelist"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v3

    .line 75
    invoke-static {p0, v3}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v3

    iget v3, v3, Lcom/veil/rear/Shizuku$Result;->code:I

    if-nez v3, :cond_0

    .line 76
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "onlineApp"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 77
    const-string v2, ""

    .line 79
    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {p0, p1}, Lcom/veil/rear/KeepAlive;->online(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 80
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "onlineApp"

    invoke-interface {v2, v3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 81
    const-string v2, "dumpsys"

    const-string v3, "deviceidle"

    const-string v4, "whitelist"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "+"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    .line 83
    :cond_1
    const-string v2, "settings"

    const-string v3, "get"

    const-string v4, "system"

    const-string v5, "MILLET_NO_RESTRICT_APP"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v2

    .line 85
    iget v3, v2, Lcom/veil/rear/Shizuku$Result;->code:I

    if-nez v3, :cond_4

    iget-object v3, v2, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    iget-object v3, v2, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    const-string v4, "null"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 86
    const-string v3, "unfrozenApp"

    const-string v4, ""

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v2, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v3, ""

    :cond_2
    invoke-static {v4, v3, p1}, Lcom/veil/rear/AppList;->swap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 87
    iget-object v4, v2, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 88
    iget-object v4, v2, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    const-string v5, ""

    invoke-static {v4, v5, p1}, Lcom/veil/rear/AppList;->swap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v2, v2, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 89
    const-string v4, "settings"

    const-string v5, "put"

    const-string v6, "system"

    const-string v7, "MILLET_NO_RESTRICT_APP"

    filled-new-array {v4, v5, v6, v7, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v3

    iget v3, v3, Lcom/veil/rear/Shizuku$Result;->code:I

    if-nez v3, :cond_4

    .line 90
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "unfrozenApp"

    if-eqz v2, :cond_3

    const-string v2, ""

    goto :goto_0

    :cond_3
    move-object v2, p1

    :goto_0
    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 93
    :cond_4
    const-string v2, "VeilKeep"

    invoke-static {p0, p1}, Lcom/veil/rear/KeepAlive;->online(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    const-string v3, "unfrozenApp"

    const-string v4, ""

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "work "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " online "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " unfrozen "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    monitor-exit v0

    return-void

    .line 69
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static online(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 56
    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    invoke-virtual {p0, p1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static overlay(Landroid/content/Context;)V
    .locals 8

    .line 143
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 144
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 145
    const-string v5, "SYSTEM_ALERT_WINDOW"

    const-string v6, "allow"

    const-string v1, "cmd"

    const-string v2, "appops"

    const-string v3, "set"

    move-object v4, v0

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v1

    .line 146
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v6, "SYSTEM_ALERT_WINDOW"

    const-string v7, "allow"

    const-string v1, "cmd"

    const-string v2, "appops"

    const-string v3, "set"

    const-string v4, "--uid"

    move-object v5, v0

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v1

    .line 147
    :cond_1
    iget v0, v1, Lcom/veil/rear/Shizuku$Result;->code:I

    iget-object v1, v1, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "overlay "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", now "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "VeilKeep"

    invoke-static {v0, p0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    return-void
.end method

.method static permissions(Landroid/content/Context;)V
    .locals 4

    .line 133
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "permissionsGiven"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 134
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 135
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "for o in 10017 10020 10021 SYSTEM_ALERT_WINDOW; do cmd appops set "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " $o allow; done; appwidget grantbind --package "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " --user 0; echo OK:given"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sh"

    const-string v3, "-c"

    filled-new-array {v1, v3, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v0

    .line 137
    invoke-virtual {v0}, Lcom/veil/rear/Shizuku$Result;->ok()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v1, 0x1

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 138
    :cond_1
    iget p0, v0, Lcom/veil/rear/Shizuku$Result;->code:I

    iget-object v0, v0, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "permissions "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "VeilKeep"

    invoke-static {v0, p0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    return-void
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 20
    const-string v0, "published"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static quiet(Landroid/content/Context;)V
    .locals 2

    .line 36
    const/4 v0, 0x0

    sput-boolean v0, Lcom/veil/rear/KeepAlive;->quiet:Z

    .line 37
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 38
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/veil/rear/KeepAlive$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/veil/rear/KeepAlive$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;)V

    const-string p0, "quiet"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 41
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 42
    return-void
.end method

.method static declared-synchronized resume(Landroid/content/Context;)V
    .locals 4

    const-class v0, Lcom/veil/rear/KeepAlive;

    monitor-enter v0

    .line 163
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 164
    sget-boolean v1, Lcom/veil/rear/KeepAlive;->resuming:Z

    if-nez v1, :cond_1

    sget-object v1, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    if-nez v1, :cond_1

    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->enabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "castWanted"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 165
    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lcom/veil/rear/KeepAlive;->resuming:Z

    .line 166
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/veil/rear/KeepAlive$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/veil/rear/KeepAlive$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    const-string p0, "cast-resume"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 183
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 184
    monitor-exit v0

    return-void

    .line 164
    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    .line 162
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized shutPopup(Landroid/content/Context;)V
    .locals 10

    const-class v0, Lcom/veil/rear/KeepAlive;

    monitor-enter v0

    .line 119
    :try_start_0
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 120
    const-string v2, "popupApp"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 121
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    monitor-exit v0

    return-void

    .line 122
    :cond_0
    :try_start_1
    const-string v4, "cmd"

    const-string v5, "appops"

    const-string v6, "set"

    const-string v8, "10021"

    const-string v9, "ignore"

    move-object v7, v2

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object p0

    iget p0, p0, Lcom/veil/rear/Shizuku$Result;->code:I

    .line 123
    if-nez p0, :cond_1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "popupApp"

    invoke-interface {v1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 124
    :cond_1
    const-string v1, "VeilKeep"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "popup "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " taken back "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 125
    monitor-exit v0

    return-void

    .line 118
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static start(Landroid/content/Context;)V
    .locals 2

    .line 29
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 30
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/veil/rear/KeepAlive;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "VeilKeep"

    const-string v1, "start"

    invoke-static {v0, v1, p0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 32
    :goto_0
    return-void
.end method

.method static stop(Landroid/content/Context;)V
    .locals 2

    .line 43
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/veil/rear/KeepAlive;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    return-void
.end method

.method static wanted(Landroid/content/Context;Z)V
    .locals 1

    .line 24
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "castWanted"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static wanted(Landroid/content/Context;)Z
    .locals 2

    .line 26
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "castWanted"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 199
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 187
    const-string v0, "VeilKeep"

    const-string v1, "service ended"

    invoke-static {v0, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 189
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 194
    if-nez p1, :cond_0

    const-string p1, "restarted by the system"

    goto :goto_0

    :cond_0
    const-string p1, "start"

    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "service "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "VeilKeep"

    invoke-static {p2, p1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    sget-object p1, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    .line 196
    if-nez p1, :cond_1

    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->resume(Landroid/content/Context;)V

    .line 197
    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 1

    .line 191
    const-string p1, "VeilKeep"

    const-string v0, "task removed from the recents"

    invoke-static {p1, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
