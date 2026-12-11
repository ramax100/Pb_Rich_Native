.class final Lapp/pbmobile/nativo/Dominios;
.super Ljava/lang/Object;
.source "Dominios.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/pbmobile/nativo/Dominios$Lista;
    }
.end annotation


# static fields
.field static final BASE:[Ljava/lang/String;

.field static final CAMINHO:Ljava/lang/String; = "/static/dominios.json"

.field static final PUB:Ljava/lang/String; = "6c3481a803444ae329eb52209449ad6f7aa5f2e9f75e04528e4bfaacb852afb2"

.field private static volatile cur:Lapp/pbmobile/nativo/Dominios$Lista;

.field private static dir:Ljava/io/File;

.field private static final trava:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 27
    const-string v0, "pointblankmobile.ch"

    const-string v1, "pointblankmobile.es"

    const-string v2, "pbmobile.app"

    const-string v3, "pbmobile.ch"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/pbmobile/nativo/Dominios;->BASE:[Ljava/lang/String;

    .line 39
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lapp/pbmobile/nativo/Dominios;->trava:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 26
    invoke-static {p0}, Lapp/pbmobile/nativo/Dominios;->baixa(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static aceita(Ljava/io/File;Ljava/lang/String;[B)Z
    .locals 6

    .line 121
    invoke-static {p1, p2}, Lapp/pbmobile/nativo/Dominios;->verifica(Ljava/lang/String;[B)Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    return p2

    .line 123
    :cond_0
    sget-object v0, Lapp/pbmobile/nativo/Dominios;->trava:Ljava/lang/Object;

    monitor-enter v0

    .line 124
    :try_start_0
    invoke-static {p0}, Lapp/pbmobile/nativo/Dominios;->le(Ljava/io/File;)Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 125
    iget-wide v2, p1, Lapp/pbmobile/nativo/Dominios$Lista;->v:J

    iget-wide v4, v1, Lapp/pbmobile/nativo/Dominios$Lista;->v:J

    cmp-long v1, v2, v4

    if-gtz v1, :cond_1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p2

    .line 127
    :cond_1
    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "v"

    iget-wide v3, p1, Lapp/pbmobile/nativo/Dominios$Lista;->v:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "min"

    iget-wide v3, p1, Lapp/pbmobile/nativo/Dominios$Lista;->min:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "apk"

    iget-object v3, p1, Lapp/pbmobile/nativo/Dominios$Lista;->apk:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "d"

    new-instance v3, Lorg/json/JSONArray;

    iget-object v4, p1, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    .line 128
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "m"

    new-instance v3, Lorg/json/JSONArray;

    iget-object v4, p1, Lapp/pbmobile/nativo/Dominios$Lista;->m:[Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 129
    new-instance v2, Ljava/io/File;

    const-string v3, "lista.json"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lapp/pbmobile/nativo/Dominios;->escreve(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 133
    :try_start_2
    sput-object p1, Lapp/pbmobile/nativo/Dominios;->cur:Lapp/pbmobile/nativo/Dominios$Lista;

    .line 134
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 131
    :catch_0
    monitor-exit v0

    return p2

    :catchall_0
    move-exception p0

    .line 135
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method static aceita(Ljava/lang/String;)Z
    .locals 2

    .line 138
    sget-object v0, Lapp/pbmobile/nativo/Dominios;->dir:Ljava/io/File;

    if-eqz v0, :cond_0

    const-string v1, "6c3481a803444ae329eb52209449ad6f7aa5f2e9f75e04528e4bfaacb852afb2"

    invoke-static {v1}, Lapp/pbmobile/nativo/Dominios;->hex(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v0, p0, v1}, Lapp/pbmobile/nativo/Dominios;->aceita(Ljava/io/File;Ljava/lang/String;[B)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static ativoGuardado()Ljava/lang/String;
    .locals 6

    .line 166
    sget-object v0, Lapp/pbmobile/nativo/Dominios;->dir:Ljava/io/File;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lapp/pbmobile/nativo/Dominios;->dir:Ljava/io/File;

    const-string v2, "ativo.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lapp/pbmobile/nativo/Dominios;->leTexto(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 167
    :goto_0
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->atual()Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v1

    iget-object v1, v1, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 168
    :cond_2
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->atual()Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v0

    iget-object v0, v0, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    aget-object v0, v0, v3

    return-object v0
.end method

.method static atual()Lapp/pbmobile/nativo/Dominios$Lista;
    .locals 1

    .line 49
    sget-object v0, Lapp/pbmobile/nativo/Dominios;->cur:Lapp/pbmobile/nativo/Dominios$Lista;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 50
    :cond_0
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->padrao()Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method static b64(Ljava/lang/String;)[B
    .locals 6

    .line 70
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 72
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_8

    .line 73
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x3d

    if-ne v4, v5, :cond_0

    goto :goto_3

    :cond_0
    const/16 v5, 0x41

    if-lt v4, v5, :cond_1

    const/16 v5, 0x5a

    if-gt v4, v5, :cond_1

    add-int/lit8 v4, v4, -0x41

    goto :goto_1

    :cond_1
    const/16 v5, 0x61

    if-lt v4, v5, :cond_2

    const/16 v5, 0x7a

    if-gt v4, v5, :cond_2

    add-int/lit8 v4, v4, -0x47

    goto :goto_1

    :cond_2
    const/16 v5, 0x30

    if-lt v4, v5, :cond_3

    const/16 v5, 0x39

    if-gt v4, v5, :cond_3

    add-int/lit8 v4, v4, 0x4

    goto :goto_1

    :cond_3
    const/16 v5, 0x2b

    if-ne v4, v5, :cond_4

    const/16 v4, 0x3e

    goto :goto_1

    :cond_4
    const/16 v5, 0x2f

    if-ne v4, v5, :cond_5

    const/16 v4, 0x3f

    goto :goto_1

    :cond_5
    const/4 v4, -0x1

    :goto_1
    if-gez v4, :cond_6

    const/4 p0, 0x0

    return-object p0

    :cond_6
    shl-int/lit8 v2, v2, 0x6

    or-int/2addr v2, v4

    const v4, 0xffff

    and-int/2addr v2, v4

    add-int/lit8 v4, v3, 0x6

    const/16 v5, 0x8

    if-lt v4, v5, :cond_7

    add-int/lit8 v3, v3, -0x2

    shr-int v4, v2, v3

    and-int/lit16 v4, v4, 0xff

    .line 79
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_2

    :cond_7
    move v3, v4

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 81
    :cond_8
    :goto_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static baixa(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    .line 175
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/16 v1, 0xbb8

    .line 176
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 177
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 178
    const-string v1, "Accept"

    const-string v2, "application/json"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_0

    return-object v0

    .line 180
    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 181
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x800

    .line 182
    new-array v2, v2, [B

    .line 184
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    const/16 v5, 0x4000

    if-ge v4, v5, :cond_1

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 185
    :cond_1
    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_2

    .line 186
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_2
    return-object v1

    :catchall_0
    move-exception v1

    if-eqz p0, :cond_3

    .line 180
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-object v0
.end method

.method static dominioDe(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 160
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 161
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v3

    :cond_3
    return-object v0
.end method

.method static dominioValido(Ljava/lang/String;)Z
    .locals 2

    if-eqz p0, :cond_0

    .line 85
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_0

    const-string v0, "[a-z0-9]([a-z0-9-]*[a-z0-9])?(\\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static escreve(Ljava/io/File;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 257
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".tmp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 258
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_0
    const-string v2, "UTF-8"

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 259
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "rename"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    return-void

    :catchall_0
    move-exception p0

    .line 258
    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static espera(Ljava/util/concurrent/Future;J)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/String;",
            ">;J)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 194
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p0, p1, p2, v0}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static hex(Ljava/lang/String;)[B
    .locals 5

    .line 64
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    .line 65
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method static hostOk(Ljava/lang/String;)Z
    .locals 1

    .line 156
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->atual()Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v0

    iget-object v0, v0, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    invoke-static {p0, v0}, Lapp/pbmobile/nativo/Dominios;->hostOk(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static hostOk(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 0

    .line 153
    invoke-static {p0, p1}, Lapp/pbmobile/nativo/Dominios;->dominioDe(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static init(Ljava/io/File;)V
    .locals 0

    .line 44
    sput-object p0, Lapp/pbmobile/nativo/Dominios;->dir:Ljava/io/File;

    .line 45
    invoke-static {p0}, Lapp/pbmobile/nativo/Dominios;->le(Ljava/io/File;)Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object p0

    sput-object p0, Lapp/pbmobile/nativo/Dominios;->cur:Lapp/pbmobile/nativo/Dominios$Lista;

    return-void
.end method

.method static le(Ljava/io/File;)Lapp/pbmobile/nativo/Dominios$Lista;
    .locals 4

    const/4 v0, 0x0

    .line 142
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/io/File;

    const-string v3, "lista.json"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lapp/pbmobile/nativo/Dominios;->leTexto(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lapp/pbmobile/nativo/Dominios;->parse(Lorg/json/JSONObject;)Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object p0

    .line 143
    iget-object v1, p0, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    array-length v1, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v1, :cond_0

    move-object v0, p0

    :catch_0
    :cond_0
    return-object v0
.end method

.method static leTexto(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 245
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 246
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    .line 247
    new-array v1, v1, [B

    .line 249
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 250
    :cond_0
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 251
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 245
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

    .line 252
    :catch_0
    const-string p0, ""

    return-object p0
.end method

.method static padrao()Lapp/pbmobile/nativo/Dominios$Lista;
    .locals 2

    .line 54
    new-instance v0, Lapp/pbmobile/nativo/Dominios$Lista;

    invoke-direct {v0}, Lapp/pbmobile/nativo/Dominios$Lista;-><init>()V

    .line 55
    sget-object v1, Lapp/pbmobile/nativo/Dominios;->BASE:[Ljava/lang/String;

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, v0, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 56
    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, v0, Lapp/pbmobile/nativo/Dominios$Lista;->m:[Ljava/lang/String;

    .line 57
    const-string v1, "/baixar/PBMobile.apk"

    iput-object v1, v0, Lapp/pbmobile/nativo/Dominios$Lista;->apk:Ljava/lang/String;

    return-object v0
.end method

.method static parse(Lorg/json/JSONObject;)Lapp/pbmobile/nativo/Dominios$Lista;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 107
    new-instance v0, Lapp/pbmobile/nativo/Dominios$Lista;

    invoke-direct {v0}, Lapp/pbmobile/nativo/Dominios$Lista;-><init>()V

    .line 108
    const-string v1, "v"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lapp/pbmobile/nativo/Dominios$Lista;->v:J

    .line 109
    const-string v1, "min"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lapp/pbmobile/nativo/Dominios$Lista;->min:J

    .line 110
    const-string v1, "apk"

    const-string v2, "/baixar/PBMobile.apk"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lapp/pbmobile/nativo/Dominios$Lista;->apk:Ljava/lang/String;

    .line 111
    const-string v1, "d"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v2, "m"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 112
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, v0, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 113
    :goto_0
    iget-object v4, v0, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_0

    iget-object v4, v0, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    if-nez p0, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    .line 114
    :cond_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    :goto_1
    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, v0, Lapp/pbmobile/nativo/Dominios$Lista;->m:[Ljava/lang/String;

    .line 115
    :goto_2
    iget-object v1, v0, Lapp/pbmobile/nativo/Dominios$Lista;->m:[Ljava/lang/String;

    array-length v1, v1

    if-ge v2, v1, :cond_2

    iget-object v1, v0, Lapp/pbmobile/nativo/Dominios$Lista;->m:[Ljava/lang/String;

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    return-object v0
.end method

.method static sincroniza()Ljava/lang/String;
    .locals 16

    .line 206
    sget-object v0, Lapp/pbmobile/nativo/Dominios;->dir:Ljava/io/File;

    .line 207
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->ativoGuardado()Ljava/lang/String;

    move-result-object v1

    .line 209
    new-instance v2, Lapp/pbmobile/nativo/Dominios$1;

    invoke-direct {v2}, Lapp/pbmobile/nativo/Dominios$1;-><init>()V

    invoke-static {v2}, Ljava/util/concurrent/Executors;->newCachedThreadPool(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    const/4 v7, 0x2

    if-ge v5, v7, :cond_e

    if-nez v6, :cond_e

    .line 214
    :try_start_0
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->atual()Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v7

    .line 215
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 216
    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    iget-object v9, v7, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    array-length v10, v9

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v10, :cond_1

    aget-object v12, v9, v11

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_0

    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 218
    :cond_1
    iget-object v9, v7, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    invoke-static {v1, v9}, Lapp/pbmobile/nativo/Dominios;->hostOk(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_2

    invoke-interface {v8, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 219
    :cond_2
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 220
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    new-instance v13, Lapp/pbmobile/nativo/Dominios$2;

    invoke-direct {v13, v12}, Lapp/pbmobile/nativo/Dominios$2;-><init>(Ljava/lang/String;)V

    invoke-interface {v2, v13}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v12

    invoke-interface {v9, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 221
    :cond_3
    iget-object v7, v7, Lapp/pbmobile/nativo/Dominios$Lista;->m:[Ljava/lang/String;

    array-length v11, v7

    const/4 v12, 0x0

    :goto_3
    if-ge v12, v11, :cond_4

    aget-object v13, v7, v12

    new-instance v14, Lapp/pbmobile/nativo/Dominios$3;

    invoke-direct {v14, v13}, Lapp/pbmobile/nativo/Dominios$3;-><init>(Ljava/lang/String;)V

    invoke-interface {v2, v14}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v13

    invoke-interface {v10, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    .line 222
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    const-wide/16 v13, 0xdac

    add-long/2addr v11, v13

    const/4 v7, 0x0

    .line 223
    :goto_4
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v14, "6c3481a803444ae329eb52209449ad6f7aa5f2e9f75e04528e4bfaacb852afb2"

    if-ge v7, v13, :cond_6

    if-nez v6, :cond_6

    .line 224
    :try_start_1
    invoke-interface {v9, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/concurrent/Future;

    invoke-static {v13, v11, v12}, Lapp/pbmobile/nativo/Dominios;->espera(Ljava/util/concurrent/Future;J)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_5

    .line 225
    invoke-static {v13}, Lapp/pbmobile/nativo/Dominios;->verifica(Ljava/lang/String;)Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v15

    if-eqz v15, :cond_5

    invoke-static {v14}, Lapp/pbmobile/nativo/Dominios;->hex(Ljava/lang/String;)[B

    move-result-object v6

    invoke-static {v0, v13, v6}, Lapp/pbmobile/nativo/Dominios;->aceita(Ljava/io/File;Ljava/lang/String;[B)Z

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 227
    :cond_6
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->atual()Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v7

    iget-wide v7, v7, Lapp/pbmobile/nativo/Dominios$Lista;->v:J

    .line 228
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_7
    :goto_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/concurrent/Future;

    invoke-interface {v11}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v12

    if-eqz v12, :cond_7

    const-wide/16 v12, 0x0

    invoke-static {v11, v12, v13}, Lapp/pbmobile/nativo/Dominios;->espera(Ljava/util/concurrent/Future;J)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_7

    invoke-static {v14}, Lapp/pbmobile/nativo/Dominios;->hex(Ljava/lang/String;)[B

    move-result-object v12

    invoke-static {v0, v11, v12}, Lapp/pbmobile/nativo/Dominios;->aceita(Ljava/io/File;Ljava/lang/String;[B)Z

    goto :goto_5

    .line 229
    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    if-nez v6, :cond_9

    const/16 v9, 0xdac

    goto :goto_6

    :cond_9
    const/4 v9, 0x0

    :goto_6
    int-to-long v3, v9

    add-long/2addr v11, v3

    .line 230
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_a
    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/Future;

    invoke-static {v4, v11, v12}, Lapp/pbmobile/nativo/Dominios;->espera(Ljava/util/concurrent/Future;J)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_a

    invoke-static {v14}, Lapp/pbmobile/nativo/Dominios;->hex(Ljava/lang/String;)[B

    move-result-object v9

    invoke-static {v0, v4, v9}, Lapp/pbmobile/nativo/Dominios;->aceita(Ljava/io/File;Ljava/lang/String;[B)Z

    goto :goto_7

    :cond_b
    if-nez v6, :cond_c

    .line 231
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->atual()Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v3

    iget-wide v3, v3, Lapp/pbmobile/nativo/Dominios$Lista;->v:J

    cmp-long v9, v3, v7

    if-nez v9, :cond_c

    goto :goto_8

    :cond_c
    if-eqz v6, :cond_d

    .line 232
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->atual()Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v3

    iget-object v3, v3, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    invoke-static {v6, v3}, Lapp/pbmobile/nativo/Dominios;->hostOk(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v3, :cond_d

    const/4 v6, 0x0

    :cond_d
    add-int/lit8 v5, v5, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    .line 235
    invoke-interface {v2}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 236
    throw v0

    .line 235
    :cond_e
    :goto_8
    invoke-interface {v2}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    if-nez v6, :cond_10

    .line 237
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->atual()Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v0

    iget-object v0, v0, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    invoke-static {v1, v0}, Lapp/pbmobile/nativo/Dominios;->hostOk(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_9

    :cond_f
    invoke-static {}, Lapp/pbmobile/nativo/Dominios;->atual()Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object v0

    iget-object v0, v0, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v1, v0, v1

    :goto_9
    return-object v1

    .line 238
    :cond_10
    :try_start_2
    new-instance v1, Ljava/io/File;

    const-string v2, "ativo.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v6}, Lapp/pbmobile/nativo/Dominios;->escreve(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    return-object v6
.end method

.method static verifica(Ljava/lang/String;)Lapp/pbmobile/nativo/Dominios$Lista;
    .locals 1

    .line 104
    const-string v0, "6c3481a803444ae329eb52209449ad6f7aa5f2e9f75e04528e4bfaacb852afb2"

    invoke-static {v0}, Lapp/pbmobile/nativo/Dominios;->hex(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {p0, v0}, Lapp/pbmobile/nativo/Dominios;->verifica(Ljava/lang/String;[B)Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object p0

    return-object p0
.end method

.method static verifica(Ljava/lang/String;[B)Lapp/pbmobile/nativo/Dominios$Lista;
    .locals 5

    const/4 v0, 0x0

    .line 91
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 92
    const-string p0, "data"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 93
    const-string v2, "sig"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/pbmobile/nativo/Dominios;->b64(Ljava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_5

    .line 94
    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {p1, v2, v1}, Lapp/pbmobile/nativo/Ed25519;->verifica([B[B[B)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 95
    :cond_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lapp/pbmobile/nativo/Dominios;->parse(Lorg/json/JSONObject;)Lapp/pbmobile/nativo/Dominios$Lista;

    move-result-object p0

    .line 96
    iget-object p1, p0, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p1, v3

    invoke-static {v4}, Lapp/pbmobile/nativo/Dominios;->dominioValido(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    return-object v0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 97
    :cond_2
    iget-object p1, p0, Lapp/pbmobile/nativo/Dominios$Lista;->m:[Ljava/lang/String;

    array-length v1, p1

    :goto_1
    if-ge v2, v1, :cond_4

    aget-object v3, p1, v2

    const-string v4, "https://"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    return-object v0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 98
    :cond_4
    iget-wide v1, p0, Lapp/pbmobile/nativo/Dominios$Lista;->v:J

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-lez p1, :cond_5

    iget-object p1, p0, Lapp/pbmobile/nativo/Dominios$Lista;->d:[Ljava/lang/String;

    array-length p1, p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p1, :cond_5

    move-object v0, p0

    :catch_0
    :cond_5
    :goto_2
    return-object v0
.end method
