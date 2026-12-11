.class public Lcom/vg/n/CheatMenu$MenuService;
.super Landroid/app/Service;
.source "CheatMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vg/n/CheatMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MenuService"
.end annotation


# instance fields
.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private root:Landroid/view/View;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 67
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/vg/n/CheatMenu$MenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$100(Lcom/vg/n/CheatMenu$MenuService;I)I
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/vg/n/CheatMenu$MenuService;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/View;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/vg/n/CheatMenu$MenuService;->root:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lcom/vg/n/CheatMenu$MenuService;)Landroid/view/WindowManager;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/vg/n/CheatMenu$MenuService;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method private build()V
    .locals 17

    move-object/from16 v1, p0

    .line 83
    new-instance v0, Landroid/view/ContextThemeWrapper;

    const v2, 0x1030128

    invoke-direct {v0, v1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 84
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 85
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 87
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 88
    const-string v5, "PB"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41500000    # 13.0f

    .line 89
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTextSize(F)V

    const v5, -0xff1a01

    .line 90
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 v6, -0x34000000    # -3.3554432E7f

    .line 91
    invoke-virtual {v4, v6}, Landroid/widget/Button;->setBackgroundColor(I)V

    const/16 v6, 0xa

    .line 92
    invoke-direct {v1, v6}, Lcom/vg/n/CheatMenu$MenuService;->dp(I)I

    move-result v7

    const/4 v8, 0x2

    invoke-direct {v1, v8}, Lcom/vg/n/CheatMenu$MenuService;->dp(I)I

    move-result v9

    invoke-direct {v1, v6}, Lcom/vg/n/CheatMenu$MenuService;->dp(I)I

    move-result v6

    invoke-direct {v1, v8}, Lcom/vg/n/CheatMenu$MenuService;->dp(I)I

    move-result v10

    invoke-virtual {v4, v7, v9, v6, v10}, Landroid/widget/Button;->setPadding(IIII)V

    const/4 v6, 0x0

    .line 93
    invoke-virtual {v4, v6}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 94
    invoke-virtual {v4, v6}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 96
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, -0x1a000000

    .line 98
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v9, 0x8

    .line 99
    invoke-direct {v1, v9}, Lcom/vg/n/CheatMenu$MenuService;->dp(I)I

    move-result v10

    .line 100
    invoke-virtual {v7, v10, v10, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 101
    # Visibility is controlled by the outer ScrollView. Keeping the child
    # visible is required when the wrapper is opened by the PB button.

    .line 103
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 104
    const-string v11, "PB CHEATS"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41400000    # 12.0f

    .line 106
    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 107
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    const/16 v9, 0x12

    new-array v5, v9, [[Ljava/lang/String;

    const-string v10, "wh"

    const-string v11, "Wallhack"

    filled-new-array {v10, v11}, [Ljava/lang/String;

    move-result-object v10

    aput-object v10, v5, v6

    const-string v10, "recoil"

    const-string v11, "No Recoil"

    filled-new-array {v10, v11}, [Ljava/lang/String;

    move-result-object v10

    aput-object v10, v5, v3

    const-string v10, "spread"

    const-string v11, "No Spread"

    filled-new-array {v10, v11}, [Ljava/lang/String;

    move-result-object v10

    aput-object v10, v5, v8

    const-string v8, "ammo"

    const-string v10, "Infinite Ammo"

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x3

    aput-object v8, v5, v10

    const-string v8, "rapid"

    const-string v10, "Rapid Fire"

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x4

    aput-object v8, v5, v10

    const-string v8, "chams"

    const-string v10, "Chams"

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x5

    aput-object v8, v5, v10

    const-string v8, "smoke"

    const-string v10, "Anti Smoke"

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x6

    aput-object v8, v5, v10

    const-string v8, "flash"

    const-string v11, "Anti Flash"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x7

    aput-object v8, v5, v11

    const-string v8, "reload"

    const-string v11, "Fast Reload"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    const/16 v11, 0x8

    aput-object v8, v5, v11

    const-string v8, "speed"

    const-string v11, "Speed Hack"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x9

    aput-object v8, v5, v10

    const-string v8, "noswitch"

    const-string v11, "No Switch Delay"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0xa

    aput-object v8, v5, v10

    const-string v8, "nodrop"

    const-string v11, "No Bullet Drop"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0xb

    aput-object v8, v5, v10

    const-string v8, "infrange"

    const-string v11, "Infinite Range"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0xc

    aput-object v8, v5, v10

    const-string v8, "autofire_all"

    const-string v11, "Auto All Weapons"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0xd

    aput-object v8, v5, v10

    const-string v8, "rate"

    const-string v11, "Extreme Fire Rate"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0xe

    aput-object v8, v5, v10

    const-string v8, "jump"

    const-string v11, "High Jump"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0xf

    aput-object v8, v5, v10

    const-string v8, "zoom"

    const-string v11, "Fast Zoom"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x10

    aput-object v8, v5, v10

    const-string v8, "speed2"

    const-string v11, "Speed Boost"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x11

    aput-object v8, v5, v10

    .line 114
    const-string v8, "pbcheat"

    invoke-virtual {v1, v8, v6}, Lcom/vg/n/CheatMenu$MenuService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    const/4 v11, 0x0

    :goto_0
    if-ge v11, v9, :cond_0

    .line 115
    aget-object v12, v5, v11

    .line 116
    new-instance v13, Landroid/widget/CheckBox;

    invoke-direct {v13, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 117
    aget-object v14, v12, v3

    invoke-virtual {v13, v14}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/4 v14, -0x1

    .line 118
    invoke-virtual {v13, v14}, Landroid/widget/CheckBox;->setTextColor(I)V

    const/high16 v14, 0x41300000    # 11.0f

    .line 119
    invoke-virtual {v13, v14}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 120
    aget-object v14, v12, v6

    invoke-interface {v8, v14, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 121
    new-instance v14, Lcom/vg/n/CheatMenu$MenuService$1;

    invoke-direct {v14, v1, v12}, Lcom/vg/n/CheatMenu$MenuService$1;-><init>(Lcom/vg/n/CheatMenu$MenuService;[Ljava/lang/String;)V

    invoke-virtual {v13, v14}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 129
    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 132
    :cond_0
    # Keep the full feature list in a bounded ScrollView. The old build added
    # the panel directly to the overlay, so Android clipped the lower rows.
    new-instance v12, Landroid/widget/ScrollView;

    invoke-direct {v12, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/16 v13, 0xf0

    invoke-direct {v1, v13}, Lcom/vg/n/CheatMenu$MenuService;->dp(I)I

    move-result v13

    const/16 v14, 0x1a4

    invoke-direct {v1, v14}, Lcom/vg/n/CheatMenu$MenuService;->dp(I)I

    move-result v14

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v15}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v13, 0x8

    invoke-virtual {v12, v13}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v12, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # Capture the scroll container before v12 is reused for the WindowManager
    # width register below. Passing the later integer value caused a runtime
    # verifier failure when the touch listener was constructed.
    new-instance v0, Lcom/vg/n/CheatMenu$MenuService$2;

    invoke-direct {v0, v1, v12}, Lcom/vg/n/CheatMenu$MenuService$2;-><init>(Lcom/vg/n/CheatMenu$MenuService;Landroid/view/View;)V

    invoke-virtual {v4, v0}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 135
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v0, v3, :cond_1

    const/16 v0, 0x7f6

    const/16 v14, 0x7f6

    goto :goto_1

    :cond_1
    const/16 v0, 0x7d2

    const/16 v14, 0x7d2

    .line 138
    :goto_1
    new-instance v11, Landroid/view/WindowManager$LayoutParams;

    const/16 v15, 0x108

    const/16 v16, -0x3

    const/4 v12, -0x2

    const/4 v13, -0x2

    invoke-direct/range {v11 .. v16}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v11, v1, Lcom/vg/n/CheatMenu$MenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    const v0, 0x800033

    .line 145
    iput v0, v11, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 146
    iget-object v0, v1, Lcom/vg/n/CheatMenu$MenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v1, v10}, Lcom/vg/n/CheatMenu$MenuService;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 147
    iget-object v0, v1, Lcom/vg/n/CheatMenu$MenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x28

    invoke-direct {v1, v3}, Lcom/vg/n/CheatMenu$MenuService;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 176
    iput-object v2, v1, Lcom/vg/n/CheatMenu$MenuService;->root:Landroid/view/View;

    .line 178
    :try_start_0
    iget-object v0, v1, Lcom/vg/n/CheatMenu$MenuService;->wm:Landroid/view/WindowManager;

    iget-object v3, v1, Lcom/vg/n/CheatMenu$MenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v2, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    # Application.onCreate runs before the menu preferences are serialized.
    # Persist the defaults first, then rebuild the cache from the actual cfg.
    invoke-static {v1}, Lcom/vg/n/CheatMenu;->writeCfg(Landroid/content/Context;)V

    invoke-static {v1}, Lcom/vg/n/CheatMenu;->applyAsync(Landroid/content/Context;)V

    .line 180
    const-string v0, "overlay added"

    invoke-static {v1, v0}, Lcom/vg/n/CheatMenu;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 182
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "addView "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/vg/n/CheatMenu;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 183
    invoke-virtual {v1}, Lcom/vg/n/CheatMenu$MenuService;->stopSelf()V

    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 80
    invoke-virtual {p0}, Lcom/vg/n/CheatMenu$MenuService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    return p1
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 75
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 76
    :try_start_0
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/vg/n/CheatMenu$MenuService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/vg/n/CheatMenu$MenuService;->wm:Landroid/view/WindowManager;

    invoke-direct {p0}, Lcom/vg/n/CheatMenu$MenuService;->build()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 77
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "service "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/vg/n/CheatMenu;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
