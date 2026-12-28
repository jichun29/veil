.class final enum Lcom/veil/rear/PressPrompt$Answer;
.super Ljava/lang/Enum;
.source "PressPrompt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/PressPrompt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Answer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/veil/rear/PressPrompt$Answer;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/veil/rear/PressPrompt$Answer;

.field public static final enum NONE:Lcom/veil/rear/PressPrompt$Answer;

.field public static final enum PRESS:Lcom/veil/rear/PressPrompt$Answer;

.field public static final enum TELL:Lcom/veil/rear/PressPrompt$Answer;


# direct methods
.method private static synthetic $values()[Lcom/veil/rear/PressPrompt$Answer;
    .locals 3

    .line 14
    sget-object v0, Lcom/veil/rear/PressPrompt$Answer;->PRESS:Lcom/veil/rear/PressPrompt$Answer;

    sget-object v1, Lcom/veil/rear/PressPrompt$Answer;->TELL:Lcom/veil/rear/PressPrompt$Answer;

    sget-object v2, Lcom/veil/rear/PressPrompt$Answer;->NONE:Lcom/veil/rear/PressPrompt$Answer;

    filled-new-array {v0, v1, v2}, [Lcom/veil/rear/PressPrompt$Answer;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 14
    new-instance v0, Lcom/veil/rear/PressPrompt$Answer;

    const-string v1, "PRESS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/veil/rear/PressPrompt$Answer;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/veil/rear/PressPrompt$Answer;->PRESS:Lcom/veil/rear/PressPrompt$Answer;

    new-instance v0, Lcom/veil/rear/PressPrompt$Answer;

    const-string v1, "TELL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/veil/rear/PressPrompt$Answer;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/veil/rear/PressPrompt$Answer;->TELL:Lcom/veil/rear/PressPrompt$Answer;

    new-instance v0, Lcom/veil/rear/PressPrompt$Answer;

    const-string v1, "NONE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/veil/rear/PressPrompt$Answer;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/veil/rear/PressPrompt$Answer;->NONE:Lcom/veil/rear/PressPrompt$Answer;

    invoke-static {}, Lcom/veil/rear/PressPrompt$Answer;->$values()[Lcom/veil/rear/PressPrompt$Answer;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PressPrompt$Answer;->$VALUES:[Lcom/veil/rear/PressPrompt$Answer;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 14
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/veil/rear/PressPrompt$Answer;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 14
    const-class v0, Lcom/veil/rear/PressPrompt$Answer;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/veil/rear/PressPrompt$Answer;

    return-object p0
.end method

.method public static values()[Lcom/veil/rear/PressPrompt$Answer;
    .locals 1

    .line 14
    sget-object v0, Lcom/veil/rear/PressPrompt$Answer;->$VALUES:[Lcom/veil/rear/PressPrompt$Answer;

    invoke-virtual {v0}, [Lcom/veil/rear/PressPrompt$Answer;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/veil/rear/PressPrompt$Answer;

    return-object v0
.end method
