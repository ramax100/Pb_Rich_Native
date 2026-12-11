.class public Lapp/pbmobile/nativo/App;
.super Landroid/app/Application;
.source "App.java"


# static fields
.field static fcmOk:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 2

    .line 13
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    # The patcher writes shared cache files. Run it only in the launcher
    # process, after serializing the current preferences to cheat.cfg. The
    # :jogo process still loads pbmod below, but must not race the writer.
    invoke-static {}, Lcom/vg/n/CheatMenu;->isGameProcess()Z

    move-result v0

    if-eqz v0, :do_boot_patch

    goto :after_boot_patch

    :do_boot_patch
    :try_start_boot_patch
    invoke-static {p0}, Lcom/vg/n/CheatMenu;->writeCfg(Landroid/content/Context;)V

    invoke-static {p0}, Lapp/pbmobile/nativo/PbSelfPatch;->apply(Landroid/content/Context;)V
    :try_end_boot_patch
    .catchall {:try_start_boot_patch .. :try_end_boot_patch} :catchall_boot_patch

    goto :after_boot_patch

    :catchall_boot_patch
    move-exception v1

    const-string v0, "boot patch error "

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/vg/n/CheatMenu;->log(Landroid/content/Context;Ljava/lang/String;)V

    :after_boot_patch
    const-string v0, "pbmod"

    :try_start_boot_lib
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_boot_lib
    .catchall {:try_start_boot_lib .. :try_end_boot_lib} :catchall_boot_lib

    goto :after_boot_lib

    :catchall_boot_lib
    move-exception v1

    const-string v0, "pbmod load error "

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/vg/n/CheatMenu;->log(Landroid/content/Context;Ljava/lang/String;)V

    :after_boot_lib
    .line 14
    invoke-virtual {p0}, Lapp/pbmobile/nativo/App;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lapp/pbmobile/nativo/Dominios;->init(Ljava/io/File;)V

    const/4 v0, 0x0

    .line 15
    :try_start_0
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sput-boolean v1, Lapp/pbmobile/nativo/App;->fcmOk:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    sput-boolean v0, Lapp/pbmobile/nativo/App;->fcmOk:Z

    :goto_1
    return-void
.end method
