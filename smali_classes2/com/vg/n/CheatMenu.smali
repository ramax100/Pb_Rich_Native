.class public Lcom/vg/n/CheatMenu;
.super Ljava/lang/Object;
.source "CheatMenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vg/n/CheatMenu$MenuService;
    }
.end annotation


# static fields
.field public static final KEYS:[Ljava/lang/String;

.field public static LABELS:[Ljava/lang/String; = null

.field public static final PREFS:Ljava/lang/String; = "pbcheat"


# direct methods
.method static constructor <clinit>()V
    .locals 18

    const-string v0, "wh"

    const-string v1, "recoil"

    const-string v2, "spread"

    const-string v3, "ammo"

    const-string v4, "rapid"

    const-string v5, "reload"

    const-string v6, "smoke"

    const-string v7, "flash"

    const-string v8, "chams"

    const-string v9, "speed"

    const-string v10, "noswitch"

    const-string v11, "nodrop"

    const-string v12, "infrange"

    const-string v13, "autofire_all"

    const-string v14, "rate"

    const-string v15, "jump"

    const-string v16, "zoom"

    const-string v17, "speed2"

    filled-new-array/range {v0 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vg/n/CheatMenu;->KEYS:[Ljava/lang/String;

    const-string v0, "Wallhack"

    const-string v1, "No Recoil"

    const-string v2, "No Spread"

    const-string v3, "Infinite Ammo"

    const-string v4, "Rapid Fire"

    const-string v5, "Fast Reload"

    const-string v6, "Anti Smoke"

    const-string v7, "Anti Flash"

    const-string v8, "Chams"

    const-string v9, "Speed Hack"

    const-string v10, "No Switch Delay"

    const-string v11, "No Bullet Drop"

    const-string v12, "Infinite Range"

    const-string v13, "Auto All Weapons"

    const-string v14, "Extreme Fire Rate"

    const-string v15, "High Jump"

    const-string v16, "Fast Zoom"

    const-string v17, "Speed Boost"

    filled-new-array/range {v0 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vg/n/CheatMenu;->LABELS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isGameProcess()Z
    .locals 4

    const/4 v0, 0x0

    .line 28
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    const-string v2, "/proc/self/cmdline"

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x100

    .line 29
    new-array v2, v2, [B

    .line 30
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 31
    new-instance v1, Ljava/lang/String;

    if-lez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([BII)V

    const-string v2, ":jogo"

    # /proc/self/cmdline normally includes a trailing NUL. Searching for the
    # process suffix instead of endsWith keeps the guard effective on Android.
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cmdline_not_game

    const/4 v0, 0x1

    :cmdline_not_game
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method public static log(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 37
    :try_start_0
    const-string v0, "menu.log"

    const v1, 0x8000

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p0

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 39
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static requestOnly(Landroid/content/Context;)V
    .locals 4

    # Request the overlay permission (if not yet granted) WITHOUT starting the
    # overlay. The cheat menu itself is started later, only inside a match.
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_req1

    return-void

    :cond_req1
    :try_start_req
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "package:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_req
    .catchall {:try_start_req .. :try_end_req} :catchall_req

    return-void

    :catchall_req
    move-exception v0

    return-void
.end method

.method public static stopMenu(Landroid/content/Context;)V
    .locals 2

    # Hide the cheat menu overlay by stopping its service.
    :try_start_stop
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/vg/n/CheatMenu$MenuService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_stop
    .catchall {:try_start_stop .. :try_end_stop} :catchall_stop

    return-void

    :catchall_stop
    move-exception v0

    return-void
.end method

.method public static startInGame(Landroid/content/Context;)V
    .locals 2

    # Start the cheat menu overlay regardless of process. Called from
    # JogoActivity so the menu appears only inside a match. Requires the
    # overlay grant (requested earlier from the launcher Activity).
    :try_start_ig
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_ig

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/vg/n/CheatMenu$MenuService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_ig
    :try_end_ig
    .catchall {:try_start_ig .. :try_end_ig} :catchall_ig

    return-void

    :catchall_ig
    move-exception v0

    return-void
.end method

.method public static requestAndStart(Landroid/content/Context;)V
    .locals 4

    # Only the launcher process owns the overlay service. The native game
    # process is declared as :jogo in the manifest and must not start it.
    invoke-static {}, Lcom/vg/n/CheatMenu;->isGameProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/vg/n/CheatMenu;->startIfAllowed(Landroid/content/Context;)V

    return-void

    :cond_1
    # Ask once during Activity creation. onResume only re-checks the grant,
    # so denying the settings page does not cause a redirect loop.
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "package:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "overlay settings "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/vg/n/CheatMenu;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static startIfAllowed(Landroid/content/Context;)V
    .locals 4

    invoke-static {}, Lcom/vg/n/CheatMenu;->isGameProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    # This is the only method that calls startService, and it re-checks the
    # privileged overlay grant immediately before doing so.
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/vg/n/CheatMenu$MenuService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startService "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/vg/n/CheatMenu;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static applyAsync(Landroid/content/Context;)V
    .locals 2

    # File/asset patching is intentionally off the UI thread. Rapid toggles
    # are serialized by ApplyRunnable so the cache cannot be written by two
    # patch jobs at the same time.
    new-instance v0, Lcom/vg/n/CheatMenu$ApplyRunnable;

    invoke-direct {v0, p0}, Lcom/vg/n/CheatMenu$ApplyRunnable;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static writeCfg(Landroid/content/Context;)V
    .locals 8

    .line 57
    const-string v0, "pbcheat"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 59
    sget-object v3, Lcom/vg/n/CheatMenu;->KEYS:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_0

    aget-object v6, v3, v5

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0x3d

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v7, 0x0

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v6, 0xa

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 61
    :cond_0
    :try_start_0
    const-string v0, "cheat.cfg"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p0

    .line 62
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 63
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
