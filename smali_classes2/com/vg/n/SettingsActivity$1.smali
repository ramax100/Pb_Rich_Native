.class Lcom/vg/n/SettingsActivity$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field final synthetic this$0:Lcom/vg/n/SettingsActivity;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/vg/n/SettingsActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vg/n/SettingsActivity$1;->this$0:Lcom/vg/n/SettingsActivity;

    iput-object p2, p0, Lcom/vg/n/SettingsActivity$1;->val$key:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    iget-object v0, p0, Lcom/vg/n/SettingsActivity$1;->this$0:Lcom/vg/n/SettingsActivity;

    const-string v1, "pbcheat"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/vg/n/SettingsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/vg/n/SettingsActivity$1;->val$key:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/vg/n/SettingsActivity$1;->this$0:Lcom/vg/n/SettingsActivity;

    invoke-static {v0}, Lcom/vg/n/CheatMenu;->writeCfg(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/vg/n/CheatMenu;->applyAsync(Landroid/content/Context;)V

    return-void
.end method
