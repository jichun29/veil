.class public final synthetic Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lorg/json/JSONObject;

.field public final synthetic f$4:Lcom/veil/rear/Panel;

.field public final synthetic f$5:Landroid/app/Dialog;

.field public final synthetic f$6:Lcom/veil/rear/Ui;

.field public final synthetic f$7:Landroid/widget/TextView;

.field public final synthetic f$8:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;Lcom/veil/rear/Panel;Landroid/app/Dialog;Lcom/veil/rear/Ui;Landroid/widget/TextView;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$3:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$4:Lcom/veil/rear/Panel;

    iput-object p6, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$5:Landroid/app/Dialog;

    iput-object p7, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$6:Lcom/veil/rear/Ui;

    iput-object p8, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$7:Landroid/widget/TextView;

    iput-object p9, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$8:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$3:Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$4:Lcom/veil/rear/Panel;

    iget-object v5, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$5:Landroid/app/Dialog;

    iget-object v6, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$6:Lcom/veil/rear/Ui;

    iget-object v7, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$7:Landroid/widget/TextView;

    iget-object v8, p0, Lcom/veil/rear/LogReport$$ExternalSyntheticLambda5;->f$8:Landroid/widget/EditText;

    invoke-static/range {v0 .. v8}, Lcom/veil/rear/LogReport;->lambda$ask$1(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;Lcom/veil/rear/Panel;Landroid/app/Dialog;Lcom/veil/rear/Ui;Landroid/widget/TextView;Landroid/widget/EditText;)V

    return-void
.end method
