.class public final Lcom/vg/n/CheatMenu$ApplyRunnable;
.super Ljava/lang/Object;
.source "CheatMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vg/n/CheatMenu$ApplyRunnable;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    # Keep repeated on/off operations ordered and release the lock even if a
    # patch operation fails unexpectedly.
    const-class v0, Lcom/vg/n/CheatMenu;

    monitor-enter v0
    :try_start_0
    iget-object v1, p0, Lcom/vg/n/CheatMenu$ApplyRunnable;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/vg/n/CheatMenu;->writeCfg(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/vg/n/CheatMenu$ApplyRunnable;->context:Landroid/content/Context;

    invoke-static {v1}, Lapp/pbmobile/nativo/PbSelfPatch;->apply(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    iget-object v2, p0, Lcom/vg/n/CheatMenu$ApplyRunnable;->context:Landroid/content/Context;

    const-string v3, "apply error "

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/vg/n/CheatMenu;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
