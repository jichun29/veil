.class final Lcom/veil/rear/CastSaver;
.super Ljava/lang/Object;
.source "CastSaver.java"


# static fields
.field static final AUTO_STATIC:Ljava/lang/String; = "saverStatic"

.field private static final ENOUGH_PERCENT:I = 0x1e

.field static final HALF_RATE:Ljava/lang/String; = "saver30"

.field private static final IDLE_MS:J = 0x7530L

.field static final LOW:Ljava/lang/String; = "saverLow"

.field private static final LOW_PERCENT:I = 0x14

.field private static final REFRESH_EVERY_MS:J = 0x493e0L

.field private static final REFRESH_FOR_MS:J = 0x1f40L

.field static final REST:Ljava/lang/String; = "saverRest"


# instance fields
.field private final battery:Landroid/content/BroadcastReceiver;

.field private framesThen:J

.field lastWakeMs:J

.field private looks:I

.field private final main:Landroid/os/Handler;

.field private final panel:Lcom/veil/rear/Panel;

.field private final refresh:Ljava/lang/Runnable;

.field private final rest:Ljava/lang/Runnable;

.field private resting:Z

.field private final watch:Ljava/lang/Runnable;

.field private wokenAt:J


# direct methods
.method public static synthetic $r8$lambda$6XdOrOCRjaUnMh6YV9Q4m573jOQ(Lcom/veil/rear/CastSaver;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->refresh()V

    return-void
.end method

.method public static synthetic $r8$lambda$s7flwzFNhoYbcOXi-XKn7o-I_Ic(Lcom/veil/rear/CastSaver;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->rest()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetframesThen(Lcom/veil/rear/CastSaver;)J
    .locals 2

    iget-wide v0, p0, Lcom/veil/rear/CastSaver;->framesThen:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetlooks(Lcom/veil/rear/CastSaver;)I
    .locals 0

    iget p0, p0, Lcom/veil/rear/CastSaver;->looks:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/veil/rear/CastSaver;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpanel(Lcom/veil/rear/CastSaver;)Lcom/veil/rear/Panel;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwokenAt(Lcom/veil/rear/CastSaver;)J
    .locals 2

    iget-wide v0, p0, Lcom/veil/rear/CastSaver;->wokenAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fputlooks(Lcom/veil/rear/CastSaver;I)V
    .locals 0

    iput p1, p0, Lcom/veil/rear/CastSaver;->looks:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwokenAt(Lcom/veil/rear/CastSaver;J)V
    .locals 0

    iput-wide p1, p0, Lcom/veil/rear/CastSaver;->wokenAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mbattery(Lcom/veil/rear/CastSaver;Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/CastSaver;->battery(Landroid/content/Intent;)V

    return-void
.end method

.method constructor <init>(Lcom/veil/rear/Panel;)V
    .locals 3

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    .line 29
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/veil/rear/CastSaver;->lastWakeMs:J

    .line 31
    new-instance v0, Lcom/veil/rear/CastSaver$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/veil/rear/CastSaver$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/CastSaver;)V

    iput-object v0, p0, Lcom/veil/rear/CastSaver;->rest:Ljava/lang/Runnable;

    .line 32
    new-instance v0, Lcom/veil/rear/CastSaver$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/veil/rear/CastSaver$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/CastSaver;)V

    iput-object v0, p0, Lcom/veil/rear/CastSaver;->refresh:Ljava/lang/Runnable;

    .line 33
    new-instance v0, Lcom/veil/rear/CastSaver$1;

    invoke-direct {v0, p0}, Lcom/veil/rear/CastSaver$1;-><init>(Lcom/veil/rear/CastSaver;)V

    iput-object v0, p0, Lcom/veil/rear/CastSaver;->watch:Ljava/lang/Runnable;

    .line 55
    new-instance v0, Lcom/veil/rear/CastSaver$2;

    invoke-direct {v0, p0}, Lcom/veil/rear/CastSaver$2;-><init>(Lcom/veil/rear/CastSaver;)V

    iput-object v0, p0, Lcom/veil/rear/CastSaver;->battery:Landroid/content/BroadcastReceiver;

    .line 60
    iput-object p1, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    .line 61
    invoke-virtual {p1}, Lcom/veil/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/veil/rear/CastSaver;->battery:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 62
    return-void
.end method

.method private again()V
    .locals 4

    .line 126
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/CastSaver;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 127
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/CastSaver;->refresh:Ljava/lang/Runnable;

    const-wide/32 v2, 0x493e0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 128
    return-void
.end method

.method private await()V
    .locals 2

    .line 130
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/CastSaver;->resting:Z

    .line 131
    iput v0, p0, Lcom/veil/rear/CastSaver;->looks:I

    .line 132
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/veil/rear/CastSaver;->wokenAt:J

    .line 133
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->video:Lcom/veil/rear/CastPicture;

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->video:Lcom/veil/rear/CastPicture;

    invoke-virtual {v0}, Lcom/veil/rear/CastPicture;->frames()J

    move-result-wide v0

    :goto_0
    iput-wide v0, p0, Lcom/veil/rear/CastSaver;->framesThen:J

    .line 134
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/CastSaver;->watch:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 135
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/CastSaver;->watch:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 136
    return-void
.end method

.method private battery(Landroid/content/Intent;)V
    .locals 5

    .line 146
    const-string v0, "scale"

    const/16 v1, 0x64

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v2, "level"

    const/4 v3, -0x1

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 147
    if-ltz v2, :cond_5

    if-gtz v0, :cond_0

    goto :goto_2

    .line 148
    :cond_0
    mul-int/2addr v2, v1

    div-int/2addr v2, v0

    .line 149
    const-string v0, "plugged"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_0

    :cond_1
    move p1, v1

    .line 150
    :goto_0
    iget-object v3, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    iget-object v3, v3, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "saverStatic"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "saverLow"

    if-eqz v3, :cond_3

    .line 151
    if-nez p1, :cond_2

    const/16 p1, 0x1e

    if-ge v2, p1, :cond_2

    iget-object p1, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    iget-object p1, p1, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_4

    :cond_2
    iget-object p1, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1, v1, v2}, Lcom/veil/rear/Panel;->saveByMode(ZI)V

    goto :goto_1

    .line 152
    :cond_3
    if-nez p1, :cond_4

    const/16 p1, 0x14

    if-gt v2, p1, :cond_4

    iget-object p1, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    iget-object p1, p1, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1, v0, v2}, Lcom/veil/rear/Panel;->saveByMode(ZI)V

    .line 153
    :cond_4
    :goto_1
    return-void

    .line 147
    :cond_5
    :goto_2
    return-void
