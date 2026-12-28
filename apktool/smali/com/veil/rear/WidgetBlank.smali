.class final Lcom/veil/rear/WidgetBlank;
.super Ljava/lang/Object;
.source "WidgetBlank.java"


# static fields
.field private static final AGAIN:J = 0x124f80L

.field private static final APART:J = 0xea60L

.field private static final AWAY:J = 0x7530L

.field private static final KEEP:J = 0xdbba0L

.field private static final WAIT:[J


# instance fields
.field private last:J

.field private next:J

.field private seen:J

.field private since:J

.field private tries:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    const/4 v0, 0x5

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lcom/veil/rear/WidgetBlank;->WAIT:[J

    return-void

    nop

    :array_0
    .array-data 8
        0xbb8
        0x3a98
        0xea60
        0x2bf20
        0x927c0
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method due(JZ)Z
    .locals 7

    .line 15
    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    if-nez p3, :cond_0

    iput-wide v1, p0, Lcom/veil/rear/WidgetBlank;->since:J

    return v0

    .line 17
    :cond_0
    iget-wide v3, p0, Lcom/veil/rear/WidgetBlank;->since:J

    cmp-long p3, v3, v1

    if-eqz p3, :cond_1

    iget-wide v3, p0, Lcom/veil/rear/WidgetBlank;->seen:J

    sub-long v3, p1, v3

    const-wide/16 v5, 0x7530

    cmp-long p3, v3, v5

    if-lez p3, :cond_3

    .line 18
    :cond_1
    iput-wide p1, p0, Lcom/veil/rear/WidgetBlank;->since:J

    .line 19
    iput v0, p0, Lcom/veil/rear/WidgetBlank;->tries:I

    .line 20
    sget-object p3, Lcom/veil/rear/WidgetBlank;->WAIT:[J

    aget-wide v3, p3, v0

    add-long/2addr v3, p1

    iget-wide v5, p0, Lcom/veil/rear/WidgetBlank;->last:J

    cmp-long p3, v5, v1

    if-nez p3, :cond_2

    goto :goto_0

    :cond_2
    iget-wide v1, p0, Lcom/veil/rear/WidgetBlank;->last:J

    const-wide/32 v5, 0xea60

    add-long/2addr v1, v5

    :goto_0
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/veil/rear/WidgetBlank;->next:J

    .line 22
    :cond_3
    iput-wide p1, p0, Lcom/veil/rear/WidgetBlank;->seen:J

    .line 23
    iget-wide v1, p0, Lcom/veil/rear/WidgetBlank;->next:J

    cmp-long p3, p1, v1

    if-gez p3, :cond_4

    return v0

    .line 24
    :cond_4
    iput-wide p1, p0, Lcom/veil/rear/WidgetBlank;->last:J

    .line 25
    iget p3, p0, Lcom/veil/rear/WidgetBlank;->tries:I

    const/4 v0, 0x1

    add-int/2addr p3, v0

    iput p3, p0, Lcom/veil/rear/WidgetBlank;->tries:I

    sget-object v1, Lcom/veil/rear/WidgetBlank;->WAIT:[J

    array-length v1, v1

    if-ge p3, v1, :cond_5

    sget-object p3, Lcom/veil/rear/WidgetBlank;->WAIT:[J

    iget v1, p0, Lcom/veil/rear/WidgetBlank;->tries:I

    aget-wide v1, p3, v1

    goto :goto_1

    :cond_5
    const-wide/32 v1, 0x124f80

    :goto_1
    add-long/2addr p1, v1

    iput-wide p1, p0, Lcom/veil/rear/WidgetBlank;->next:J

    .line 26
    return v0
.end method

.method keep(J)Z
    .locals 4

    .line 29
    iget-wide v0, p0, Lcom/veil/rear/WidgetBlank;->since:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/veil/rear/WidgetBlank;->since:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0xdbba0

    cmp-long p1, p1, v0

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
