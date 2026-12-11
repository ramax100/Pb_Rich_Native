.class Lapp/pbmobile/nativo/MainActivity$Chrome;
.super Landroid/webkit/WebChromeClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/pbmobile/nativo/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Chrome"
.end annotation


# instance fields
.field final a:Lapp/pbmobile/nativo/MainActivity;


# direct methods
.method constructor <init>(Lapp/pbmobile/nativo/MainActivity;)V
    .locals 0

    .line 494
    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    iput-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Chrome;->a:Lapp/pbmobile/nativo/MainActivity;

    return-void
.end method


# virtual methods
.method synthetic lambda$onPermissionRequest$0$app-pbmobile-nativo-MainActivity$Chrome(Landroid/webkit/PermissionRequest;)V
    .locals 7

    .line 499
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const-string v4, "android.webkit.resource.AUDIO_CAPTURE"

    const/4 v5, 0x1

    if-ge v2, v1, :cond_1

    aget-object v6, v0, v2

    .line 500
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-nez v3, :cond_2

    .line 501
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->deny()V

    return-void

    .line 502
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_3

    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Chrome;->a:Lapp/pbmobile/nativo/MainActivity;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-virtual {v0, v1}, Lapp/pbmobile/nativo/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_3

    .line 504
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Chrome;->a:Lapp/pbmobile/nativo/MainActivity;

    iput-object p1, v0, Lapp/pbmobile/nativo/MainActivity;->micPendente:Landroid/webkit/PermissionRequest;

    .line 505
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Chrome;->a:Lapp/pbmobile/nativo/MainActivity;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v5}, Lapp/pbmobile/nativo/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_1

    .line 507
    :cond_3
    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public onPermissionRequest(Landroid/webkit/PermissionRequest;)V
    .locals 2

    .line 497
    iget-object v0, p0, Lapp/pbmobile/nativo/MainActivity$Chrome;->a:Lapp/pbmobile/nativo/MainActivity;

    new-instance v1, Lapp/pbmobile/nativo/MainActivity$Chrome$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lapp/pbmobile/nativo/MainActivity$Chrome$$ExternalSyntheticLambda0;-><init>(Lapp/pbmobile/nativo/MainActivity$Chrome;Landroid/webkit/PermissionRequest;)V

    invoke-virtual {v0, v1}, Lapp/pbmobile/nativo/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 513
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Chrome;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-object p1, p1, Lapp/pbmobile/nativo/MainActivity;->arquivoCb:Landroid/webkit/ValueCallback;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Chrome;->a:Lapp/pbmobile/nativo/MainActivity;

    iget-object p1, p1, Lapp/pbmobile/nativo/MainActivity;->arquivoCb:Landroid/webkit/ValueCallback;

    invoke-interface {p1, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 514
    :cond_0
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Chrome;->a:Lapp/pbmobile/nativo/MainActivity;

    iput-object p2, p1, Lapp/pbmobile/nativo/MainActivity;->arquivoCb:Landroid/webkit/ValueCallback;

    .line 516
    :try_start_0
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Chrome;->a:Lapp/pbmobile/nativo/MainActivity;

    invoke-virtual {p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->createIntent()Landroid/content/Intent;

    move-result-object p2

    const/4 p3, 0x2

    invoke-virtual {p1, p2, p3}, Lapp/pbmobile/nativo/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    .line 518
    :catch_0
    iget-object p1, p0, Lapp/pbmobile/nativo/MainActivity$Chrome;->a:Lapp/pbmobile/nativo/MainActivity;

    iput-object v0, p1, Lapp/pbmobile/nativo/MainActivity;->arquivoCb:Landroid/webkit/ValueCallback;

    const/4 p1, 0x0

    return p1
.end method