.end method

.method private on()Z
    .locals 3

    .line 72
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "saverRest"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private rearOff()Z
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->rearOn()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private refresh()V
    .locals 2

    .line 121
    iget-boolean v0, p0, Lcom/veil/rear/CastSaver;->resting:Z

    if-nez v0, :cond_0

    return-void

    .line 122
    :cond_0
    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->rearOff()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->atHome()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 123
    :cond_1
    const-wide/16 v0, 0x1f40

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/CastSaver;->wake(J)V

    .line 124
    return-void

    .line 122
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->again()V

    return-void
.end method

.method private rest()V
    .locals 2

    .line 111
    iget-boolean v0, p0, Lcom/veil/rear/CastSaver;->resting:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->castDraws()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->on()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->rearOn()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->atHome()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 113
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/CastSaver;->resting:Z

    .line 114
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/veil/rear/CastSaver;->wokenAt:J

    .line 115
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->endWatch()V

    .line 116
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/veil/rear/Panel;->drawCast(Z)V

    .line 117
    const-string v0, "VeilSaver"

    const-string v1, "resting"

    invoke-static {v0, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->again()V

    .line 119
    return-void

    .line 111
    :cond_2
    :goto_0
    return-void
.end method

.method private wake(J)V
    .locals 2

    .line 138
    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->await()V

    .line 139
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/veil/rear/Panel;->drawCast(Z)V

    .line 140
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 141
    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->on()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 142
    :cond_0
    return-void
.end method


# virtual methods
.method active()V
    .locals 4

    .line 76
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 77
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/CastSaver;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 78
    iget-boolean v0, p0, Lcom/veil/rear/CastSaver;->resting:Z

    const-wide/16 v1, 0x7530

    if-eqz v0, :cond_0

    invoke-direct {p0, v1, v2}, Lcom/veil/rear/CastSaver;->wake(J)V

    goto :goto_0

    .line 79
    :cond_0
    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->on()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->atHome()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/veil/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 80
    :cond_2
    :goto_0
    return-void
.end method

.method close()V
    .locals 2

    .line 64
    invoke-virtual {p0}, Lcom/veil/rear/CastSaver;->ended()V

    .line 65
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/veil/rear/CastSaver;->battery:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 66
    return-void
.end method

.method ended()V
    .locals 2

    .line 91
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/CastSaver;->resting:Z

    .line 92
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/veil/rear/CastSaver;->wokenAt:J

    .line 93
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 94
    return-void
.end method

.method fresh()Z
    .locals 4

    .line 71
    iget-boolean v0, p0, Lcom/veil/rear/CastSaver;->resting:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/veil/rear/CastSaver;->wokenAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method left()V
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->rest()V

    return-void
.end method

.method rearChanged(Z)V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->castDraws()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 104
    :cond_0
    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/veil/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->rest()V

    goto :goto_0

    .line 105
    :cond_1
    iget-boolean p1, p0, Lcom/veil/rear/CastSaver;->resting:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/veil/rear/CastSaver;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->atHome()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/veil/rear/CastSaver;->active()V

    .line 106
    :cond_2
    :goto_0
    return-void
.end method

.method restNow()V
    .locals 2

    .line 155
    iget-object v0, p0, Lcom/veil/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->rest()V

    return-void
.end method

.method resting()Z
    .locals 1

    .line 69
    iget-boolean v0, p0, Lcom/veil/rear/CastSaver;->resting:Z

    return v0
.end method

.method started()V
    .locals 0

    .line 86
    invoke-direct {p0}, Lcom/veil/rear/CastSaver;->await()V

    .line 87
    invoke-virtual {p0}, Lcom/veil/rear/CastSaver;->active()V

    .line 88
    return-void
.end method

.method touched()Z
    .locals 4

    .line 97
    iget-boolean v0, p0, Lcom/veil/rear/CastSaver;->resting:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/veil/rear/CastSaver;->wokenAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 98
    :goto_0
    invoke-virtual {p0}, Lcom/veil/rear/CastSaver;->active()V

    .line 99
    return v0
.end method
