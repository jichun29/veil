.class public final synthetic Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/OutputStream;


# direct methods
.method public synthetic constructor <init>(Ljava/io/OutputStream;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda2;->f$0:Ljava/io/OutputStream;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/RearFilm$$ExternalSyntheticLambda2;->f$0:Ljava/io/OutputStream;

    invoke-static {v0}, Lcom/veil/rear/RearFilm;->lambda$stop$1(Ljava/io/OutputStream;)V

    return-void
.end method
