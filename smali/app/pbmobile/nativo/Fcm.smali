.class final Lapp/pbmobile/nativo/Fcm;
.super Ljava/lang/Object;
.source "Fcm.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static busca(Landroid/content/Context;)V
    .locals 2

    .line 21
    sget-boolean v0, Lapp/pbmobile/nativo/App;->fcmOk:Z

    if-nez v0, :cond_0

    return-void

    .line 23
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/firebase/messaging/FirebaseMessaging;->getInstance()Lcom/google/firebase/messaging/FirebaseMessaging;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/firebase/messaging/FirebaseMessaging;->getToken()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Lapp/pbmobile/nativo/Fcm$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lapp/pbmobile/nativo/Fcm$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static guarda(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 13
    invoke-static {p0}, Lapp/pbmobile/nativo/Fcm;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, ""

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 14
    :cond_0
    invoke-static {p0}, Lapp/pbmobile/nativo/Fcm;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 15
    sget-object p0, Lapp/pbmobile/nativo/MainActivity;->vivo:Lapp/pbmobile/nativo/MainActivity;

    if-eqz p0, :cond_1

    .line 16
    invoke-virtual {p0}, Lapp/pbmobile/nativo/MainActivity;->avisaSite()V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$busca$0(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-static {p0, p1}, Lapp/pbmobile/nativo/Fcm;->guarda(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 10
    const-string v0, "fcm"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
