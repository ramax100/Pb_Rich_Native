.class Lapp/pbmobile/nativo/MainActivity$Cliente;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/pbmobile/nativo/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Cliente"
.end annotation


# instance fields
.field final a:Lapp/pbmobile/nativo/MainActivity;


# direct methods
.method constructor <init>(Lapp/pbmobile/nativo/MainActivity;)V
    .locals 0

    .line 457
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    iput-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 481
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean p1, p1, Lapp/pbmobile/nativo/MainActivity;->relataDepois:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean p1, p1, Lapp/pbmobile/nativo/MainActivity;->paginaOk:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lapp/pbmobile/nativo/MainActivity;->relataDepois:Z

    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean p2, p1, Lapp/pbmobile/nativo/MainActivity;->relataJogo:Z

    invoke-virtual {p1, p2}, Lapp/pbmobile/nativo/MainActivity;->relata(Z)V

    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lapp/pbmobile/nativo/MainActivity;->relataJogo:Z

    :cond_0
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    .line 466
    :cond_0
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 467
    iget-object p3, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    const-string v0, "https"

    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/pbmobile/nativo/Dominios;->hostOk(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p3, Lapp/pbmobile/nativo/MainActivity;->paginaOk:Z

    .line 470
    iget-object p3, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean p3, p3, Lapp/pbmobile/nativo/MainActivity;->restaurar:Z

    if-eqz p3, :cond_3

    iget-object p3, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-boolean p3, p3, Lapp/pbmobile/nativo/MainActivity;->paginaOk:Z

    if-eqz p3, :cond_3

    const-string p3, "/jogo"

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_3

    .line 471
    iget-object p3, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    iput-boolean v1, p3, Lapp/pbmobile/nativo/MainActivity;->restaurar:Z

    .line 472
    iget-object p3, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-virtual {p3}, Lapp/pbmobile/nativo/MainActivity;->periph()Z

    move-result p3

    const/4 v0, 0x0

    if-eqz p3, :cond_2

    const-string p3, "try{localStorage.setItem(\'pbweb_periph\',\'kbm\')}catch(e){}"

    invoke-virtual {p1, p3, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 473
    :cond_2
    new-instance p3, Ljava/io/File;

    iget-object v1, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-virtual {v1}, Lapp/pbmobile/nativo/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "sessao.json"

    invoke-direct {p3, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p3}, Lapp/pbmobile/nativo/MainActivity;->le(Ljava/io/File;)Ljava/lang/String;

    move-result-object p3

    .line 474
    const-string v1, "{"

    invoke-virtual {p3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_3

    .line 475
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "(()=>{try{var s="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ";for(var k in s)sessionStorage.setItem(k,s[k])}catch(e){}})()"

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 477
    :cond_3
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-virtual {p1, p2}, Lapp/pbmobile/nativo/MainActivity;->trata(Landroid/net/Uri;)Z

    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 0

    .line 488
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-virtual {p2}, Landroid/webkit/RenderProcessGoneDetail;->didCrash()Z

    move-result p2

    invoke-virtual {p1, p2}, Lapp/pbmobile/nativo/MainActivity;->rendererMorreu(Z)V

    const/4 p1, 0x1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    .line 460
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 461
    :cond_0
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Cliente;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Lapp/pbmobile/nativo/MainActivity;->trata(Landroid/net/Uri;)Z

    move-result p1

    return p1
.end method
