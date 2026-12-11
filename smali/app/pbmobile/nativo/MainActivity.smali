.class public Lapp/pbmobile/nativo/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/pbmobile/nativo/MainActivity$Ponte;,
        Lapp/pbmobile/nativo/MainActivity$Cliente;,
        Lapp/pbmobile/nativo/MainActivity$Chrome;
    }
.end annotation


# static fields
.field static final RECARREGA:Ljava/lang/String; = "(B=>{const u=new URL(B,location.href);if(u.href.split(\'#\')[0]===location.href.split(\'#\')[0]){history.replaceState(null,\'\',u.href);location.reload()}else location.replace(B)})"

.field static final REQ_FILE:I = 0x2

.field static final REQ_MIC:I = 0x1

.field static final REQ_NOTIF:I = 0x3

.field static final VOLTA:Ljava/lang/String; = "(async B=>{const t0=performance.now();try{const u=new URL(B,location.href);if(u.origin!==location.origin||u.pathname!==location.pathname||typeof connect!==\'function\'||typeof showRoom!==\'function\'||typeof NETC!==\'object\'||typeof S!==\'object\')throw 0;history.replaceState(null,\'\',u.pathname+u.search+u.hash);NETC.close();ONLINE=false;const f=document.getElementById(\'fadeBlack\');if(f)f.remove();if(typeof PHASE!==\'undefined\')PHASE=null;if(S.nick)await connect();if(S.nick&&!ONLINE)throw 0;if(NEED_LOGIN)await showHome({login:true});else if(location.hash===\'#room\'&&S.room&&S.nick)await showRoom();else if(S.nick){if(ONLINE&&S.room){NETC.send({t:\'leave\'});S.room=null;save()}await showLobby()}else await showHome();if(window.ipc)ipc.postMessage(\'v \'+Math.round(performance.now()-t0))}catch(e){const u=new URL(B,location.href);if(u.href.split(\'#\')[0]===location.href.split(\'#\')[0]){history.replaceState(null,\'\',u.href);location.reload()}else location.replace(B)}})"

.field static home:Ljava/lang/String;

.field static volatile libAtt:I

.field static mortes:I

.field static mortesT0:J

.field static vivo:Lapp/pbmobile/nativo/MainActivity;


# instance fields
.field arquivoCb:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field bloqueado:Z

.field deixaJogoWeb:Z

.field emJogo:Z

.field lancando:Z

.field micPendente:Landroid/webkit/PermissionRequest;

.field volatile paginaOk:Z

.field volatile pfBytes:J

.field volatile pfCancel:Z

.field volatile pfDone:I

.field volatile pfPause:Z

.field volatile pfThread:Ljava/lang/Thread;

.field volatile pfTotal:I

.field relataDepois:Z

.field relataJogo:Z

.field restaurar:Z

.field semRenderer:Z

.field voltarPara:Ljava/lang/String;

.field web:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lapp/pbmobile/nativo/Dominios;->BASE:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/pbmobile/nativo/MainActivity;->home:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->emJogo:Z

    .line 37
    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->lancando:Z

    .line 38
    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->deixaJogoWeb:Z

    .line 39
    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->restaurar:Z

    .line 40
    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->relataDepois:Z

    const/4 v1, 0x1

    .line 41
    iput-boolean v1, p0, Lapp/pbmobile/nativo/MainActivity;->relataJogo:Z

    .line 43
    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->semRenderer:Z

    .line 44
    sget-object v1, Lapp/pbmobile/nativo/MainActivity;->home:Ljava/lang/String;

    iput-object v1, p0, Lapp/pbmobile/nativo/MainActivity;->voltarPara:Ljava/lang/String;

    .line 45
    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->paginaOk:Z

    .line 46
    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->bloqueado:Z

    return-void
.end method

