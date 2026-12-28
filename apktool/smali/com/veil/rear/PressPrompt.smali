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
.field private static final ASKED:Ljava/util/regex/Pattern;

.field private static final CAR:[Ljava/lang/String;

.field private static final CODE:Ljava/lang/String; = "(?:\u5bc6\u7801|\u63a7\u8f66\u7801|\u7528\u8f66\u7801|\u5b89\u5168\u7801|\u5b89\u9632\u7801|\u9a8c\u8bc1\u7801|\u53e3\u4ee4|(?i:(?<![a-z])pin(?![a-z])\u7801?))"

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

.field private static final OPERATE:Ljava/util/regex/Pattern;

.field private static final OTHER:Ljava/util/regex/Pattern;

.field private static final READ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SECRET:Ljava/util/regex/Pattern;

.field private static final SET_UP:Ljava/util/regex/Pattern;

.field private static final SET_UP_TITLE:Ljava/util/regex/Pattern;

.field private static final SIGN_IN:Ljava/util/regex/Pattern;

.field private static final WRONG:Ljava/util/regex/Pattern;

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

    .line 16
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

    .line 17
    const-string v0, "\u5df2\u77e5\u6653"

    const-string v1, "\u6211\u5df2\u77e5\u6653"

    const-string v2, "\u6211\u77e5\u9053\u4e86"

    const-string v3, "\u77e5\u9053\u4e86"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->READ:Ljava/util/List;

    .line 18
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

    .line 20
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

    .line 23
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

    .line 26
    const-string v0, "\u4e0d\u518d\u663e\u793a"

    const-string v1, "\u8bb0\u4f4f"

    const-string v2, "\u4e0d\u518d\u63d0\u793a"

    const-string v3, "\u4e0d\u518d\u63d0\u9192"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->HARMLESS:[Ljava/lang/String;

    .line 30
    const-string v0, "(\u670d\u52a1|\u64cd\u4f5c|\u5b89\u5168|\u63a7\u8f66|\u8f66\u63a7|\u63a7\u5236|\u7528\u8f66|\u8f66\u8f86|\u8fdc\u7a0b|\u6570\u5b57|\u624b\u52bf|\u8eab\u4efd)(\u9a8c\u8bc1)?\u5bc6\u7801|(?!\u5bc6\u7801)(?:\u5bc6\u7801|\u63a7\u8f66\u7801|\u7528\u8f66\u7801|\u5b89\u5168\u7801|\u5b89\u9632\u7801|\u9a8c\u8bc1\u7801|\u53e3\u4ee4|(?i:(?<![a-z])pin(?![a-z])\u7801?))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->SECRET:Ljava/util/regex/Pattern;

    .line 31
    const-string v0, "(\u8f93\u5165|\u9a8c\u8bc1|\u6821\u9a8c).{0,10}(?:\u5bc6\u7801|\u63a7\u8f66\u7801|\u7528\u8f66\u7801|\u5b89\u5168\u7801|\u5b89\u9632\u7801|\u9a8c\u8bc1\u7801|\u53e3\u4ee4|(?i:(?<![a-z])pin(?![a-z])\u7801?))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->ASKED:Ljava/util/regex/Pattern;

    .line 33
    const-string v0, "^(\u7acb\u5373|\u4e00\u952e|\u672c\u673a\u53f7\u7801\u4e00\u952e|\u540c\u610f\u5e76)?(\u767b\u5f55|\u767b\u9646|\u6ce8\u518c)([/\uff0f]\u6ce8\u518c)?$|(\u624b\u673a\u53f7|\u9a8c\u8bc1\u7801|\u5bc6\u7801|\u5fae\u4fe1|\u5176\u4ed6\u65b9\u5f0f|\u5176\u4ed6)(\u5feb\u6377)?\u767b[\u5f55\u9646](\u65b9\u5f0f)?$|\u8bf7\u8f93\u5165(\u60a8\u7684)?\u624b\u673a\u53f7|\u7528\u6237\u534f\u8bae|\u9690\u79c1(\u653f\u7b56|\u534f\u8bae|\u6761\u6b3e)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->SIGN_IN:Ljava/util/regex/Pattern;

    .line 34
    const-string v0, "(\u65b0|\u539f|\u65e7|\u5f53\u524d)(\u7684)?.{0,5}(?:\u5bc6\u7801|\u63a7\u8f66\u7801|\u7528\u8f66\u7801|\u5b89\u5168\u7801|\u5b89\u9632\u7801|\u9a8c\u8bc1\u7801|\u53e3\u4ee4|(?i:(?<![a-z])pin(?![a-z])\u7801?))|\u518d\u6b21(\u8f93\u5165|\u786e\u8ba4)|\u786e\u8ba4(?:\u5bc6\u7801|\u63a7\u8f66\u7801|\u7528\u8f66\u7801|\u5b89\u5168\u7801|\u5b89\u9632\u7801|\u9a8c\u8bc1\u7801|\u53e3\u4ee4|(?i:(?<![a-z])pin(?![a-z])\u7801?))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->SET_UP:Ljava/util/regex/Pattern;

    .line 35
    const-string v0, "^(\u8bbe\u7f6e|\u4fee\u6539|\u91cd\u7f6e|\u66f4\u6539|\u627e\u56de)(\u60a8\u7684)?.{0,6}(?:\u5bc6\u7801|\u63a7\u8f66\u7801|\u7528\u8f66\u7801|\u5b89\u5168\u7801|\u5b89\u9632\u7801|\u9a8c\u8bc1\u7801|\u53e3\u4ee4|(?i:(?<![a-z])pin(?![a-z])\u7801?))$|(?:\u5bc6\u7801|\u63a7\u8f66\u7801|\u7528\u8f66\u7801|\u5b89\u5168\u7801|\u5b89\u9632\u7801|\u9a8c\u8bc1\u7801|\u53e3\u4ee4|(?i:(?<![a-z])pin(?![a-z])\u7801?))(\u8bbe\u7f6e|\u4fee\u6539|\u7ba1\u7406)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->SET_UP_TITLE:Ljava/util/regex/Pattern;

    .line 57
    const-string v0, "\u9a8c\u8bc1\u7801|\u77ed\u4fe1|\u52a8\u6001\u7801|\u652f\u4ed8|\u4ed8\u6b3e|\u94f6\u884c|\u9501\u5c4f|\u5f00\u673a|\u767b[\u5f55\u9646]|\u6ce8\u518c|\u5b9e\u540d|\u8eab\u4efd\u8bc1"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->OTHER:Ljava/util/regex/Pattern;

    .line 58
    const-string v0, "(\u670d\u52a1|\u64cd\u4f5c|\u5b89\u5168|\u63a7\u8f66|\u8f66\u63a7|\u63a7\u5236|\u7528\u8f66|\u8f66\u8f86|\u8fdc\u7a0b|\u6570\u5b57)(\u9a8c\u8bc1)?\u5bc6\u7801|\u63a7\u8f66\u7801|\u7528\u8f66\u7801|\u5b89\u5168\u7801|\u5b89\u9632\u7801|(?i:(?<![a-z])pin(?![a-z]))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->OPERATE:Ljava/util/regex/Pattern;

    .line 71
    const-string v0, "(\u5bc6\u7801|\u63a7\u8f66\u7801|\u7528\u8f66\u7801|\u5b89\u5168\u7801|pin\u7801?).{0,6}(\u9519\u8bef|\u4e0d\u6b63\u786e|\u6709\u8bef|\u4e0d\u5bf9|\u4e0d\u5339\u914d|\u5931\u8d25)|(\u9519\u8bef|\u4e0d\u6b63\u786e).{0,4}(\u5bc6\u7801|\u63a7\u8f66\u7801)|(\u5269\u4f59|\u8fd8\u53ef|\u8fd8\u6709|\u8fd8\u80fd).{0,6}\u6b21|(\u5df2|\u88ab)\u9501\u5b9a|\u6b21\u6570\u8fc7\u591a"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt;->WRONG:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static button(Ljava/lang/String;)Z
    .locals 1

    .line 77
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

    .line 94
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

    .line 81
    const-string v0, " "

    invoke-static {v0, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 82
    invoke-static {p0}, Lcom/veil/rear/PressPrompt;->yes(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 83
    :cond_0
    sget-object v0, Lcom/veil/rear/PressPrompt;->NEVER:[Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/veil/rear/PressPrompt;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/veil/rear/PressPrompt$Answer;->TELL:Lcom/veil/rear/PressPrompt$Answer;

    return-object p0

    .line 84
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

    .line 85
    :cond_3
    sget-object p2, Lcom/veil/rear/PressPrompt;->READ:Ljava/util/List;

    invoke-static {p0}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    sget-object p0, Lcom/veil/rear/PressPrompt$Answer;->PRESS:Lcom/veil/rear/PressPrompt$Answer;

    return-object p0

    .line 86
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

    .line 82
    :cond_6
    :goto_1
    sget-object p0, Lcom/veil/rear/PressPrompt$Answer;->NONE:Lcom/veil/rear/PressPrompt$Answer;

    return-object p0
.end method

.method static fillable(Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 61
    nop

    .line 62
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 63
    invoke-static {v2}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 64
    sget-object v3, Lcom/veil/rear/PressPrompt;->OTHER:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_0

    return v0

    .line 65
    :cond_0
    sget-object v3, Lcom/veil/rear/PressPrompt;->OPERATE:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, ".*\u8bf7?\u8f93\u5165.{0,8}\u5bc6\u7801.*"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v2, v0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v2, 0x1

    :goto_2
    or-int/2addr v1, v2

    .line 66
    goto :goto_0

    .line 67
    :cond_3
    return v1
.end method

.method private static has(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 95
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

.method static offer(Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 70
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".*(\u5f00\u542f|\u542f\u7528|\u4f7f\u7528|\u5f00\u901a|\u8bbe\u7f6e).{0,6}(\u6307\u7eb9|\u9762\u5bb9|\u4eba\u8138|\u5237\u8138).*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static password(Ljava/util/List;ZZZZ)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;ZZZZ)Z"
        }
    .end annotation

    .line 44
    nop

    .line 45
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_2

    .line 46
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 47
    sget-object v5, Lcom/veil/rear/PressPrompt;->SIGN_IN:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-nez v5, :cond_1

    sget-object v5, Lcom/veil/rear/PressPrompt;->SET_UP:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-nez v5, :cond_1

    if-nez v1, :cond_0

    sget-object v5, Lcom/veil/rear/PressPrompt;->SET_UP_TITLE:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    .line 48
    :cond_0
    sget-object v5, Lcom/veil/rear/PressPrompt;->SECRET:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    or-int/2addr v2, v5

    .line 49
    sget-object v5, Lcom/veil/rear/PressPrompt;->ASKED:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    or-int/2addr v3, v4

    .line 45
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 47
    :cond_1
    :goto_1
    return v0

    .line 51
    :cond_2
    if-nez p1, :cond_3

    if-nez p2, :cond_3

    if-nez p3, :cond_3

    return v0

    .line 53
    :cond_3
    const/4 p1, 0x1

    if-eqz p4, :cond_5

    if-nez v2, :cond_4

    if-nez v3, :cond_4

    if-eqz p2, :cond_8

    :cond_4
    :goto_2
    move v0, p1

    goto :goto_3

    :cond_5
    if-eqz v3, :cond_6

    if-nez p2, :cond_4

    if-nez p3, :cond_4

    :cond_6
    if-eqz v2, :cond_7

    if-nez p2, :cond_4

    if-nez p3, :cond_4

    :cond_7
    if-eqz v3, :cond_8

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    const/16 p2, 0xc

    if-gt p0, p2, :cond_8

    goto :goto_2

    :cond_8
    :goto_3
    return v0
.end method

.method static read(Ljava/lang/String;)Z
    .locals 1

    .line 76
    sget-object v0, Lcom/veil/rear/PressPrompt;->READ:Ljava/util/List;

    invoke-static {p0}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static secret(Ljava/lang/String;)Z
    .locals 1

    .line 38
    invoke-static {p0}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/veil/rear/PressPrompt;->SECRET:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/veil/rear/PressPrompt;->ASKED:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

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

    .line 90
    nop

    .line 91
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

    .line 92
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

.method static wrong(Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 72
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget-object v1, Lcom/veil/rear/PressPrompt;->WRONG:Ljava/util/regex/Pattern;

    invoke-static {v0}, Lcom/veil/rear/PressPrompt;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static yes(Ljava/lang/String;)Z
    .locals 1

    .line 74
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
