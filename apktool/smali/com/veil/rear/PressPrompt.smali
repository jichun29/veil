.class final Lcom/veil/rear/PressPrompt;
.super Ljava/lang/Object;
.source "PressPrompt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/PressPrompt$Answer;
    }
.end annotation


# static fields
.field private static final CAR:[Ljava/lang/String;

.field private static final HARMLESS:[Ljava/lang/String;

.field private static final NEVER:[Ljava/lang/String;

.field private static final NO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final READ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final YES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 37

    .line 15
    const-string v4, "\u597d"

    const-string v5, "\u597d\u7684"

    const-string v0, "\u786e\u5b9a"

    const-string v1, "\u786e\u8ba4"

    const-string v2, "\u662f"

    const-string v3, "\u7ee7\u7eed"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->YES:Ljava/util/List;

    .line 16
    const-string v0, "\u5df2\u77e5\u6653"

    const-string v1, "\u6211\u5df2\u77e5\u6653"

    const-string v2, "\u6211\u77e5\u9053\u4e86"

    const-string v3, "\u77e5\u9053\u4e86"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->READ:Ljava/util/List;

    .line 17
    const-string v5, "\u8fd4\u56de"

    const-string v6, "\u518d\u60f3\u60f3"

    const-string v1, "\u53d6\u6d88"

    const-string v2, "\u5426"

    const-string v3, "\u6682\u4e0d"

    const-string v4, "\u5173\u95ed"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->NO:Ljava/util/List;

    .line 19
    const-string v25, "\u7184\u706b"

    const-string v26, "\u8f66\u8f86"

    const-string v1, "\u89e3\u9501"

    const-string v2, "\u4e0a\u9501"

    const-string v3, "\u95ed\u9501"

    const-string v4, "\u9501\u8f66"

    const-string v5, "\u843d\u9501"

    const-string v6, "\u8f66\u9501"

    const-string v7, "\u8f66\u95e8"

    const-string v8, "\u8f66\u7a97"

    const-string v9, "\u5929\u7a97"

    const-string v10, "\u906e\u9633"

    const-string v11, "\u540e\u5907\u7bb1"

    const-string v12, "\u540e\u5907\u53a2"

    const-string v13, "\u5c3e\u95e8"

    const-string v14, "\u524d\u5907\u7bb1"

    const-string v15, "\u524d\u5907\u53a2"

    const-string v16, "\u7a7a\u8c03"

    const-string v17, "\u9e23\u7b1b"

    const-string v18, "\u95ea\u706f"

    const-string v19, "\u5bfb\u8f66"

    const-string v20, "\u5145\u7535"

    const-string v21, "\u5ea7\u6905"

    const-string v22, "\u901a\u98ce"

    const-string v23, "\u52a0\u70ed"

    const-string v24, "\u9664\u971c"

    filled-new-array/range {v1 .. v26}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->CAR:[Ljava/lang/String;

    .line 22
    const-string v35, "\u91cd\u7f6e"

    const-string v36, "\u6062\u590d\u51fa\u5382"

    const-string v1, "\u5bc6\u7801"

    const-string v2, "\u9a8c\u8bc1\u7801"

    const-string v3, "\u6307\u7eb9"

    const-string v4, "\u4eba\u8138"

    const-string v5, "\u652f\u4ed8"

    const-string v6, "\u4ed8\u6b3e"

    const-string v7, "\u8d2d\u4e70"

    const-string v8, "\u8ba2\u8d2d"

    const-string v9, "\u7eed\u8d39"

    const-string v10, "\u5f00\u901a"

    const-string v11, "\u5957\u9910"

    const-string v12, "\u5143/"

    const-string v13, "\u00a5"

    const-string v14, "\uffe5"

    const-string v15, "\u534f\u8bae"

    const-string v16, "\u6761\u6b3e"

    const-string v17, "\u9690\u79c1"

    const-string v18, "\u6388\u6743"

    const-string v19, "\u6743\u9650"

    const-string v20, "\u767b\u5f55"

    const-string v21, "\u767b\u9646"

    const-string v22, "\u6ce8\u518c"

    const-string v23, "\u66f4\u65b0"

    const-string v24, "\u5347\u7ea7"

    const-string v25, "\u4e0b\u8f7d"

    const-string v26, "\u5b89\u88c5"

    const-string v27, "\u5220\u9664"

    const-string v28, "\u6e05\u9664"

    const-string v29, "\u6ce8\u9500"

    const-string v30, "\u89e3\u7ed1"

    const-string v31, "\u9000\u51fa"

    const-string v32, "\u5b9a\u4f4d\u670d\u52a1"

    const-string v33, "\u84dd\u7259"

    const-string v34, "\u901a\u77e5"

    filled-new-array/range {v1 .. v36}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->NEVER:[Ljava/lang/String;

    .line 25
    const-string v0, "\u4e0d\u518d\u663e\u793a"

    const-string v1, "\u8bb0\u4f4f"

    const-string v2, "\u4e0d\u518d\u63d0\u793a"

    const-string v3, "\u4e0d\u518d\u63d0\u9192"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->HARMLESS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static button(Ljava/lang/String;)Z
    .locals 1

    .line 30
    invoke-static {p0}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/PressPrompt;->yes(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/veil/rear/PressPrompt;->NO:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 47
    const-string v0, ""

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "\\s+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method static decide(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Lcom/veil/rear/PressPrompt$Answer;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/veil/rear/PressPrompt$Answer;"
        }
    .end annotation

    .line 34
    const-string v0, " "

    invoke-static {v0, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 35
    invoke-static {p0}, Lcom/veil/rear/PressPrompt;->yes(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 36
    :cond_0
    sget-object v0, Lcom/veil/rear/PressPrompt;->NEVER:[Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/veil/rear/PressPrompt;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/veil/rear/PressPrompt$Answer;->TELL:Lcom/veil/rear/PressPrompt$Answer;

    return-object p0

    .line 37
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/veil/rear/PressPrompt;->HARMLESS:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/veil/rear/PressPrompt;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object p0, Lcom/veil/rear/PressPrompt$Answer;->TELL:Lcom/veil/rear/PressPrompt$Answer;

    return-object p0

    .line 38
    :cond_3
    sget-object p2, Lcom/veil/rear/PressPrompt;->READ:Ljava/util/List;

    invoke-static {p0}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    sget-object p0, Lcom/veil/rear/PressPrompt$Answer;->PRESS:Lcom/veil/rear/PressPrompt$Answer;

    return-object p0

    .line 39
    :cond_4
    sget-object p0, Lcom/veil/rear/PressPrompt;->CAR:[Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/veil/rear/PressPrompt;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5

    sget-object p0, Lcom/veil/rear/PressPrompt$Answer;->PRESS:Lcom/veil/rear/PressPrompt$Answer;

    goto :goto_0

    :cond_5
    sget-object p0, Lcom/veil/rear/PressPrompt$Answer;->TELL:Lcom/veil/rear/PressPrompt$Answer;

    :goto_0
    return-object p0

    .line 35
    :cond_6
    :goto_1
    sget-object p0, Lcom/veil/rear/PressPrompt$Answer;->NONE:Lcom/veil/rear/PressPrompt$Answer;

    return-object p0
.end method

.method private static has(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 48
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method static read(Ljava/lang/String;)Z
    .locals 1

    .line 29
    sget-object v0, Lcom/veil/rear/PressPrompt;->READ:Ljava/util/List;

    invoke-static {p0}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static title(Ljava/util/List;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 43
    nop

    .line 44
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v0, ""

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "\\s+"

    const-string v3, " "

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-le v2, v3, :cond_0

    :cond_1
    move-object v0, v1

    goto :goto_0

    .line 45
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x1e

    if-le p0, v1, :cond_3

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3
    return-object v0
.end method

.method static yes(Ljava/lang/String;)Z
    .locals 1

    .line 27
    invoke-static {p0}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/veil/rear/PressPrompt;->YES:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/veil/rear/PressPrompt;->READ:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
