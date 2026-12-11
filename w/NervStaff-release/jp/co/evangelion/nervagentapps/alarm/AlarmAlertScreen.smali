.class public Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;
.super Landroid/app/Activity;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljp/co/evangelion/nervagentapps/alarmservice/i;


# instance fields
.field private a:Ljava/util/Timer;

.field private b:Landroid/os/Handler;

.field private c:Z

.field private d:Landroid/graphics/drawable/AnimationDrawable;

.field private e:Landroid/widget/ImageView;

.field private f:Landroid/widget/ImageView;

.field private g:Landroid/content/Context;

.field private h:Ljava/lang/Integer;

.field private i:Ljava/util/Date;

.field private j:I


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a:Ljava/util/Timer;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->b:Landroid/os/Handler;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->c:Z

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->f:Landroid/widget/ImageView;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->g:Landroid/content/Context;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->h:Ljava/lang/Integer;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->i:Ljava/util/Date;

    const/16 v0, 0xf

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->j:I

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)Landroid/os/Handler;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->b:Landroid/os/Handler;

    return-object v0
.end method

.method public static a(Landroid/content/Context;ILjava/lang/String;)V
    .registers 5

    new-instance v0, Landroid/content/Intent;

    const-class v1, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10050000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v1, "ID"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "PACKAGE_NAME"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;I)V
    .registers 2

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->b(I)V

    return-void
.end method

.method private a(Z)V
    .registers 6

    const/4 v3, 0x4

    const/4 v2, 0x0

    const v0, 0x7f070005

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f070006

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-nez p1, :cond_19

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_18
    return-void

    :cond_19
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_18
.end method

