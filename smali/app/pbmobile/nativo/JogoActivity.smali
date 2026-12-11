.class public Lapp/pbmobile/nativo/JogoActivity;
.super Landroid/app/NativeActivity;
.source "JogoActivity.java"


# instance fields
.field capturar:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Landroid/app/NativeActivity;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lapp/pbmobile/nativo/JogoActivity;->capturar:Z

    return-void
.end method


# virtual methods
.method aplicaCaptura()V
    .locals 2

    .line 50
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    return-void

    .line 51
    :cond_0
    iget-boolean v0, p0, Lapp/pbmobile/nativo/JogoActivity;->capturar:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lapp/pbmobile/nativo/JogoActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestPointerCapture()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lapp/pbmobile/nativo/JogoActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->releasePointerCapture()V

    :goto_0
    return-void
.end method

.method public captura(Z)V
    .locals 1

    .line 30
    new-instance v0, Lapp/pbmobile/nativo/JogoActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lapp/pbmobile/nativo/JogoActivity$$ExternalSyntheticLambda0;-><init>(Lapp/pbmobile/nativo/JogoActivity;Z)V

    invoke-virtual {p0, v0}, Lapp/pbmobile/nativo/JogoActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public disp()I
    .locals 11

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 35
    :try_start_0
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v2

    array-length v3, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v4, v3, :cond_7

    :try_start_1
    aget v7, v2, v4

    .line 36
    invoke-static {v7}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v7

    if-eqz v7, :cond_6

    .line 37
    invoke-virtual {v7}, Landroid/view/InputDevice;->isVirtual()Z

    move-result v8

    if-eqz v8, :cond_0

    goto :goto_2

    .line 38
    :cond_0
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1d

    if-lt v8, v9, :cond_1

    invoke-virtual {v7}, Landroid/view/InputDevice;->isExternal()Z

    move-result v8

    if-eqz v8, :cond_1

    const/4 v8, 0x1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    .line 39
    :goto_1
    invoke-virtual {v7}, Landroid/view/InputDevice;->getSources()I

    move-result v9

    if-eqz v8, :cond_2

    .line 40
    invoke-virtual {v7}, Landroid/view/InputDevice;->getKeyboardType()I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v10, 0x2

    if-ne v7, v10, :cond_2

    or-int/lit8 v5, v5, 0x1

    :cond_2
    and-int/lit16 v7, v9, 0x2002

    const/16 v10, 0x2002

    if-ne v7, v10, :cond_3

    or-int/lit8 v5, v5, 0x2

    :cond_3
    and-int/lit16 v7, v9, 0x1002

    const/16 v10, 0x1002

    if-ne v7, v10, :cond_4

    add-int/lit8 v6, v6, 0x1

    if-eqz v8, :cond_4

    or-int/lit8 v5, v5, 0x4

    :cond_4
    and-int/lit16 v7, v9, 0x401

    const/16 v8, 0x401

    if-eq v7, v8, :cond_5

    const v7, 0x1000010

    and-int v8, v9, v7

    if-ne v8, v7, :cond_6

    :cond_5
    or-int/lit8 v5, v5, 0x10

    :cond_6
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    nop

    move v1, v5

    goto :goto_3

    :catchall_1
    nop

    const/4 v6, 0x0

    :goto_3
    move v5, v1

    :cond_7
    if-le v6, v0, :cond_8

    or-int/lit8 v5, v5, 0x8

    :cond_8
    return v5
.end method

.method imersivo()V
    .locals 2

    .line 55
    invoke-virtual {p0}, Lapp/pbmobile/nativo/JogoActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method synthetic lambda$captura$0$app-pbmobile-nativo-JogoActivity(Z)V
    .locals 0

    .line 30
    iput-boolean p1, p0, Lapp/pbmobile/nativo/JogoActivity;->capturar:Z

    invoke-virtual {p0}, Lapp/pbmobile/nativo/JogoActivity;->aplicaCaptura()V

    return-void
.end method

.method static native pbmod2Rehook()V
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 14
    invoke-super {p0, p1}, Landroid/app/NativeActivity;->onCreate(Landroid/os/Bundle;)V

    # NativeActivity.onCreate loaded libpbnativo above. Re-run the pbmod2
    # file-redirect hook now so it patches the freshly loaded engine's GOT,
    # making the 17 JSON-based cheats take effect like the native wallhack.
    :try_start_rehook
    invoke-static {}, Lapp/pbmobile/nativo/JogoActivity;->pbmod2Rehook()V
    :try_end_rehook
    .catch Ljava/lang/Throwable; {:try_start_rehook .. :try_end_rehook} :catch_rehook

    goto :after_rehook

    :catch_rehook
    move-exception v0

    :after_rehook

    .line 15
    invoke-virtual {p0}, Lapp/pbmobile/nativo/JogoActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x480

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 16
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_0

    .line 17
    invoke-virtual {p0}, Lapp/pbmobile/nativo/JogoActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 v0, 0x1

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 18
    :cond_0
    invoke-virtual {p0}, Lapp/pbmobile/nativo/JogoActivity;->imersivo()V

    # Show the cheat menu overlay only now that we are inside a match. The
    # MenuService runs in this same :jogo process so it layers above the game.
    :try_start_menu
    invoke-static {p0}, Lcom/vg/n/CheatMenu;->startInGame(Landroid/content/Context;)V
    :try_end_menu
    .catch Ljava/lang/Throwable; {:try_start_menu .. :try_end_menu} :catch_menu

    goto :after_menu

    :catch_menu
    move-exception v0

    :after_menu
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    # Leaving the match: hide the cheat menu overlay again.
    :try_start_md
    invoke-static {p0}, Lcom/vg/n/CheatMenu;->stopMenu(Landroid/content/Context;)V
    :try_end_md
    .catch Ljava/lang/Throwable; {:try_start_md .. :try_end_md} :catch_md

    goto :after_md

    :catch_md
    move-exception v0

    :after_md
    invoke-super {p0}, Landroid/app/NativeActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 22
    invoke-super {p0}, Landroid/app/NativeActivity;->onResume()V

    invoke-virtual {p0}, Lapp/pbmobile/nativo/JogoActivity;->imersivo()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 25
    invoke-super {p0, p1}, Landroid/app/NativeActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lapp/pbmobile/nativo/JogoActivity;->imersivo()V

    invoke-virtual {p0}, Lapp/pbmobile/nativo/JogoActivity;->aplicaCaptura()V

    :cond_0
    return-void
.end method
