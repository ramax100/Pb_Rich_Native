.class public final Lapp/pbmobile/nativo/PbSelfPatch;
.super Ljava/lang/Object;


# static fields
.field private static fAuto:Z

.field private static fDrop:Z

.field private static fJump:Z

.field private static fRange:Z

.field private static fRate:Z

.field private static fSpeed:Z

.field private static fSway:Z

.field private static fZoom:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/content/Context;)V
    .locals 15

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, "cache"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    invoke-static {p0}, Lapp/pbmobile/nativo/PbSelfPatch;->readCfg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ammo"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    const-string v3, "rapid"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    const-string v3, "recoil"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    const-string v3, "spread"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    or-int/2addr v10, v3

    const-string v3, "reload"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    const-string v3, "speed"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v12

    const-string v3, "smoke"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v13

    const-string v3, "flash"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    or-int/2addr v13, v3

    const-string v3, "noswitch"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    const-string v3, "nodrop"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fDrop:Z

    const-string v3, "infrange"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fRange:Z

    const-string v3, "autofire_all"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fAuto:Z

    const-string v3, "rate"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fRate:Z

    const-string v3, "jump"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fJump:Z

    const-string v3, "zoom"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fZoom:Z

    const-string v3, "sway"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fSway:Z

    const-string v3, "speed"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    const-string v3, "speed2"

    invoke-static {v2, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->has1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    or-int/2addr v3, v4

    sput-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fSpeed:Z

    const-string v3, "norm/st__static_game_weapons.json"

    invoke-static {p0, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->readAssetStr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v8, :cond_0

    const-string v3, "\"mag\":[0-9]+"

    const-string v4, "\"mag\":9999"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"max\":[0-9]+"

    const-string v4, "\"max\":999999"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"magLeft\":[0-9]+"

    const-string v4, "\"magLeft\":9999"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"bulletLeft\":[0-9]+"

    const-string v4, "\"bulletLeft\":9999"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    if-eqz v9, :cond_1

    const-string v3, "\"delay\":[0-9.]+"

    const-string v4, "\"delay\":0.001"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"autoDelay\":[0-9.]+"

    const-string v4, "\"autoDelay\":0.001"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-eqz v10, :cond_2

    const-string v3, "\"rec\":\\{[^}]*\\}"

    const-string v4, "\"rec\":{\"vA\":0,\"vMax\":0,\"hA\":0,\"hMax\":0,\"hCount\":0,\"dev\":0,\"devMax\":0}"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"dev\":[0-9.]+"

    const-string v4, "\"dev\":0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"devMax\":[0-9.]+"

    const-string v4, "\"devMax\":0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    if-eqz v11, :cond_3

    const-string v3, "\"reloadTime\":[0-9.]+"

    const-string v4, "\"reloadTime\":0.01"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"loadBulletTime\":[0-9.]+"

    const-string v4, "\"loadBulletTime\":0.01"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3
    sget-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fDrop:Z

    if-eqz v3, :cond_4

    const-string v3, "\"dpd\":[0-9.]+"

    const-string v4, "\"dpd\":0.0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_4
    sget-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fRange:Z

    if-eqz v3, :cond_5

    const-string v3, "\"range\":[0-9.]+"

    const-string v4, "\"range\":9999.0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_5
    sget-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fAuto:Z

    if-eqz v3, :cond_6

    const-string v3, "\"auto\":[0-9]+,"

    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"fireType\":"

    const-string v4, "\"auto\":0,\"fireType\":"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"bolt\":[0-9]+"

    const-string v4, "\"bolt\":0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"pump\":[0-9]+"

    const-string v4, "\"pump\":0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"dev\":[0-9.]+"

    const-string v4, "\"dev\":0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"devMax\":[0-9.]+"

    const-string v4, "\"devMax\":0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"trigger\":[0-9]+"

    const-string v4, "\"trigger\":1"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_6
    sget-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fRate:Z

    if-eqz v3, :cond_7

    const-string v3, "\"delay\":[0-9.]+"

    const-string v4, "\"delay\":0.001"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"autoDelay\":[0-9.]+"

    const-string v4, "\"autoDelay\":0.001"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"delay2\":[0-9.]+"

    const-string v4, "\"delay2\":0.001"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"autoDelay\":[0-9.]+,"

    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"fireType\":"

    const-string v4, "\"autoDelay\":0.001,\"fireType\":"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_7
    sget-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fZoom:Z

    if-eqz v3, :cond_8

    const-string v3, "\"camSync\":[0-9.]+"

    const-string v4, "\"camSync\":0.0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"fastZoom\":[0-9.]+"

    const-string v4, "\"fastZoom\":1.0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"fastZoom\":null"

    const-string v4, "\"fastZoom\":1.0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_8
    const-string v3, "st__static_game_weapons.json"

    invoke-static {v1, v3, v0}, Lapp/pbmobile/nativo/PbSelfPatch;->writeStr(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "patch/st__static_game_weapons.json.etag"

    invoke-static {p0, v3, v1}, Lapp/pbmobile/nativo/PbSelfPatch;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    if-eqz v10, :cond_9

    const-string v3, "patch/st__static_game_recoil_extra.json"

    goto :goto_0

    :cond_9
    const-string v3, "norm/st__static_game_recoil_extra.json"

    :goto_0
    invoke-static {p0, v3, v1}, Lapp/pbmobile/nativo/PbSelfPatch;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    const-string v3, "patch/st__static_game_recoil_extra.json.etag"

    invoke-static {p0, v3, v1}, Lapp/pbmobile/nativo/PbSelfPatch;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    if-eqz v12, :cond_a

    const-string v3, "patch/st__static_game_charas.json"

    goto :goto_1

    :cond_a
    const-string v3, "norm/st__static_game_charas.json"

    :goto_1
    invoke-static {p0, v3, v1}, Lapp/pbmobile/nativo/PbSelfPatch;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    const-string v3, "patch/st__static_game_charas.json.etag"

    invoke-static {p0, v3, v1}, Lapp/pbmobile/nativo/PbSelfPatch;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    sget-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fJump:Z

    sget-boolean v4, Lapp/pbmobile/nativo/PbSelfPatch;->fSpeed:Z

    or-int/2addr v3, v4

    if-eqz v3, :cond_d

    const-string v3, "st__static_game_charas.json"

    invoke-static {v1, v3}, Lapp/pbmobile/nativo/PbSelfPatch;->readFileStr(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fJump:Z

    if-eqz v3, :cond_b

    const-string v3, "\"jump\":[0-9.]+"

    const-string v4, "\"jump\":9.5"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"jumpTime\":[0-9.]+"

    const-string v4, "\"jumpTime\":0.15"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"accel\":[0-9.]+"

    const-string v4, "\"accel\":2.5"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_b
    sget-boolean v3, Lapp/pbmobile/nativo/PbSelfPatch;->fSpeed:Z

    if-eqz v3, :cond_c

    const-string v3, "\"run\":\\[[0-9.]*,[0-9.]*,[0-9.]*,[0-9.]*\\]"

    const-string v4, "\"run\":[22.0,22.0,22.0,22.0]"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"walk\":\\[[0-9.]*,[0-9.]*,[0-9.]*,[0-9.]*\\]"

    const-string v4, "\"walk\":[16.0,16.0,16.0,16.0]"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\"accel\":[0-9.]+"

    const-string v4, "\"accel\":3.0"

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_c
    const-string v3, "st__static_game_charas.json"

    invoke-static {v1, v3, v0}, Lapp/pbmobile/nativo/PbSelfPatch;->writeStr(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    if-eqz v13, :cond_e

    const-string v3, "patch/st__static_game_fx_effects.json"

    goto :goto_2

    :cond_e
    const-string v3, "norm/st__static_game_fx_effects.json"

    :goto_2
    invoke-static {p0, v3, v1}, Lapp/pbmobile/nativo/PbSelfPatch;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    const-string v3, "patch/st__static_game_fx_effects.json.etag"

    invoke-static {p0, v3, v1}, Lapp/pbmobile/nativo/PbSelfPatch;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    if-eqz v14, :cond_f

    const-string v3, "patch/st__static_game_weapon_anims.json"

    goto :goto_3

    :cond_f
    const-string v3, "norm/st__static_game_weapon_anims.json"

    :goto_3
    invoke-static {p0, v3, v1}, Lapp/pbmobile/nativo/PbSelfPatch;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    const-string v3, "patch/st__static_game_weapon_anims.json.etag"

    invoke-static {p0, v3, v1}, Lapp/pbmobile/nativo/PbSelfPatch;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    # Mirror the patched JSON into files/pbpatch/ (a dir the game downloader
    # never touches). The native pbmod2 hook redirects the engine's asset
    # opens to this dir, so the patches survive the server re-download.
    invoke-static {p0, v1}, Lapp/pbmobile/nativo/PbSelfPatch;->mirrorToPatchDir(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method

.method private static mirrorToPatchDir(Landroid/content/Context;Ljava/io/File;)V
    .locals 9

    :try_start_m
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, "pbpatch"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    const/4 v0, 0x5

    new-array v2, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v3, "st__static_game_weapons.json"

    aput-object v3, v2, v0

    const/4 v0, 0x1

    const-string v3, "st__static_game_charas.json"

    aput-object v3, v2, v0

    const/4 v0, 0x2

    const-string v3, "st__static_game_recoil_extra.json"

    aput-object v3, v2, v0

    const/4 v0, 0x3

    const-string v3, "st__static_game_fx_effects.json"

    aput-object v3, v2, v0

    const/4 v0, 0x4

    const-string v3, "st__static_game_weapon_anims.json"

    aput-object v3, v2, v0

    array-length v3, v2

    const/4 v0, 0x0

    :goto_m0
    if-ge v0, v3, :cond_m2

    aget-object v4, v2, v0

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_m1

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v4, 0x2000

    new-array v4, v4, [B

    :goto_m1
    invoke-virtual {v7, v4}, Ljava/io/FileInputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_m0

    const/4 v6, 0x0

    invoke-virtual {v8, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_m1

    :cond_m0
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    :cond_m1
    add-int/lit8 v0, v0, 0x1

    goto :goto_m0

    :cond_m2
    :try_end_m
    .catch Ljava/lang/Throwable; {:try_start_m .. :try_end_m} :catch_m

    goto :goto_mdone

    :catch_m
    move-exception v0

    :goto_mdone
    return-void
.end method

.method private static copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V
    .locals 8

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x2f

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v4, 0x2000

    new-array v4, v4, [B

    :goto_1
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_2

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v5, :cond_1

    aget-byte v7, v4, v6

    xor-int/lit8 v7, v7, 0x5a

    int-to-byte v7, v7

    aput-byte v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    :cond_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static has1(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "=1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method private static readAssetStr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :goto_0
    const/16 v2, 0x2000

    new-array v2, v2, [B

    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_0

    aget-byte v5, v2, v4

    xor-int/lit8 v5, v5, 0x5a

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string v0, ""

    return-object v0
.end method

.method private static readCfg(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    :try_start_0
    const-string v1, "cheat.cfg"

    invoke-virtual {p0, v1}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v1

    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :goto_0
    const/16 v3, 0x400

    new-array v3, v3, [B

    invoke-virtual {v1, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method private static readFileStr(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :goto_0
    const/16 v4, 0x2000

    new-array v4, v4, [B

    invoke-virtual {v2, v4}, Ljava/io/FileInputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_0

    const/4 p1, 0x0

    invoke-virtual {v3, v4, p1, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string v0, ""

    return-object v0
.end method

.method private static writeStr(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const-string v2, "UTF-8"

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
