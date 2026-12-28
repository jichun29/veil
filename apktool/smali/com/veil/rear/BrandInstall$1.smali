.class Lcom/veil/rear/BrandInstall$1;
.super Ljava/lang/Object;
.source "BrandInstall.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/BrandInstall;->prompt(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lcom/veil/rear/BrandInstall$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/veil/rear/BrandInstall$1;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lcom/veil/rear/BrandInstall$1;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 33
    iget-object v0, p0, Lcom/veil/rear/BrandInstall$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/veil/rear/BrandInstall$1;->val$name:Ljava/lang/String;

    iget-object v2, p0, Lcom/veil/rear/BrandInstall$1;->val$pkg:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/veil/rear/BrandInstall;->-$$Nest$smopenMarket(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
