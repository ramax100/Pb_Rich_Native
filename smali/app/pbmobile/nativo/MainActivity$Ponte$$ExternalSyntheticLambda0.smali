.class public final synthetic Lapp/pbmobile/nativo/MainActivity$Ponte$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/pbmobile/nativo/MainActivity$Ponte;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lapp/pbmobile/nativo/MainActivity$Ponte;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Ponte$$ExternalSyntheticLambda0;->f$0:Lapp/pbmobile/nativo/MainActivity$Ponte;

    iput-object p2, p0, Lapp/pbmobile/nativo/MainActivity$Ponte$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lapp/pbmobile/nativo/MainActivity$Ponte$$ExternalSyntheticLambda0;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte$$ExternalSyntheticLambda0;->f$0:Lapp/pbmobile/nativo/MainActivity$Ponte;

    iget-object v1, p0, Lapp/pbmobile/nativo/MainActivity$Ponte$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lapp/pbmobile/nativo/MainActivity$Ponte$$ExternalSyntheticLambda0;->f$2:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Lapp/pbmobile/nativo/MainActivity$Ponte;->lambda$prefetch$1$app-pbmobile-nativo-MainActivity$Ponte(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method
