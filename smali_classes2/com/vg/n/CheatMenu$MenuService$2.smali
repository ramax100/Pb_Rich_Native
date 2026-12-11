.class Lcom/vg/n/CheatMenu$MenuService$2;
.super Ljava/lang/Object;
.source "CheatMenu.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vg/n/CheatMenu$MenuService;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field moved:Z

.field final synthetic this$0:Lcom/vg/n/CheatMenu$MenuService;

.field tx0:F

.field ty0:F

.field final synthetic val$panel:Landroid/widget/LinearLayout;

.field x0:I

.field y0:I


# direct methods
.method constructor <init>(Lcom/vg/n/CheatMenu$MenuService;Landroid/widget/LinearLayout;)V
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

    .line 149
    iput-object p2, p0, Lcom/vg/n/CheatMenu$MenuService$2;->val$panel:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 152
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_7

    if-eq p1, v1, :cond_4

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    return v0

    .line 157
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v0, p0, Lcom/vg/n/CheatMenu$MenuService$2;->tx0:F

    sub-float/2addr p1, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v0, p0, Lcom/vg/n/CheatMenu$MenuService$2;->ty0:F

    sub-float/2addr p2, v0

    .line 158
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v2, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    const/4 v3, 0x6

    invoke-static {v2, v3}, Lcom/vg/n/CheatMenu$MenuService;->access$100(Lcom/vg/n/CheatMenu$MenuService;I)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v2, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {v2, v3}, Lcom/vg/n/CheatMenu$MenuService;->access$100(Lcom/vg/n/CheatMenu$MenuService;I)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    :cond_1
    iput-boolean v1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->moved:Z

    .line 159
    :cond_2
    iget-boolean v0, p0, Lcom/vg/n/CheatMenu$MenuService$2;->moved:Z

    if-eqz v0, :cond_3

    .line 160
    iget-object v0, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {v0}, Lcom/vg/n/CheatMenu$MenuService;->access$000(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v2, p0, Lcom/vg/n/CheatMenu$MenuService$2;->x0:I

    float-to-int p1, p1

    sub-int/2addr v2, p1

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 161
    iget-object p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {p1}, Lcom/vg/n/CheatMenu$MenuService;->access$000(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget v0, p0, Lcom/vg/n/CheatMenu$MenuService$2;->y0:I

    float-to-int p2, p2

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 162
    :try_start_0
    iget-object p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {p1}, Lcom/vg/n/CheatMenu$MenuService;->access$300(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {p2}, Lcom/vg/n/CheatMenu$MenuService;->access$200(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/View;

    move-result-object p2

    iget-object v0, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {v0}, Lcom/vg/n/CheatMenu$MenuService;->access$000(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return v1

    .line 166
    :cond_4
    iget-boolean p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->moved:Z

    if-nez p1, :cond_6

    .line 167
    iget-object p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->val$panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p2

    const/16 v2, 0x8

    if-ne p2, v2, :cond_5

    goto :goto_0

    :cond_5
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 168
    :try_start_1
    iget-object p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {p1}, Lcom/vg/n/CheatMenu$MenuService;->access$300(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {p2}, Lcom/vg/n/CheatMenu$MenuService;->access$200(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/View;

    move-result-object p2

    iget-object v0, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {v0}, Lcom/vg/n/CheatMenu$MenuService;->access$000(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_6
    return v1

    .line 154
    :cond_7
    iget-object p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {p1}, Lcom/vg/n/CheatMenu$MenuService;->access$000(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->x0:I

    iget-object p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->this$0:Lcom/vg/n/CheatMenu$MenuService;

    invoke-static {p1}, Lcom/vg/n/CheatMenu$MenuService;->access$000(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->y0:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->tx0:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/vg/n/CheatMenu$MenuService$2;->ty0:F

    iput-boolean v0, p0, Lcom/vg/n/CheatMenu$MenuService$2;->moved:Z

    return v1
.end method
