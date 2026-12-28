.class final Lcom/veil/rear/CarWidgetReadings;
.super Ljava/lang/Object;
.source "CarWidgetReadings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/CarWidgetReadings$Fields;
    }
.end annotation


# static fields
.field private static final FACTS:[[Ljava/lang/String;

.field private static final NUMBER:Ljava/util/regex/Pattern;

.field private static final PERCENT:Ljava/util/regex/Pattern;

.field private static final RANGE:Ljava/util/regex/Pattern;

.field private static final RANGES:[Ljava/lang/String;

.field private static final TOTAL:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 9
    const-string v0, "([0-9]{1,3}(?:[.,][0-9]+)?)\\s*[%\uff05]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/CarWidgetReadings;->PERCENT:Ljava/util/regex/Pattern;

    .line 10
    const-string v0, "[0-9]+(?:[.,][0-9]+)?\\s*(?:km|\u516c\u91cc|\u5343\u7c73|mi|\u82f1\u91cc)"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/CarWidgetReadings;->RANGE:Ljava/util/regex/Pattern;

    .line 11
    const-string v0, "[0-9]+(?:[.,][0-9]+)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/CarWidgetReadings;->NUMBER:Ljava/util/regex/Pattern;

    .line 47
    const-string v5, "\u71c3\u6cb9"

    const-string v6, "\u526f\u6cb9\u7bb1\u7eed\u822a"

    const-string v1, "\u603b\u7eed\u822a"

    const-string v2, "\u7eaf\u7535\u7eed\u822a"

    const-string v3, "\u7eaf\u7535"

    const-string v4, "\u71c3\u6cb9\u7eed\u822a"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/CarWidgetReadings;->RANGES:[Ljava/lang/String;

    .line 74
    const-string v0, "\u7eaf\u7535\u7eed\u822a"

    const-string v1, "battery"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "\u7eaf\u7535"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "\u7535\u91cf"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "\u71c3\u6cb9\u7eed\u822a"

    const-string v1, "fuel"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "\u71c3\u6cb9"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "\u6cb9\u91cf"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "\u526f\u6cb9\u7bb1\u7eed\u822a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/CarWidgetReadings;->FACTS:[[Ljava/lang/String;

    .line 119
    const-string v0, "([0-9]+(?:[.,][0-9]+)?)\\s*(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/CarWidgetReadings;->TOTAL:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 121
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "[-\u2014\u2013]+"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x30

    if-gt v0, v1, :cond_0

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    :cond_0
    return-void
.end method

.method static distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 14
    sget-object v0, Lcom/veil/rear/CarWidgetReadings;->RANGE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 15
    :cond_0
    sget-object v0, Lcom/veil/rear/CarWidgetReadings;->NUMBER:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "(?i)km|\u516c\u91cc|\u5343\u7c73|mi|\u82f1\u91cc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method static format([Ljava/lang/String;Lcom/veil/rear/CarWidgetReadings$Fields;)Ljava/lang/String;
    .locals 10

    .line 29
    const/4 v0, 0x5

    aget-object v0, p0, v0

    invoke-interface {p1, v0}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    aget-object v1, p0, v1

    invoke-interface {p1, v1}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_unit_ok

    const-string v1, "km"

    :cond_unit_ok

    const/4 v2, 0x7

    aget-object v2, p0, v2

    invoke-interface {p1, v2}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x9

    aget-object v3, p0, v3

    invoke-interface {p1, v3}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 30
    const/16 v4, 0xf

    aget-object v4, p0, v4

    invoke-interface {p1, v4}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_u15

    const-string v4, "km"

    :cond_u15

    const/16 v5, 0x10

    aget-object v5, p0, v5

    invoke-interface {p1, v5}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x11

    aget-object v6, p0, v6

    invoke-interface {p1, v6}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_u17

    const-string v6, "km"

    :cond_u17

    .line 31
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 32
    const-string v8, "\u603b\u7eed\u822a"

    invoke-static {v0, v1}, Lcom/veil/rear/CarWidgetReadings;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v8, v9}, Lcom/veil/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    const-string v8, "\u7eaf\u7535\u7eed\u822a"

    invoke-static {v2, v4}, Lcom/veil/rear/CarWidgetReadings;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v8, v9}, Lcom/veil/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    const-string v8, "\u71c3\u6cb9\u7eed\u822a"

    invoke-static {v3, v6}, Lcom/veil/rear/CarWidgetReadings;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v8, v9}, Lcom/veil/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    const/16 v8, 0xb

    aget-object v8, p0, v8

    invoke-interface {p1, v8}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, ""

    invoke-static {v8, v9}, Lcom/veil/rear/CarWidgetReadings;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "\u526f\u6cb9\u7bb1\u7eed\u822a"

    invoke-static {v7, v9, v8}, Lcom/veil/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    const/16 v8, 0x8

    aget-object v8, p0, v8

    invoke-interface {p1, v8}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v5}, Lcom/veil/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 37
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-static {v2, v4}, Lcom/veil/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 38
    :cond_0
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v0, v1}, Lcom/veil/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 39
    :cond_1
    const-string v0, "\u7535\u91cf"

    invoke-static {v7, v0, v5}, Lcom/veil/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    const/16 v0, 0xa

    aget-object v0, p0, v0

    invoke-interface {p1, v0}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lcom/veil/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 41
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {v3, v6}, Lcom/veil/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    const-string v1, "\u6cb9\u91cf"

    invoke-static {v7, v1, v0}, Lcom/veil/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    const/16 v0, 0xc

    aget-object v0, p0, v0

    invoke-interface {p1, v0}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u5145\u7535"

    invoke-static {v7, v1, v0}, Lcom/veil/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    const/16 v0, 0xd

    aget-object v0, p0, v0

    invoke-interface {p1, v0}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u72b6\u6001"

    invoke-static {v7, v1, v0}, Lcom/veil/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    const/16 v0, 0xe

    aget-object p0, p0, v0

    invoke-interface {p1, p0}, Lcom/veil/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\u5361\u7247\u65f6\u95f4"

    invoke-static {v7, p1, p0}, Lcom/veil/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    const-string p0, "\n"

    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static gauge(Ljava/util/Map;)[Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 50
    sget-object v0, Lcom/veil/rear/CarWidgetReadings;->RANGES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x0

    const-string v5, ""

    if-ge v3, v1, :cond_1

    aget-object v6, v0, v3

    invoke-interface {p0, v6, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    return-object v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 51
    :cond_1
    const-string v0, "\u7535\u91cf"

    const-string v1, "\u6cb9\u91cf"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    :goto_1
    const/4 v1, 0x2

    if-ge v2, v1, :cond_3

    aget-object v1, v0, v2

    .line 52
    invoke-interface {p0, v1, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/veil/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 53
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    const-string p0, "[^0-9.,]"

    invoke-virtual {v3, p0, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2c

    const/16 v2, 0x2e

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0, v1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 51
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 55
    :cond_3
    return-object v4
.end method

.method static geely(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 4

    .line 25
    const-string v0, "37%"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const-string v0, "36%"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 26
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    const/4 v3, 0x2

    if-nez p0, :cond_2

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    new-array p0, v3, [Ljava/lang/String;

    aput-object p1, p0, v2

    aput-object p2, p0, v1

    goto :goto_2

    :cond_2
    :goto_1
    new-array p0, v3, [Ljava/lang/String;

    const-string p1, ""

    aput-object p1, p0, v2

    aput-object p1, p0, v1

    :goto_2
    return-object p0
.end method

.method static page(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 78
    invoke-static {p0}, Lcom/veil/rear/CarWidgetReadings;->values(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 79
    invoke-static {p0}, Lcom/veil/rear/CarWidgetReadings;->gauge(Ljava/util/Map;)[Ljava/lang/String;

    move-result-object v0

    .line 80
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 81
    sget-object v2, Lcom/veil/rear/CarWidgetReadings;->FACTS:[[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const-string v6, "text"

    const-string v7, "name"

    const/4 v8, 0x1

    if-ge v5, v3, :cond_2

    aget-object v9, v2, v5

    aget-object v10, v9, v4

    invoke-interface {p0, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    if-eqz v0, :cond_0

    aget-object v10, v0, v8

    aget-object v11, v9, v4

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1

    .line 82
    :cond_0
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    aget-object v11, v9, v4

    invoke-virtual {v10, v7, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    aget-object v10, v9, v4

    invoke-interface {p0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v7, v6, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "icon"

    aget-object v8, v9, v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 81
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 83
    :cond_2
    const-string v2, "\u603b\u7eed\u822a"

    const-string v3, ""

    invoke-interface {p0, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 84
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 85
    invoke-static {p0}, Lcom/veil/rear/CarWidgetReadings;->whole(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    .line 87
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_4

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    sub-int/2addr v5, v8

    :goto_1
    if-ltz v5, :cond_4

    .line 88
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "\u7eed\u822a"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    .line 87
    :cond_3
    add-int/lit8 v5, v5, -0x1

    goto :goto_1

    .line 90
    :cond_4
    sget-object v5, Lcom/veil/rear/CarWidgetReadings;->TOTAL:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 91
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    .line 92
    if-nez v5, :cond_5

    if-nez v0, :cond_5

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-nez v6, :cond_5

    const/4 p0, 0x0

    return-object p0

    .line 93
    :cond_5
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 94
    if-eqz v5, :cond_6

    invoke-virtual {v2, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    :cond_6
    if-eqz v0, :cond_7

    aget-object v7, v0, v4

    goto :goto_2

    :cond_7
    move-object v7, v3

    :goto_2
    const-string v9, "range"

    invoke-virtual {v6, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 95
    if-eqz v5, :cond_8

    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const-string v5, "(?i)^km$"

    const-string v7, "km"

    invoke-virtual {v2, v5, v7}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_8
    if-eqz v0, :cond_9

    aget-object v2, v0, v8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "% "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_9
    move-object v2, v3

    :goto_3
    const-string v5, "unit"

    invoke-virtual {v6, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 96
    if-eqz v0, :cond_a

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    const-string v0, "gauge"

    invoke-virtual {v6, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 97
    :cond_a
    const-string v0, "\u5361\u7247\u65f6\u95f4"

    invoke-interface {p0, v0, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 98
    const-string v0, "readings"

    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 100
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "\u66f4\u65b0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, ".*(\\d|\u521a|\u6628|\u524d).*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_4

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u66f4\u65b0\u4e8e "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_c
    :goto_4
    const-string v0, "updated"

    invoke-virtual {v6, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 101
    return-object v6
.end method

.method static percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 18
    sget-object v0, Lcom/veil/rear/CarWidgetReadings;->NUMBER:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "%"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\uff05"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 19
    :cond_1
    sget-object p1, Lcom/veil/rear/CarWidgetReadings;->PERCENT:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 20
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_2

    return-object v1

    .line 21
    :cond_2
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x2c

    const/16 v2, 0x2e

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    cmpg-double p1, v2, v4

    if-gtz p1, :cond_3

    goto :goto_0

    :cond_3
    move-object p0, v1

    :goto_0
    return-object p0
.end method

.method static says(Lorg/json/JSONObject;)Z
    .locals 6

    .line 67
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 68
    :cond_0
    const-string v1, "range"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".*\\d.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    return v3

    .line 69
    :cond_1
    const-string v1, "readings"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 70
    move v1, v0

    :goto_0
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_3

    .line 71
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "text"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    return v3

    .line 70
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 72
    :cond_3
    return v0
.end method

.method static values(Ljava/lang/String;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 58
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 59
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    .line 60
    const v5, 0xff1a

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 61
    if-lez v5, :cond_0

    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 63
    :cond_1
    return-object v0
.end method

.method private static whole(Ljava/util/Map;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 108
    nop

    .line 109
    const-string v0, "\u71c3\u6cb9\u7eed\u822a"

    const-string v1, "\u526f\u6cb9\u7bb1\u7eed\u822a"

    const-string v2, "\u7eaf\u7535\u7eed\u822a"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const-string v6, ""

    const/4 v7, 0x3

    if-ge v4, v7, :cond_3

    aget-object v7, v0, v4

    .line 110
    invoke-interface {p0, v7, v6}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 111
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_0

    goto :goto_1

    .line 112
    :cond_0
    sget-object v8, Lcom/veil/rear/CarWidgetReadings;->TOTAL:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 113
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    if-eqz v8, :cond_2

    const/4 v8, 0x2

    if-eqz v3, :cond_1

    invoke-virtual {v7, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_2

    .line 114
    :cond_1
    invoke-virtual {v7, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x1

    invoke-virtual {v7, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, ".*[.,].*"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    or-int/2addr v5, v8

    .line 115
    invoke-virtual {v7, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x2c

    const/16 v8, 0x2e

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6

    add-double/2addr v1, v6

    .line 109
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 113
    :cond_2
    :goto_2
    return-object v6

    .line 117
    :cond_3
    if-nez v3, :cond_4

    goto :goto_4

    :cond_4
    if-eqz v5, :cond_5

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%.1f"

    invoke-static {p0, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_5
    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_4
    return-object v6
.end method
