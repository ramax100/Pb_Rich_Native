.class Lcom/vg/n/SettingsActivity$3;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic this$0:Lcom/vg/n/SettingsActivity;

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lcom/vg/n/SettingsActivity;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vg/n/SettingsActivity$3;->this$0:Lcom/vg/n/SettingsActivity;

    iput-boolean p2, p0, Lcom/vg/n/SettingsActivity$3;->val$on:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    iget-object v0, p0, Lcom/vg/n/SettingsActivity$3;->this$0:Lcom/vg/n/SettingsActivity;

    const-string v1, "pbcheat"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/vg/n/SettingsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    sget-object v3, Lcom/vg/n/CheatMenu;->KEYS:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_0

    aget-object v6, v3, v5

    iget-boolean v7, p0, Lcom/vg/n/SettingsActivity$3;->val$on:Z

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v0}, Lcom/vg/n/CheatMenu;->writeCfg(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/vg/n/CheatMenu;->applyAsync(Landroid/content/Context;)V

    return-void
.end method