.method static synthetic b(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->j:I

    return v0
.end method

.method private b(I)V
    .registers 10

    const/4 v1, 0x0

    if-eqz p1, :cond_60

    div-int/lit8 v0, p1, 0x3c

    if-eqz v0, :cond_5d

    div-int/lit8 v2, v0, 0xa

    rem-int/lit8 v0, v0, 0xa

    :goto_b
    rem-int/lit8 v4, p1, 0x3c

    if-eqz v4, :cond_58

    div-int/lit8 v3, v4, 0xa

    rem-int/lit8 v1, v4, 0xa

    move v4, v1

    move v5, v3

    move v6, v0

    move v7, v2

    :goto_17
    const v0, 0x7f07000d

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const v1, 0x7f07000e

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f070010

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const v3, 0x7f070011

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    invoke-static {v7}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->c(I)I

    move-result v7

    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-static {v6}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->c(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-static {v5}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->c(I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-static {v4}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->c(I)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    :cond_58
    move v4, v1

    move v5, v1

    move v6, v0

    move v7, v2

    goto :goto_17

    :cond_5d
    move v0, v1

    move v2, v1

    goto :goto_b

    :cond_60
    move v4, v1

    move v5, v1

    move v6, v1

    move v7, v1

    goto :goto_17
.end method

.method private static c(I)I
    .registers 2

    const v0, 0x7f0200e6

    packed-switch p0, :pswitch_data_2c

    :goto_6
    :pswitch_6
    return v0

    :pswitch_7
    const v0, 0x7f0200e7

    goto :goto_6

    :pswitch_b
    const v0, 0x7f0200e8

    goto :goto_6

    :pswitch_f
    const v0, 0x7f0200e9

    goto :goto_6

    :pswitch_13
    const v0, 0x7f0200ea

    goto :goto_6

    :pswitch_17
    const v0, 0x7f0200eb

    goto :goto_6

    :pswitch_1b
    const v0, 0x7f0200ec

    goto :goto_6

    :pswitch_1f
    const v0, 0x7f0200ed

    goto :goto_6

    :pswitch_23
    const v0, 0x7f0200ee

    goto :goto_6

    :pswitch_27
    const v0, 0x7f0200ef

    goto :goto_6

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_6
        :pswitch_7
        :pswitch_b
        :pswitch_f
        :pswitch_13
        :pswitch_17
        :pswitch_1b
        :pswitch_1f
        :pswitch_23
        :pswitch_27
    .end packed-switch
.end method

.method static synthetic c(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)Ljava/util/Date;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->i:Ljava/util/Date;

    return-object v0
.end method

.method private c()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a:Ljava/util/Timer;

    if-eqz v0, :cond_c

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a:Ljava/util/Timer;

    :cond_c
    return-void
.end method

.method static synthetic d(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)Ljava/util/Timer;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a:Ljava/util/Timer;

    return-object v0
.end method

.method private d()V
    .registers 5

    const v3, 0x7f070005

    const/4 v2, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_f

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    :cond_f
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    if-eqz v0, :cond_2a

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->destroyDrawingCache()V

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    :cond_2a
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->f:Landroid/widget/ImageView;

    if-eqz v0, :cond_4a

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->f:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->f:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->f:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->destroyDrawingCache()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->f:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->f:Landroid/widget/ImageView;

    :cond_4a
    return-void
.end method

.method static synthetic e(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a:Ljava/util/Timer;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_f

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/DrawableContainer;->selectDrawable(I)Z

    :cond_f
    return-void
.end method

.method public final a(I)V
    .registers 5

    packed-switch p1, :pswitch_data_1e

    const-string v0, "AlarmAlertScreen"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onChangeState unknown id : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_17
    :pswitch_17
    return-void

    :pswitch_18
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a(Z)V

    goto :goto_17

    nop

    :pswitch_data_1e
    .packed-switch 0x1
        :pswitch_18
        :pswitch_17
        :pswitch_17
    .end packed-switch
.end method

.method public final a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .registers 11

    const/4 v5, 0x0

    const v2, 0x7f070005

    const/4 v4, 0x0

    const/4 v3, -0x2

    if-nez p1, :cond_40

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    if-eqz v1, :cond_21

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/view/View;->clearAnimation()V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/view/View;->destroyDrawingCache()V

    iput-object v5, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    :cond_21
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    const v2, 0x7f02010f

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_3f
    :goto_3f
    return-void

    :cond_40
    invoke-static {p0, p1}, Ljp/co/evangelion/nervagentapps/a/f;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->g:Landroid/content/Context;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->g:Landroid/content/Context;

    if-nez v0, :cond_5f

    const-string v0, "AlarmAlertScreen"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getTargetContext failed! : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3f

    :cond_5f
    if-eqz p2, :cond_e9

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->h:Ljava/lang/Integer;

    if-eqz v0, :cond_71

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->h:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_e9

    :cond_71
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d()V

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->g:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iput-object p3, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->h:Ljava/lang/Integer;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->h:Ljava/lang/Integer;

    if-eqz v1, :cond_fb

    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->g:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->f:Landroid/widget/ImageView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->f:Landroid/widget/ImageView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->f:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->g:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->f:Landroid/widget/ImageView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/DrawableContainer;->setDither(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/AnimationDrawable;->setOneShot(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/DrawableContainer;->selectDrawable(I)Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    :cond_e9
    :goto_e9
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_3f

    if-eqz p4, :cond_3f

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    goto/16 :goto_3f

    :cond_fb
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_e9

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    iput-object v5, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    goto :goto_e9
.end method

.method public final a(Ljava/util/Date;I)V
    .registers 11

    const/4 v5, 0x0

    const-wide/16 v2, 0x3e8

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/DrawableContainer;->selectDrawable(I)Z

    :cond_11
    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->i:Ljava/util/Date;

    iput p2, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->j:I

    const v0, 0x7f070005

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f070006

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iget v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->j:I

    int-to-long v4, v1

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iget-object v6, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->i:Ljava/util/Date;

    invoke-virtual {v6}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    sub-long/2addr v0, v6

    div-long/2addr v0, v2

    sub-long v0, v4, v0

    long-to-int v0, v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->b(I)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->c()V

    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a:Ljava/util/Timer;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a:Ljava/util/Timer;

    new-instance v1, Ljp/co/evangelion/nervagentapps/alarm/a;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/alarm/a;-><init>(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)V

    move-wide v4, v2

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method public final b()V
    .registers 1

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_e

    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    :goto_b
    return v0

    :sswitch_c
    const/4 v0, 0x1

    goto :goto_b

    :sswitch_data_e
    .sparse-switch
        0x4 -> :sswitch_c
        0x52 -> :sswitch_c
    .end sparse-switch
.end method

.method public onClick(Landroid/view/View;)V
    .registers 6

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_24

    const-string v1, "AlarmAlertScreen"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown click id! : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1b
    return-void

    :sswitch_1c
    invoke-static {}, Ljp/co/evangelion/nervagentapps/alarmservice/h;->d()Z

    goto :goto_1b

    :sswitch_20
    invoke-static {}, Ljp/co/evangelion/nervagentapps/alarmservice/h;->c()Z

    goto :goto_1b

    :sswitch_data_24
    .sparse-switch
        0x7f070005 -> :sswitch_1c
        0x7f070013 -> :sswitch_20
    .end sparse-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/high16 v0, 0x7f030000

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    const v0, 0x7f070005

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f070013

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x2

    invoke-static {}, Ljp/co/evangelion/nervagentapps/alarmservice/h;->b()I

    move-result v1

    if-ne v0, v1, :cond_27

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a(Z)V

    :cond_27
    invoke-static {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/h;->a(Ljp/co/evangelion/nervagentapps/alarmservice/i;)Z

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    const/4 v1, 0x0

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->c:Z

    if-nez v0, :cond_15

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->c()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d()V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->h:Ljava/lang/Integer;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->g:Landroid/content/Context;

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->c:Z

    :cond_15
    invoke-static {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/h;->b(Ljp/co/evangelion/nervagentapps/alarmservice/i;)Z

    return-void
.end method

.method protected onPause()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method public onStart()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method
