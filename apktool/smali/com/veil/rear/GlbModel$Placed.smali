.class final Lcom/veil/rear/GlbModel$Placed;
.super Ljava/lang/Object;
.source "GlbModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/GlbModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Placed"
.end annotation


# instance fields
.field at:[F

.field high:[F

.field low:[F

.field material:Lcom/veil/rear/GlbModel$Material;

.field materialIndex:I

.field primitive:Lorg/json/JSONObject;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/veil/rear/GlbModel$Placed-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/GlbModel$Placed;-><init>()V

    return-void
.end method
