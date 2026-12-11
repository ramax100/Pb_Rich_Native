.class Lcom/vg/n/CheatMenu$MenuService$1;
.super Ljava/lang/Object;
.source "CheatMenu.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vg/n/CheatMenu$MenuService;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vg/n/CheatMenu$MenuService;

.field final synthetic val$it:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/vg/n/CheatMenu$MenuService;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 121
    iput-object p2, p0, Lcom/vg/n/CheatMenu$MenuService$1;->val$it:[Ljava/lang/String;

    iput-object p1, p0, Lcom/vg/n/CheatMenu$MenuService$1;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 123
    iget-object p1, p0, Lcom/vg/n/CheatMenu$MenuService$1;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    const-string v0, "pbcheat"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/vg/n/CheatMenu$MenuService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 124
    iget-object v0, p0, Lcom/vg/n/CheatMenu$MenuService$1;->val$it:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 125
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 126
    iget-object p1, p0, Lcom/vg/n/CheatMenu$MenuService$1;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {p1}, Lcom/vg/n/CheatMenu;->applyAsync(Landroid/content/Context;)V

    return-void
.end method
