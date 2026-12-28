.class public final synthetic Lcom/veil/rear/UiDump$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Landroid/app/UiAutomation;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/app/UiAutomation;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda4;->f$0:Landroid/app/UiAutomation;

    iput p2, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda4;->f$1:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda4;->f$0:Landroid/app/UiAutomation;

    iget v1, p0, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda4;->f$1:I

    invoke-static {v0, v1}, Lcom/veil/rear/UiDump;->lambda$watchPrompts$3(Landroid/app/UiAutomation;I)Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method
