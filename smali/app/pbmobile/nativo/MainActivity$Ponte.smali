.class Lapp/pbmobile/nativo/MainActivity$Ponte;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/pbmobile/nativo/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Ponte"
.end annotation


# instance fields
.field final a:Lapp/pbmobile/nativo/MainActivity;


# direct methods
.method constructor <init>(Lapp/pbmobile/nativo/MainActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    return-void
.end method


# virtual methods
.method public askNotif()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 171
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean v0, v0, Lapp/pbmobile/nativo/MainActivity;->paginaOk:Z

    if-eqz v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-static {v0}, Lapp/pbmobile/nativo/Fcm;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "pediu"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 172
    :cond_0
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-static {v0}, Lapp/pbmobile/nativo/Fcm;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 173
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    new-instance v1, Lapp/pbmobile/nativo/MainActivity$Ponte$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lapp/pbmobile/nativo/MainActivity$Ponte$$ExternalSyntheticLambda1;-><init>(Lapp/pbmobile/nativo/MainActivity$Ponte;)V

    invoke-virtual {v0, v1}, Lapp/pbmobile/nativo/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public att(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 222
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean v0, v0, Lapp/pbmobile/nativo/MainActivity;->paginaOk:Z

    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x80

    if-gt v0, v1, :cond_3

    sget v0, Lapp/pbmobile/nativo/MainActivity;->libAtt:I

    if-gez v0, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    :try_start_0
    const-class v0, Lapp/pbmobile/nativo/MainActivity$Ponte;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget v1, Lapp/pbmobile/nativo/MainActivity;->libAtt:I

    if-nez v1, :cond_1

    const-string v1, "pbnativo"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v1, 0x1

    sput v1, Lapp/pbmobile/nativo/MainActivity;->libAtt:I

    :cond_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 225
    :try_start_2
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-virtual {v0}, Lapp/pbmobile/nativo/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lapp/pbmobile/nativo/MainActivity;->attN(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    .line 226
    const-string p1, ""
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_2
    return-object p1

    :catchall_0
    move-exception p1

    .line 224
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    const/4 p1, -0x1

    .line 227
    sput p1, Lapp/pbmobile/nativo/MainActivity;->libAtt:I

    const-string p1, ""

    return-object p1

    .line 222
    :cond_3
    :goto_0
    const-string p1, ""

    return-object p1
.end method

.method public fcmToken()Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 166
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean v0, v0, Lapp/pbmobile/nativo/MainActivity;->paginaOk:Z

    const-string v1, ""

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-static {v0}, Lapp/pbmobile/nativo/Fcm;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_0
    return-object v1
.end method

.method synthetic lambda$askNotif$0$app-pbmobile-nativo-MainActivity$Ponte()V
    .locals 3

    .line 174
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, v1}, Lapp/pbmobile/nativo/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 175
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lapp/pbmobile/nativo/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$prefetch$1$app-pbmobile-nativo-MainActivity$Ponte(Ljava/lang/String;Ljava/io/File;)V
    .locals 17

    .line 0
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 188
    const-string v2, "_"

    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    move-object/from16 v4, p1

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 189
    iget-object v4, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    iput v5, v4, Lapp/pbmobile/nativo/MainActivity;->pfTotal:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 190
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_8

    iget-object v6, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean v6, v6, Lapp/pbmobile/nativo/MainActivity;->pfCancel:Z

    if-nez v6, :cond_8

    .line 191
    :catch_0
    :goto_1
    iget-object v6, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean v6, v6, Lapp/pbmobile/nativo/MainActivity;->pfPause:Z

    if-eqz v6, :cond_0

    iget-object v6, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean v6, v6, Lapp/pbmobile/nativo/MainActivity;->pfCancel:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    if-nez v6, :cond_0

    const-wide/16 v6, 0x12c

    :try_start_1
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_1

    .line 192
    :cond_0
    :try_start_2
    iget-object v6, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean v6, v6, Lapp/pbmobile/nativo/MainActivity;->pfCancel:Z

    if-eqz v6, :cond_1

    goto/16 :goto_7

    .line 193
    :cond_1
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 194
    const-string v7, "api"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "u"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 195
    const-string v8, "\\?"

    invoke-virtual {v6, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    aget-object v8, v8, v4

    const/16 v9, 0x2f

    invoke-virtual {v8, v9}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v9

    const/4 v10, 0x1

    add-int/2addr v9, v10

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 196
    new-instance v9, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v1, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 197
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v11

    const-wide/16 v12, 0x0

    if-eqz v11, :cond_2

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v14

    cmp-long v11, v14, v12

    if-lez v11, :cond_2

    iget-object v6, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget v7, v6, Lapp/pbmobile/nativo/MainActivity;->pfDone:I

    add-int/2addr v7, v10

    iput v7, v6, Lapp/pbmobile/nativo/MainActivity;->pfDone:I

    iget-object v6, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-wide v7, v6, Lapp/pbmobile/nativo/MainActivity;->pfBytes:J

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v9

    add-long/2addr v7, v9

    iput-wide v7, v6, Lapp/pbmobile/nativo/MainActivity;->pfBytes:J
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    move/from16 v16, v5

    goto/16 :goto_6

    .line 199
    :cond_2
    :try_start_3
    new-instance v11, Ljava/net/URL;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v15, Lapp/pbmobile/nativo/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "/"

    invoke-virtual {v6, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_3

    invoke-virtual {v6, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    :cond_3
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v11, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v6

    check-cast v6, Ljava/net/HttpURLConnection;

    const/16 v11, 0x3a98

    .line 200
    invoke-virtual {v6, v11}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v11, 0x9c40

    invoke-virtual {v6, v11}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 201
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v11

    const/16 v14, 0xc8

    if-ne v11, v14, :cond_7

    .line 202
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v11

    .line 203
    new-instance v14, Ljava/io/File;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".tmp"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v14, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 204
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v14}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v8, 0x10000

    .line 205
    new-array v8, v8, [B

    .line 206
    :goto_2
    invoke-virtual {v11, v8}, Ljava/io/InputStream;->read([B)I

    move-result v15

    if-lez v15, :cond_5

    iget-object v10, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean v10, v10, Lapp/pbmobile/nativo/MainActivity;->pfCancel:Z

    if-eqz v10, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v7, v8, v4, v15}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move/from16 v16, v5

    int-to-long v4, v15

    add-long/2addr v12, v4

    move/from16 v5, v16

    const/4 v4, 0x0

    const/4 v10, 0x1

    goto :goto_2

    :cond_5
    :goto_3
    move/from16 v16, v5

    .line 207
    :try_start_4
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    .line 208
    iget-object v4, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean v4, v4, Lapp/pbmobile/nativo/MainActivity;->pfCancel:Z

    if-eqz v4, :cond_6

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    goto :goto_4

    :cond_6
    invoke-virtual {v14, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    iget-object v4, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-wide v7, v4, Lapp/pbmobile/nativo/MainActivity;->pfBytes:J

    add-long/2addr v7, v12

    iput-wide v7, v4, Lapp/pbmobile/nativo/MainActivity;->pfBytes:J

    goto :goto_4

    :cond_7
    move/from16 v16, v5

    .line 210
    :goto_4
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_5

    :catch_1
    move/from16 v16, v5

    .line 212
    :catch_2
    :goto_5
    :try_start_5
    iget-object v4, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget v5, v4, Lapp/pbmobile/nativo/MainActivity;->pfDone:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    iput v5, v4, Lapp/pbmobile/nativo/MainActivity;->pfDone:I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    :goto_6
    add-int/lit8 v5, v16, 0x1

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 215
    :catch_3
    :cond_8
    :goto_7
    iget-object v1, v0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    const/4 v2, 0x0

    iput-object v2, v1, Lapp/pbmobile/nativo/MainActivity;->pfThread:Ljava/lang/Thread;

    return-void
.end method

.method public prefetch(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 183
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-object v0, v0, Lapp/pbmobile/nativo/MainActivity;->pfThread:Ljava/lang/Thread;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-object v0, v0, Lapp/pbmobile/nativo/MainActivity;->pfThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iput-boolean v1, p1, Lapp/pbmobile/nativo/MainActivity;->pfPause:Z

    return-void

    .line 184
    :cond_0
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iput-boolean v1, v0, Lapp/pbmobile/nativo/MainActivity;->pfPause:Z

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iput-boolean v1, v0, Lapp/pbmobile/nativo/MainActivity;->pfCancel:Z

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iput v1, v0, Lapp/pbmobile/nativo/MainActivity;->pfDone:I

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lapp/pbmobile/nativo/MainActivity;->pfBytes:J

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iput v1, v0, Lapp/pbmobile/nativo/MainActivity;->pfTotal:I

    .line 185
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-virtual {v1}, Lapp/pbmobile/nativo/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "cache"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 186
    iget-object v1, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lapp/pbmobile/nativo/MainActivity$Ponte$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1, v0}, Lapp/pbmobile/nativo/MainActivity$Ponte$$ExternalSyntheticLambda0;-><init>(Lapp/pbmobile/nativo/MainActivity$Ponte;Ljava/lang/String;Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v2, v1, Lapp/pbmobile/nativo/MainActivity;->pfThread:Ljava/lang/Thread;

    .line 217
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-object p1, p1, Lapp/pbmobile/nativo/MainActivity;->pfThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public prefetchCancel()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 230
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lapp/pbmobile/nativo/MainActivity;->pfCancel:Z

    return-void
.end method

.method public prefetchPause()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 229
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lapp/pbmobile/nativo/MainActivity;->pfPause:Z

    return-void
.end method

.method public prefetchStatus()Ljava/lang/String;
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 233
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-object v0, v0, Lapp/pbmobile/nativo/MainActivity;->pfThread:Ljava/lang/Thread;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-object v0, v0, Lapp/pbmobile/nativo/MainActivity;->pfThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 235
    :goto_0
    :try_start_0
    iget-object v3, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    const-string v4, "connectivity"

    invoke-virtual {v3, v4}, Lapp/pbmobile/nativo/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    .line 236
    invoke-virtual {v3}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 237
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->getType()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v3, v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    move v2, v1

    .line 239
    :catch_0
    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "run"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "pause"

    iget-object v3, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean v3, v3, Lapp/pbmobile/nativo/MainActivity;->pfPause:Z

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "done"

    iget-object v3, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget v3, v3, Lapp/pbmobile/nativo/MainActivity;->pfDone:I

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "total"

    iget-object v3, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget v3, v3, Lapp/pbmobile/nativo/MainActivity;->pfTotal:I

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "bytes"

    iget-object v3, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-wide v3, v3, Lapp/pbmobile/nativo/MainActivity;->pfBytes:J

    invoke-virtual {v0, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "wifi"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    .line 240
    :catch_1
    const-string v0, "{}"

    return-object v0
.end method

.method public versionCode()I
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 168
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean v0, v0, Lapp/pbmobile/nativo/MainActivity;->paginaOk:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Ponte;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-virtual {v0}, Lapp/pbmobile/nativo/MainActivity;->versao()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