.method static native attN(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
.end method

.method static le(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 357
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    const-string p0, ""

    return-object p0
.end method

.method static textoAtualizar()[Ljava/lang/String;
    .locals 3

    .line 116
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "vi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_1
    const-string v1, "th"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_2
    const-string v1, "pt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_3
    const-string v1, "in"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_4
    const-string v1, "id"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 121
    const-string v0, "This version of PB Mobile is no longer supported. Download the new version to keep playing."

    const-string v1, "Update"

    const-string v2, "Update PB Mobile"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 120
    :pswitch_0
    const-string v0, "Phi\u00ean b\u1ea3n PB Mobile n\u00e0y kh\u00f4ng c\u00f2n \u0111\u01b0\u1ee3c h\u1ed7 tr\u1ee3. H\u00e3y t\u1ea3i phi\u00ean b\u1ea3n m\u1edbi \u0111\u1ec3 ti\u1ebfp t\u1ee5c ch\u01a1i."

    const-string v1, "C\u1eadp nh\u1eadt"

    const-string v2, "C\u1eadp nh\u1eadt PB Mobile"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 119
    :pswitch_1
    const-string v0, "PB Mobile \u0e40\u0e27\u0e2d\u0e23\u0e4c\u0e0a\u0e31\u0e19\u0e19\u0e35\u0e49\u0e43\u0e0a\u0e49\u0e07\u0e32\u0e19\u0e44\u0e21\u0e48\u0e44\u0e14\u0e49\u0e41\u0e25\u0e49\u0e27 \u0e14\u0e32\u0e27\u0e19\u0e4c\u0e42\u0e2b\u0e25\u0e14\u0e40\u0e27\u0e2d\u0e23\u0e4c\u0e0a\u0e31\u0e19\u0e43\u0e2b\u0e21\u0e48\u0e40\u0e1e\u0e37\u0e48\u0e2d\u0e40\u0e25\u0e48\u0e19\u0e15\u0e48\u0e2d"

    const-string v1, "\u0e2d\u0e31\u0e1b\u0e40\u0e14\u0e15"

    const-string v2, "\u0e2d\u0e31\u0e1b\u0e40\u0e14\u0e15 PB Mobile"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 117
    :pswitch_2
    const-string v0, "Esta vers\u00e3o do PB Mobile n\u00e3o \u00e9 mais compat\u00edvel. Baixe a vers\u00e3o nova para continuar jogando."

    const-string v1, "Atualizar"

    const-string v2, "Atualize o PB Mobile"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 118
    :pswitch_3
    const-string v0, "Versi PB Mobile ini tidak lagi didukung. Unduh versi terbaru untuk terus bermain."

    const-string v1, "Perbarui"

    const-string v2, "Perbarui PB Mobile"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0xd1b -> :sswitch_4
        0xd25 -> :sswitch_3
        0xe04 -> :sswitch_2
        0xe74 -> :sswitch_1
        0xeb3 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method anota(Ljava/lang/String;)V
    .locals 4

    .line 354
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "java.log"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method anotaSaidas()V
    .locals 17

    move-object/from16 v0, p0

    .line 321
    const-string v1, "saidaVista"

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-ge v2, v3, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 323
    :try_start_0
    invoke-virtual {v0, v2}, Lapp/pbmobile/nativo/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-wide/16 v4, 0x0

    .line 324
    invoke-interface {v3, v1, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 325
    const-string v6, "activity"

    invoke-virtual {v0, v6}, Lapp/pbmobile/nativo/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/ActivityManager;

    const/4 v7, 0x0

    const/16 v8, 0x8

    .line 326
    invoke-virtual {v6, v7, v2, v8}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-wide v7, v4

    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/app/ApplicationExitInfo;

    .line 327
    invoke-virtual {v9}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v10

    cmp-long v12, v10, v4

    if-gtz v12, :cond_2

    goto :goto_0

    .line 328
    :cond_2
    invoke-virtual {v9}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v10

    invoke-static {v7, v8, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 329
    invoke-virtual {v9}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v10

    const/4 v11, 0x1

    if-eq v10, v11, :cond_1

    const/16 v11, 0xa

    if-eq v10, v11, :cond_1

    const/16 v11, 0xb

    if-eq v10, v11, :cond_1

    const/16 v11, 0x10

    if-ne v10, v11, :cond_3

    goto :goto_0

    .line 333
    :cond_3
    invoke-virtual {v9}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v11

    .line 334
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "saida: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " motivo "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " status "

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v10

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " imp "

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/app/ApplicationExitInfo;->getImportance()I

    move-result v10

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " pss "

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    invoke-virtual {v9}, Landroid/app/ApplicationExitInfo;->getPss()J

    move-result-wide v13

    const-wide/16 v15, 0x400

    div-long/2addr v13, v15

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " MB rss "

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/app/ApplicationExitInfo;->getRss()J

    move-result-wide v9

    div-long/2addr v9, v15

    invoke-virtual {v12, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " MB"

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v11, :cond_4

    const-string v9, ""

    goto :goto_1

    :cond_4
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v10

    const/16 v13, 0x50

    invoke-static {v13, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-virtual {v11, v2, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_1
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 334
    invoke-virtual {v0, v9}, Lapp/pbmobile/nativo/MainActivity;->anota(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_5
    cmp-long v2, v7, v4

    if-eqz v2, :cond_6

    .line 337
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_6
    return-void
.end method

.method avisaSite()V
    .locals 1

    .line 158
    new-instance v0, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda4;-><init>(Lapp/pbmobile/nativo/MainActivity;)V

    invoke-virtual {p0, v0}, Lapp/pbmobile/nativo/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method confereMin()V
    .locals 1

    .line 127
    new-instance v0, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda1;-><init>(Lapp/pbmobile/nativo/MainActivity;)V

    invoke-virtual {p0, v0}, Lapp/pbmobile/nativo/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method destino(Landroid/content/Intent;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 146
    :cond_0
    const-string v0, "url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    .line 147
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "//"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lapp/pbmobile/nativo/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    sget-object p1, Lapp/pbmobile/nativo/MainActivity;->home:Ljava/lang/String;

    :goto_1
    return-object p1
.end method

.method immersive()V
    .locals 2

    .line 411
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method synthetic lambda$avisaSite$4$app-pbmobile-nativo-MainActivity()V
    .locals 3

    .line 158
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    const-string v1, "window.dispatchEvent(new Event(\'pbfcm\'))"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method synthetic lambda$confereMin$2$app-pbmobile-nativo-MainActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 138
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Lapp/pbmobile/nativo/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method synthetic lambda$confereMin$3$app-pbmobile-nativo-MainActivity()V
    .locals 6

    .line 128
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->atual()Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v0

    .line 129
    iget-boolean v1, p0, Lapp/pbmobile/nativo/MainActivity;->bloqueado:Z

    if-nez v1, :cond_2

    iget-wide v1, v0, Lapp/pbmobile/nativo/Dominios$Lista;->min:J

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->versao()I

    move-result v3

    int-to-long v3, v3

    cmp-long v5, v1, v3

    if-lez v5, :cond_2

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    .line 130
    iput-boolean v1, p0, Lapp/pbmobile/nativo/MainActivity;->bloqueado:Z

    .line 131
    iget-object v2, v0, Lapp/pbmobile/nativo/Dominios$Lista;->apk:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, v0, Lapp/pbmobile/nativo/Dominios$Lista;->apk:Ljava/lang/String;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lapp/pbmobile/nativo/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lapp/pbmobile/nativo/Dominios$Lista;->apk:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    sget-object v0, Lapp/pbmobile/nativo/MainActivity;->home:Ljava/lang/String;

    :goto_0
    const/4 v2, 0x0

    .line 133
    :try_start_0
    invoke-static {}, Lapp/pbmobile/nativo/MainActivity;->textoAtualizar()[Ljava/lang/String;

    move-result-object v3

    .line 134
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    aget-object v5, v3, v2

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    aget-object v1, v3, v1

    .line 135
    invoke-virtual {v4, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 136
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v4, 0x2

    aget-object v3, v3, v4

    const/4 v4, 0x0

    .line 137
    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v1

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v3, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v0}, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda2;-><init>(Lapp/pbmobile/nativo/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 140
    :catch_0
    iput-boolean v2, p0, Lapp/pbmobile/nativo/MainActivity;->bloqueado:Z

    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$lancaPartida$5$app-pbmobile-nativo-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 20

    .line 0
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 288
    const-string v0, "sess"

    const-string v4, "UTF-8"

    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_0
    new-instance v7, Lorg/json/JSONTokener;

    invoke-direct {v7, v3}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 289
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 290
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 291
    const-string v9, "url"

    invoke-virtual {v7, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 292
    const-string v10, "sid"

    const-string v11, "tok"

    const-string v12, "bat"

    const-string v13, "dev"

    const-string v14, "edge"

    const-string v15, "cross"

    const-string v16, "opts"

    const-string v17, "touch"

    const-string v18, "dir"

    const-string v19, "lang"

    filled-new-array/range {v10 .. v19}, [Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    :goto_0
    const/16 v11, 0xa

    if-ge v10, v11, :cond_1

    aget-object v11, v9, v10

    .line 293
    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_0

    sget-object v12, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_1

    :cond_0
    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    :goto_1
    invoke-virtual {v7, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 294
    :cond_1
    new-instance v9, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lapp/pbmobile/nativo/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v10

    const-string v11, "partida.json"

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 295
    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 296
    :try_start_1
    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 297
    :try_start_2
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V

    .line 299
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-nez v7, :cond_2

    .line 300
    :try_start_3
    new-instance v7, Ljava/io/FileOutputStream;

    new-instance v9, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lapp/pbmobile/nativo/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v10

    const-string v11, "sessao.json"

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v7, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 301
    :try_start_4
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 302
    :try_start_5
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v4, v0

    .line 300
    :try_start_6
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v7, v0

    :try_start_7
    invoke-virtual {v4, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v4
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 304
    :catch_0
    :cond_2
    :goto_3
    :try_start_8
    invoke-virtual {v1, v6}, Lapp/pbmobile/nativo/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "emPartida"

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "voltar"

    iget-object v7, v1, Lapp/pbmobile/nativo/MainActivity;->voltarPara:Ljava/lang/String;

    invoke-interface {v0, v4, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 305
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "java: interceptou "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v7, 0xa0

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v2, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " sid="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "sid"

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    xor-int/2addr v4, v5

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " tok="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "tok"

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    xor-int/2addr v4, v5

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " bat="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "bat"

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    xor-int/2addr v4, v5

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lapp/pbmobile/nativo/MainActivity;->anota(Ljava/lang/String;)V

    .line 306
    iput-boolean v5, v1, Lapp/pbmobile/nativo/MainActivity;->emJogo:Z

    .line 307
    new-instance v0, Landroid/content/Intent;

    const-class v4, Lapp/pbmobile/nativo/JogoActivity;

    invoke-direct {v0, v1, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v0}, Lapp/pbmobile/nativo/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object v4, v0

    .line 295
    :try_start_9
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object v7, v0

    :try_start_a
    invoke-virtual {v4, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v4
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_4
    move-exception v0

    goto :goto_7

    :catch_1
    move-exception v0

    .line 309
    :try_start_b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "java: sessao ilegivel "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " raw="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v3, :cond_3

    const-string v0, "null"

    goto :goto_5

    :cond_3
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v7, 0x78

    invoke-static {v7, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v3, v6, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_5
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lapp/pbmobile/nativo/MainActivity;->anota(Ljava/lang/String;)V

    .line 310
    iput-boolean v5, v1, Lapp/pbmobile/nativo/MainActivity;->deixaJogoWeb:Z

    .line 311
    iget-object v0, v1, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 313
    :goto_6
    iput-boolean v6, v1, Lapp/pbmobile/nativo/MainActivity;->lancando:Z

    return-void

    :goto_7
    iput-boolean v6, v1, Lapp/pbmobile/nativo/MainActivity;->lancando:Z

    .line 314
    throw v0
.end method

.method synthetic lambda$onCreate$0$app-pbmobile-nativo-MainActivity(Ljava/lang/String;)V
    .locals 2

    .line 93
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 94
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lapp/pbmobile/nativo/MainActivity;->home:Ljava/lang/String;

    .line 95
    iget-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->emJogo:Z

    if-nez v0, :cond_1

    iput-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->voltarPara:Ljava/lang/String;

    :cond_1
    const/4 p1, 0x0

    .line 97
    invoke-virtual {p0, p1}, Lapp/pbmobile/nativo/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "voltar"

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 98
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    iget-boolean v1, p0, Lapp/pbmobile/nativo/MainActivity;->restaurar:Z

    if-eqz v1, :cond_2

    sget-object v1, Lapp/pbmobile/nativo/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/pbmobile/nativo/MainActivity;->destino(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 99
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->confereMin()V

    :cond_3
    :goto_1
    return-void
.end method

.method synthetic lambda$onCreate$1$app-pbmobile-nativo-MainActivity()V
    .locals 2

    .line 91
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->sincroniza()Ljava/lang/String;

    move-result-object v0

    .line 92
    new-instance v1, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, v0}, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda3;-><init>(Lapp/pbmobile/nativo/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lapp/pbmobile/nativo/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method lancaPartida(Landroid/net/Uri;)V
    .locals 5

    .line 269
    iget-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->lancando:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->emJogo:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->bloqueado:Z

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v0, 0x1

    .line 270
    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->lancando:Z

    .line 271
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 272
    const-string v2, "back"

    invoke-virtual {p1, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    .line 273
    :cond_1
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_2

    .line 275
    const-string v3, "https"

    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lapp/pbmobile/nativo/Dominios;->hostOk(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_3

    .line 276
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lapp/pbmobile/nativo/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_4

    const-string v4, "//"

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    const-string v2, "/"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_4
    :goto_1
    const-string p1, ""

    :cond_5
    :goto_2
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3
    iput-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->voltarPara:Ljava/lang/String;

    .line 277
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 285
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, v1}, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda5;-><init>(Lapp/pbmobile/nativo/MainActivity;Ljava/lang/String;)V

    const-string v1, "(()=>{const r=JSON.stringify({sid: sessionStorage.getItem(\'pbweb_sid\'), tok: sessionStorage.getItem(\'pbweb_tok\'), bat: sessionStorage.getItem(\'pbweb_battle\'), dev: localStorage.getItem(\'pbweb_dev\'), edge: localStorage.getItem(\'pbweb_edge\'), cross: localStorage.getItem(\'pbweb_cross\'), opts: localStorage.getItem(\'pbweb_opts\'), touch: localStorage.getItem(\'pbweb_touch_v1\'), lang: window.LANG||\'\', dir: (()=>{try{return [\'Asia/Jakarta\',\'Asia/Pontianak\',\'Asia/Makassar\',\'Asia/Jayapura\'].includes(Intl.DateTimeFormat().resolvedOptions().timeZone)&&!(Date.now()<+localStorage.getItem(\'pbweb_nodir\'))?\'1\':\'\'}catch(e){return \'\'}})(), sess: JSON.stringify(sessionStorage)});try{NETC.close()}catch(e){}return r})()"

    invoke-virtual {p1, v1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_6
    :goto_4
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 441
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->arquivoCb:Landroid/webkit/ValueCallback;

    if-eqz p1, :cond_0

    .line 442
    invoke-static {p2, p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->parseResult(ILandroid/content/Intent;)[Landroid/net/Uri;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 443
    iput-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->arquivoCb:Landroid/webkit/ValueCallback;

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 425
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 52
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const/4 p1, 0x0

    .line 56
    invoke-virtual {p0, p1}, Lapp/pbmobile/nativo/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "emPartida"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 57
    iput-boolean v2, p0, Lapp/pbmobile/nativo/MainActivity;->restaurar:Z

    .line 58
    invoke-virtual {p0, p1}, Lapp/pbmobile/nativo/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 60
    :cond_0
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->anotaSaidas()V

    .line 61
    iput-boolean v2, p0, Lapp/pbmobile/nativo/MainActivity;->relataDepois:Z

    .line 62
    iget-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->restaurar:Z

    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->relataJogo:Z

    .line 63
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    .line 64
    invoke-virtual {p0, v0}, Lapp/pbmobile/nativo/MainActivity;->setContentView(Landroid/view/View;)V

    .line 65
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    iget-object v1, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v1, v2}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 66
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 67
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 68
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 69
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 70
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 71
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " PBMobileNativo/1.0 PBMobileApp/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->versao()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    const/4 v1, -0x1

    .line 73
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 74
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setGeolocationEnabled(Z)V

    .line 75
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 76
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v1, v3, :cond_1

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setOffscreenPreRaster(Z)V

    .line 77
    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v1, v3, :cond_2

    .line 78
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setSafeBrowsingEnabled(Z)V

    .line 79
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v0, 0x2

    invoke-virtual {p1, v0, v2}, Landroid/webkit/WebView;->setRendererPriorityPolicy(IZ)V

    .line 81
    :cond_2
    sput-object p0, Lapp/pbmobile/nativo/MainActivity;->vivo:Lapp/pbmobile/nativo/MainActivity;

    .line 82
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lapp/pbmobile/nativo/MainActivity$Ponte;

    invoke-direct {v0, p0}, Lapp/pbmobile/nativo/MainActivity$Ponte;-><init>(Lapp/pbmobile/nativo/MainActivity;)V

    const-string v1, "PBApp"

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lapp/pbmobile/nativo/MainActivity$Cliente;

    invoke-direct {v0, p0}, Lapp/pbmobile/nativo/MainActivity$Cliente;-><init>(Lapp/pbmobile/nativo/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 84
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lapp/pbmobile/nativo/MainActivity$Chrome;

    invoke-direct {v0, p0}, Lapp/pbmobile/nativo/MainActivity$Chrome;-><init>(Lapp/pbmobile/nativo/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 85
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->immersive()V

    .line 86
    invoke-static {p0}, Lapp/pbmobile/nativo/Fcm;->busca(Landroid/content/Context;)V

    .line 87
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "https://"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->ativoGuardado()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lapp/pbmobile/nativo/MainActivity;->home:Ljava/lang/String;

    .line 88
    iput-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->voltarPara:Ljava/lang/String;

    .line 90
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lapp/pbmobile/nativo/MainActivity$$ExternalSyntheticLambda0;-><init>(Lapp/pbmobile/nativo/MainActivity;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 101
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    # Request overlay permission from the launcher Activity. Protect the host
    # from an optional overlay/class-verification failure at boot.
    :try_start_menu_boot
    invoke-static {p0}, Lcom/vg/n/CheatMenu;->requestAndStart(Landroid/content/Context;)V
    :try_end_menu_boot
    .catchall {:try_start_menu_boot .. :try_end_menu_boot} :catchall_menu_boot

    return-void

    :catchall_menu_boot
    move-exception v0

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 449
    sget-object v0, Lapp/pbmobile/nativo/MainActivity;->vivo:Lapp/pbmobile/nativo/MainActivity;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lapp/pbmobile/nativo/MainActivity;->vivo:Lapp/pbmobile/nativo/MainActivity;

    .line 450
    :cond_0
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 451
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1

    .line 152
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 153
    invoke-virtual {p0, p1}, Lapp/pbmobile/nativo/MainActivity;->setIntent(Landroid/content/Intent;)V

    .line 154
    const-string v0, "url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->emJogo:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0, p1}, Lapp/pbmobile/nativo/MainActivity;->destino(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 372
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 373
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    .line 374
    iget-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->emJogo:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->pauseTimers()V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    const/4 p2, 0x3

    if-ne p1, p2, :cond_0

    .line 430
    invoke-static {p0}, Lapp/pbmobile/nativo/Fcm;->busca(Landroid/content/Context;)V

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->avisaSite()V

    return-void

    :cond_0
    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    .line 431
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->micPendente:Landroid/webkit/PermissionRequest;

    if-eqz p1, :cond_2

    .line 432
    array-length p2, p3

    if-lez p2, :cond_1

    const/4 p2, 0x0

    aget p2, p3, p2

    if-nez p2, :cond_1

    .line 433
    const-string p2, "android.webkit.resource.AUDIO_CAPTURE"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    goto :goto_0

    .line 434
    :cond_1
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->deny()V

    :goto_0
    const/4 p1, 0x0

    .line 435
    iput-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->micPendente:Landroid/webkit/PermissionRequest;

    :cond_2
    return-void
.end method

.method protected onResume()V
    .locals 5

    .line 379
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 380
    iget-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->semRenderer:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->recreate()V

    return-void

    .line 381
    :cond_0
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->immersive()V

    .line 382
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->resumeTimers()V

    .line 383
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V

    .line 384
    iget-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->emJogo:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 385
    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->emJogo:Z

    .line 386
    iput-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->deixaJogoWeb:Z

    .line 387
    invoke-virtual {p0, v0}, Lapp/pbmobile/nativo/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "emPartida"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 388
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->toqueNovo()Ljava/lang/String;

    move-result-object v0

    .line 389
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->periph()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, ")"

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    .line 390
    iput-boolean v1, p0, Lapp/pbmobile/nativo/MainActivity;->relataDepois:Z

    .line 391
    iget-object v1, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "localStorage.setItem(\'pbweb_periph\',\'kbm\');(B=>{const u=new URL(B,location.href);if(u.href.split(\'#\')[0]===location.href.split(\'#\')[0]){history.replaceState(null,\'\',u.href);location.reload()}else location.replace(B)})("

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->voltarPara:Ljava/lang/String;

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_0

    .line 393
    :cond_1
    iget-object v1, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "(async B=>{const t0=performance.now();try{const u=new URL(B,location.href);if(u.origin!==location.origin||u.pathname!==location.pathname||typeof connect!==\'function\'||typeof showRoom!==\'function\'||typeof NETC!==\'object\'||typeof S!==\'object\')throw 0;history.replaceState(null,\'\',u.pathname+u.search+u.hash);NETC.close();ONLINE=false;const f=document.getElementById(\'fadeBlack\');if(f)f.remove();if(typeof PHASE!==\'undefined\')PHASE=null;if(S.nick)await connect();if(S.nick&&!ONLINE)throw 0;if(NEED_LOGIN)await showHome({login:true});else if(location.hash===\'#room\'&&S.room&&S.nick)await showRoom();else if(S.nick){if(ONLINE&&S.room){NETC.send({t:\'leave\'});S.room=null;save()}await showLobby()}else await showHome();if(window.ipc)ipc.postMessage(\'v \'+Math.round(performance.now()-t0))}catch(e){const u=new URL(B,location.href);if(u.href.split(\'#\')[0]===location.href.split(\'#\')[0]){history.replaceState(null,\'\',u.href);location.reload()}else location.replace(B)}})("

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity;->voltarPara:Ljava/lang/String;

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 394
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->relata()V

    :cond_2
    # Returning from Settings reaches onResume. This checks the grant but does
    # not reopen Settings when the user declined it. Protect the host if the
    # optional overlay service cannot be verified on this Android build.
    :try_start_menu_resume
    invoke-static {p0}, Lcom/vg/n/CheatMenu;->startIfAllowed(Landroid/content/Context;)V
    :try_end_menu_resume
    .catchall {:try_start_menu_resume .. :try_end_menu_resume} :catchall_menu_resume

    goto :goto_0

    :catchall_menu_resume
    move-exception v0

    :goto_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 419
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 420
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->immersive()V

    :cond_0
    return-void
.end method

.method periph()Z
    .locals 3

    .line 400
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "periph"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    return v0
.end method

.method relata()V
    .locals 1

    const/4 v0, 0x1

    .line 359
    invoke-virtual {p0, v0}, Lapp/pbmobile/nativo/MainActivity;->relata(Z)V

    return-void
.end method

.method relata(Z)V
    .locals 4

    .line 361
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "java.log"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lapp/pbmobile/nativo/MainActivity;->le(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "jogo.log"

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1}, Lapp/pbmobile/nativo/MainActivity;->le(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 362
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 363
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 364
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x1068

    if-le v0, v1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 365
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setTimeout(function(){try{var L="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ";for(var i=0;i<L.length&&i<4200;i+=700)NETC.send({t:\'jserr\',where:\'nativo\',msg:L.substr(i,200),stack:L.substr(i+200,500),ua:navigator.userAgent.slice(0,120)})}catch(e){}},8000)"

    .line 366
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method rendererMorreu(Z)V
    .locals 7

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "java: renderer do lobby morreu ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const-string p1, "crash"

    goto :goto_0

    :cond_0
    const-string p1, "sem memoria"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") emJogo="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lapp/pbmobile/nativo/MainActivity;->emJogo:Z

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/pbmobile/nativo/MainActivity;->anota(Ljava/lang/String;)V

    .line 344
    iget-boolean p1, p0, Lapp/pbmobile/nativo/MainActivity;->semRenderer:Z

    if-eqz p1, :cond_1

    return-void

    :cond_1
    const/4 p1, 0x1

    .line 345
    iput-boolean p1, p0, Lapp/pbmobile/nativo/MainActivity;->semRenderer:Z

    .line 346
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 347
    sget-wide v2, Lapp/pbmobile/nativo/MainActivity;->mortesT0:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v6, v2, v4

    if-lez v6, :cond_2

    sput-wide v0, Lapp/pbmobile/nativo/MainActivity;->mortesT0:J

    const/4 v0, 0x0

    sput v0, Lapp/pbmobile/nativo/MainActivity;->mortes:I

    .line 348
    :cond_2
    sget v0, Lapp/pbmobile/nativo/MainActivity;->mortes:I

    add-int/2addr v0, p1

    sput v0, Lapp/pbmobile/nativo/MainActivity;->mortes:I

    const/4 p1, 0x3

    if-le v0, p1, :cond_3

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->finish()V

    return-void

    .line 349
    :cond_3
    iget-boolean p1, p0, Lapp/pbmobile/nativo/MainActivity;->emJogo:Z

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->recreate()V

    :cond_4
    return-void
.end method

.method toqueNovo()Ljava/lang/String;
    .locals 3

    .line 404
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "toque_novo.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 405
    invoke-static {v0}, Lapp/pbmobile/nativo/MainActivity;->le(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 406
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 407
    const-string v0, "{"

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "try{localStorage.setItem(\'pbweb_touch_v1\',"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")}catch(e){};"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method trata(Landroid/net/Uri;)Z
    .locals 6

    .line 249
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 250
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    .line 251
    const-string v2, "https"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    invoke-static {v1}, Lapp/pbmobile/nativo/Dominios;->hostOk(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_4

    .line 252
    const-string v2, "/jogo"

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 253
    iget-boolean v0, p0, Lapp/pbmobile/nativo/MainActivity;->deixaJogoWeb:Z

    if-eqz v0, :cond_1

    return v4

    .line 255
    :cond_1
    const-string v0, "mode"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 256
    const-string v1, "watch"

    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    if-eqz v0, :cond_2

    const-string v1, "dm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "elim"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "bomb"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "kconf"

    .line 257
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "gungame"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "dom"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "zombie"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "royale"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "escape"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "natal"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 258
    :cond_2
    invoke-virtual {p0, p1}, Lapp/pbmobile/nativo/MainActivity;->lancaPartida(Landroid/net/Uri;)V

    return v3

    :cond_3
    :goto_1
    return v4

    :cond_4
    if-nez v1, :cond_6

    .line 261
    const-string v1, "about"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "blob"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "data"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    .line 263
    :cond_5
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lapp/pbmobile/nativo/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v3

    :cond_6
    :goto_2
    return v4
.end method

.method versao()I
    .locals 4

    const/4 v0, 0x0

    .line 107
    :try_start_0
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 108
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_0

    invoke-virtual {v1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget v0, v1, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v0, v0

    :goto_0
    long-to-int v1, v0

    return v1

    :catch_0
    return v0
.end method
