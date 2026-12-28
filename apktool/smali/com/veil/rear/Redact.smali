.class final Lcom/veil/rear/Redact;
.super Ljava/lang/Object;
.source "Redact.java"


# static fields
.field private static final LINK:Ljava/util/regex/Pattern;

.field private static final MAIL:Ljava/util/regex/Pattern;

.field private static final PLATE:Ljava/util/regex/Pattern;

.field private static final PROVINCES:Ljava/lang/String; = "\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743c"

.field private static final SECRET:Ljava/util/regex/Pattern;

.field private static final WORDS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 11
    const-string v11, "phone"

    const-string v12, "vin"

    const-string v0, "token"

    const-string v1, "authorization"

    const-string v2, "passw"

    const-string v3, "secret"

    const-string v4, "session"

    const-string v5, "cookie"

    const-string v6, "user"

    const-string v7, "vehicle"

    const-string v8, "serial"

    const-string v9, "account"

    const-string v10, "mobile"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/Redact;->WORDS:[Ljava/lang/String;

    .line 14
    const-string v0, "\\b(dat=|[a-zA-Z][a-zA-Z0-9+.-]{0,30}://)([a-zA-Z][a-zA-Z0-9+.-]{0,30}:/*)?([^/?#\\s\"\'}]*)[^\\s\"\'}]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/Redact;->LINK:Ljava/util/regex/Pattern;

    .line 15
    const-string v0, "(?i)(token|authorization|password|passwd|secret|session_?id|cookie|user_?id|vehicle_?id|serial(?:no)?|(?<![a-z_])(?:account|mobile|phone|vin))(\"?\\s*[=:]\\s*\"?)(?!\\s)[^\\s\",;&}\\]]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/Redact;->SECRET:Ljava/util/regex/Pattern;

    .line 17
    const-string v0, "[\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743c][A-Z][\u00b7\\s]?[A-Z0-9]{5,6}(?![A-Za-z0-9])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/Redact;->PLATE:Ljava/util/regex/Pattern;

    .line 18
    const-string v0, "[\\w.+-]{1,64}@[\\w-]+\\.[\\w.]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/Redact;->MAIL:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 23
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 24
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 25
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v1, v2, :cond_3

    .line 26
    const/16 v2, 0xa

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 27
    if-gez v3, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    .line 28
    :cond_1
    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/veil/rear/Redact;->line(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 29
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v3, v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 30
    :cond_2
    add-int/lit8 v1, v3, 0x1

    .line 31
    goto :goto_0

    .line 32
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 23
    :cond_4
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static digit(C)Z
    .locals 1

    .line 63
    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static line(Ljava/lang/String;Ljava/lang/StringBuilder;)V
    .locals 4

    .line 36
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "dat="

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    sget-object v0, Lcom/veil/rear/Redact;->LINK:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "$1$2$3/\u2026"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 37
    :cond_1
    const/16 v0, 0x3d

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_2

    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_3

    :cond_2
    invoke-static {p0}, Lcom/veil/rear/Redact;->named(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/veil/rear/Redact;->SECRET:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "$1$2[\u5df2\u9690\u53bb]"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 38
    :cond_3
    invoke-static {p0}, Lcom/veil/rear/Redact;->plate(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/veil/rear/Redact;->PLATE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "[\u8f66\u724c]"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 39
    :cond_4
    const/16 v0, 0x40

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_5

    sget-object v0, Lcom/veil/rear/Redact;->MAIL:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "[\u90ae\u7bb1]"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 41
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 42
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_8

    .line 43
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/veil/rear/Redact;->run(C)Z

    move-result v2

    if-nez v2, :cond_6

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v1, v2

    goto :goto_0

    .line 44
    :cond_6
    move v2, v1

    .line 45
    :goto_1
    if-ge v2, v0, :cond_7

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/veil/rear/Redact;->run(C)Z

    move-result v3

    if-eqz v3, :cond_7

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 46
    :cond_7
    invoke-static {p0, v1, v2, p1}, Lcom/veil/rear/Redact;->run(Ljava/lang/String;IILjava/lang/StringBuilder;)V

    .line 47
    move v1, v2

    goto :goto_0

    .line 48
    :cond_8
    return-void
.end method

.method private static named(Ljava/lang/String;)Z
    .locals 5

    .line 51
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 52
    sget-object v0, Lcom/veil/rear/Redact;->WORDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 53
    :cond_1
    return v2
.end method

.method private static phone(Ljava/lang/String;II)Z
    .locals 3

    .line 97
    sub-int v0, p2, p1

    const/16 v1, 0xd

    if-ne v0, v1, :cond_0

    const-string v0, "86"

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, 0x2

    .line 98
    :cond_0
    sub-int v0, p2, p1

    const/16 v1, 0xb

    const/4 v2, 0x0

    if-ne v0, v1, :cond_4

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x31

    if-ne v0, v1, :cond_4

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x33

    if-ge v0, v1, :cond_1

    goto :goto_1

    .line 99
    :cond_1
    nop

    :goto_0
    if-ge p1, p2, :cond_3

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lcom/veil/rear/Redact;->digit(C)Z

    move-result v0

    if-nez v0, :cond_2

    return v2

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 100
    :cond_3
    const/4 p0, 0x1

    return p0

    .line 98
    :cond_4
    :goto_1
    return v2
.end method

.method private static plate(Ljava/lang/String;)Z
    .locals 6

    .line 56
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x6

    if-ge v1, v2, :cond_1

    .line 57
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 58
    const/16 v3, 0x4e00

    if-lt v2, v3, :cond_0

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x41

    if-lt v4, v5, :cond_0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5a

    if-gt v3, v4, :cond_0

    const-string v3, "\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743c"

    invoke-virtual {v3, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_0

    const/4 p0, 0x1

    return p0

    .line 56
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 60
    :cond_1
    return v0
.end method

.method private static run(Ljava/lang/String;IILjava/lang/StringBuilder;)V
    .locals 6

    .line 68
    nop

    .line 69
    const/4 v0, 0x0

    move v2, p1

    move v1, v0

    :goto_0
    if-ge v2, p2, :cond_2

    .line 70
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 71
    invoke-static {v3}, Lcom/veil/rear/Redact;->digit(C)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    move v0, v5

    goto :goto_1

    .line 72
    :cond_0
    invoke-static {v3}, Lcom/veil/rear/Redact;->word(C)Z

    move-result v3

    if-eqz v3, :cond_1

    move v1, v5

    .line 69
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 74
    :cond_2
    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    sub-int v1, p2, p1

    const/16 v2, 0x20

    if-lt v1, v2, :cond_3

    const-string p0, "[\u957f\u4e32]"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 75
    :cond_3
    if-eqz v0, :cond_b

    sub-int v0, p2, p1

    const/16 v1, 0xb

    if-ge v0, v1, :cond_4

    goto :goto_5

    .line 76
    :cond_4
    nop

    :goto_2
    if-ge p1, p2, :cond_a

    .line 77
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lcom/veil/rear/Redact;->word(C)Z

    move-result v0

    if-nez v0, :cond_5

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move p1, v0

    goto :goto_2

    .line 78
    :cond_5
    move v0, p1

    .line 79
    :goto_3
    if-ge v0, p2, :cond_6

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/veil/rear/Redact;->word(C)Z

    move-result v1

    if-eqz v1, :cond_6

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 80
    :cond_6
    invoke-static {p0, p1, v0}, Lcom/veil/rear/Redact;->vin(Ljava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string p1, "[VIN]"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 81
    :cond_7
    invoke-static {p0, p1, v0}, Lcom/veil/rear/Redact;->phone(Ljava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_9

    if-eqz p1, :cond_8

    add-int/lit8 v1, p1, -0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2e

    if-eq v1, v2, :cond_9

    :cond_8
    const-string p1, "[\u624b\u673a\u53f7]"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 82
    :cond_9
    invoke-virtual {p3, p0, p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 83
    :goto_4
    move p1, v0

    goto :goto_2

    .line 84
    :cond_a
    return-void

    .line 75
    :cond_b
    :goto_5
    invoke-virtual {p3, p0, p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    return-void
.end method

.method private static run(C)Z
    .locals 1

    .line 65
    invoke-static {p0}, Lcom/veil/rear/Redact;->word(C)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_1

    const/16 v0, 0x5f

    if-eq p0, v0, :cond_1

    const/16 v0, 0x2d

    if-ne p0, v0, :cond_0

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

.method private static vin(Ljava/lang/String;II)Z
    .locals 6

    .line 86
    sub-int v0, p2, p1

    const/16 v1, 0x11

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 87
    :cond_0
    nop

    .line 88
    move v0, v2

    move v1, v0

    :goto_0
    const/4 v3, 0x1

    if-ge p1, p2, :cond_3

    .line 89
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 90
    invoke-static {v4}, Lcom/veil/rear/Redact;->digit(C)Z

    move-result v5

    if-eqz v5, :cond_1

    move v0, v3

    goto :goto_1

    .line 91
    :cond_1
    const/16 v1, 0x41

    if-lt v4, v1, :cond_2

    const/16 v1, 0x5a

    if-gt v4, v1, :cond_2

    const/16 v1, 0x49

    if-eq v4, v1, :cond_2

    const/16 v1, 0x4f

    if-eq v4, v1, :cond_2

    const/16 v1, 0x51

    if-eq v4, v1, :cond_2

    move v1, v3

    .line 88
    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 92
    :cond_2
    return v2

    .line 94
    :cond_3
    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    move v2, v3

    :cond_4
    return v2
.end method

.method private static word(C)Z
    .locals 1

    .line 64
    invoke-static {p0}, Lcom/veil/rear/Redact;->digit(C)Z

    move-result v0

    if-nez v0, :cond_2

    const/16 v0, 0x41

    if-lt p0, v0, :cond_0

    const/16 v0, 0x5a

    if-le p0, v0, :cond_2

    :cond_0
    const/16 v0, 0x61

    if-lt p0, v0, :cond_1

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
