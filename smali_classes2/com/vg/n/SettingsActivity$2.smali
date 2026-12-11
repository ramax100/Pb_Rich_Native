.class Lcom/vg/n/SettingsActivity$2;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic this$0:Lcom/vg/n/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/vg/n/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vg/n/SettingsActivity$2;->this$0:Lcom/vg/n/SettingsActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/vg/n/SettingsActivity$2;->this$0:Lcom/vg/n/SettingsActivity;

    invoke-static {v0}, Lcom/vg/n/CheatMenu;->writeCfg(Landroid/content/Context;)V

    invoke-static {v0}, Lapp/pbmobile/nativo/PbSelfPatch;->apply(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/vg/n/SettingsActivity;->killGame(Landroid/content/Context;)V

    return-void
.end method
