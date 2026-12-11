.class public Ljp/co/evangelion/nervagentapps/NervStaffActivity;
.super Landroid/app/Activity;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljp/co/evangelion/nervagentapps/b;


# static fields
.field private static synthetic l:[I


# instance fields
.field private a:Ljp/co/evangelion/nervagentapps/f/e;

.field private b:Ljp/co/evangelion/nervagentapps/b/b;

.field private c:Ljp/co/evangelion/nervagentapps/b/a;

.field private d:Ljp/co/evangelion/nervagentapps/d/a;

.field private e:Ljp/co/evangelion/nervagentapps/alarm/l;

.field private f:Ljp/co/evangelion/nervagentapps/alarm/c;

.field private g:Ljp/co/evangelion/nervagentapps/h/a;

.field private h:Ljp/co/evangelion/nervagentapps/e/a;

.field private i:Ljp/co/evangelion/nervagentapps/i/a;

.field private j:Landroid/widget/ViewFlipper;

.field private k:Ljp/co/evangelion/nervagentapps/c/m;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a:Ljp/co/evangelion/nervagentapps/f/e;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->b:Ljp/co/evangelion/nervagentapps/b/b;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c:Ljp/co/evangelion/nervagentapps/b/a;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->d:Ljp/co/evangelion/nervagentapps/d/a;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->e:Ljp/co/evangelion/nervagentapps/alarm/l;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->f:Ljp/co/evangelion/nervagentapps/alarm/c;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->g:Ljp/co/evangelion/nervagentapps/h/a;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->h:Ljp/co/evangelion/nervagentapps/e/a;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->i:Ljp/co/evangelion/nervagentapps/i/a;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/NervStaffActivity;)Ljp/co/evangelion/nervagentapps/c/m;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    return-object v0
.end method

.method private a(ILjava/lang/Object;)V
    .registers 13

    const v9, 0x7f08001b

    const v4, 0x7f08001a

    const/4 v8, 0x4

    const/4 v7, 0x0

    const/4 v3, 0x0

    sparse-switch p1, :sswitch_data_24e

    const-string v0, "NervStaffActivity"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown id:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_20
    :goto_20
    return-void

    :sswitch_21
    const v0, 0x7f0700ab

    move v1, v0

    :goto_25
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    if-nez v0, :cond_95

    const v0, 0x7f0700aa

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ViewFlipper;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    const v2, 0x7f04000a

    invoke-static {p0, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ViewAnimator;->setInAnimation(Landroid/view/animation/Animation;)V

    const v2, 0x7f04000b

    invoke-static {p0, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ViewAnimator;->setOutAnimation(Landroid/view/animation/Animation;)V

    move-object v2, v3

    :goto_4b
    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/e;->a()Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    packed-switch v1, :pswitch_data_274

    const-string v0, "NervStaffActivity"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown id:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_20

    :sswitch_6d
    const v0, 0x7f0700ac

    move v1, v0

    goto :goto_25

    :sswitch_72
    const v0, 0x7f0700ad

    move v1, v0

    goto :goto_25

    :sswitch_77
    const v0, 0x7f0700ae

    move v1, v0

    goto :goto_25

    :sswitch_7c
    const v0, 0x7f0700af

    move v1, v0

    goto :goto_25

    :sswitch_81
    const v0, 0x7f0700b0

    move v1, v0

    goto :goto_25

    :sswitch_86
    const v0, 0x7f0700b1

    move v1, v0

    goto :goto_25

    :sswitch_8b
    const v0, 0x7f0700b2

    move v1, v0

    goto :goto_25

    :sswitch_90
    const v0, 0x7f0700b3

    move v1, v0

    goto :goto_25

    :cond_95
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    invoke-virtual {v0}, Landroid/widget/ViewAnimator;->getCurrentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    if-eq v1, v0, :cond_20

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->b()Ljp/co/evangelion/nervagentapps/a;

    move-result-object v0

    move-object v2, v0

    goto :goto_4b

    :pswitch_a7
    const v0, 0x7f080013

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v0, 0x7f080014

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->b:Ljp/co/evangelion/nervagentapps/b/b;

    move-object v5, v4

    move v6, v7

    move-object v4, v1

    move-object v1, v0

    :goto_bb
    const v0, 0x7f0700a5

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-nez v4, :cond_232

    const-string v4, ""

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_cb
    const v0, 0x7f0700a6

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v3, :cond_237

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    :goto_d7
    const v0, 0x7f0700a8

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-nez v1, :cond_248

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_e7
    if-eqz v2, :cond_ec

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/a;->f()V

    :cond_ec
    if-eqz v5, :cond_f4

    invoke-virtual {v5, p2}, Ljp/co/evangelion/nervagentapps/a;->a(Ljava/lang/Object;)V

    invoke-virtual {v5}, Ljp/co/evangelion/nervagentapps/a;->e()V

    :cond_f4
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    invoke-virtual {v0, v6}, Landroid/widget/ViewAnimator;->setDisplayedChild(I)V

    if-eqz v5, :cond_20

    invoke-virtual {v5, p2}, Ljp/co/evangelion/nervagentapps/a;->a(Ljava/lang/Object;)V

    invoke-virtual {v5}, Ljp/co/evangelion/nervagentapps/a;->d()V

    goto/16 :goto_20

    :pswitch_103
    const/4 v5, 0x1

    const v1, 0x7f070129

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c()I

    move-result v4

    if-ne v1, v4, :cond_11e

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a:Ljp/co/evangelion/nervagentapps/f/e;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/e;->b()Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/e;->a(Ljp/co/evangelion/nervagentapps/f/f;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/e;->a()Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    :cond_11e
    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->j()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const v9, 0x7f080015

    invoke-virtual {v6, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->s()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c:Ljp/co/evangelion/nervagentapps/b/a;

    move v6, v5

    move-object v5, v4

    move-object v4, v1

    move-object v1, v0

    goto/16 :goto_bb

    :pswitch_146
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/e;->b()Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    if-eqz v0, :cond_193

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->c()Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->c()Ljava/lang/String;

    move-result-object v1

    const-string v4, ""

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1aa

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    if-eqz v0, :cond_171

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_16f

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_16f
    iput-object v3, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    :cond_171
    new-instance v0, Ljp/co/evangelion/nervagentapps/c/m;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/c/m;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    new-instance v1, Ljp/co/evangelion/nervagentapps/d;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/d;-><init>(Ljp/co/evangelion/nervagentapps/NervStaffActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    new-instance v1, Ljp/co/evangelion/nervagentapps/e;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/e;-><init>(Ljp/co/evangelion/nervagentapps/NervStaffActivity;)V

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/c/m;->a(Ljp/co/evangelion/nervagentapps/c/q;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c/p;->b:Ljp/co/evangelion/nervagentapps/c/p;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/c/m;->b(Ljp/co/evangelion/nervagentapps/c/p;)V

    :cond_193
    :pswitch_193
    const/4 v5, 0x3

    const v0, 0x7f080018

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v0, 0x7f080019

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->h:Ljp/co/evangelion/nervagentapps/e/a;

    move v6, v5

    move-object v5, v4

    move-object v4, v1

    move-object v1, v0

    goto/16 :goto_bb

    :cond_1aa
    const/4 v5, 0x2

    const v1, 0x7f080016

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->j()Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f080017

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->d:Ljp/co/evangelion/nervagentapps/d/a;

    move v6, v5

    move-object v5, v4

    move-object v4, v1

    move-object v1, v0

    goto/16 :goto_bb

    :pswitch_1c5
    invoke-virtual {v6, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->j()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v5, v3

    move v6, v8

    move-object v3, v1

    move-object v1, v0

    goto/16 :goto_bb

    :pswitch_1d7
    const/4 v5, 0x5

    invoke-virtual {v6, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->j()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->i:Ljp/co/evangelion/nervagentapps/i/a;

    move v6, v5

    move-object v5, v4

    move-object v4, v1

    move-object v1, v0

    goto/16 :goto_bb

    :pswitch_1ec
    const/4 v5, 0x6

    const v0, 0x7f08001c

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v0, 0x7f08001d

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->e:Ljp/co/evangelion/nervagentapps/alarm/l;

    move v6, v5

    move-object v5, v4

    move-object v4, v1

    move-object v1, v0

    goto/16 :goto_bb

    :pswitch_203
    const/4 v5, 0x7

    const v0, 0x7f08001c

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v0, 0x7f08001d

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->f:Ljp/co/evangelion/nervagentapps/alarm/c;

    move v6, v5

    move-object v5, v4

    move-object v4, v1

    move-object v1, v0

    goto/16 :goto_bb

    :pswitch_21a
    const/16 v5, 0x8

    const v0, 0x7f08001e

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v0, 0x7f08001f

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->g:Ljp/co/evangelion/nervagentapps/h/a;

    move v6, v5

    move-object v5, v4

    move-object v4, v1

    move-object v1, v0

    goto/16 :goto_bb

    :cond_232
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_cb

    :cond_237
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0700a7

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_d7

    :cond_248
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_e7

    nop

    :sswitch_data_24e
    .sparse-switch
        0x7f070001 -> :sswitch_86
        0x7f0700c1 -> :sswitch_8b
        0x7f07010d -> :sswitch_6d
        0x7f070127 -> :sswitch_21
        0x7f070129 -> :sswitch_72
        0x7f070130 -> :sswitch_77
        0x7f070132 -> :sswitch_90
        0x7f070162 -> :sswitch_7c
        0x7f070163 -> :sswitch_81
    .end sparse-switch

    :pswitch_data_274
    .packed-switch 0x7f0700ab
        :pswitch_a7
        :pswitch_103
        :pswitch_146
        :pswitch_193
        :pswitch_1c5
        :pswitch_1d7
        :pswitch_1ec
        :pswitch_203
        :pswitch_21a
    .end packed-switch
.end method

.method private b()Ljp/co/evangelion/nervagentapps/a;
    .registers 4

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c()I

    move-result v0

    sparse-switch v0, :sswitch_data_52

    const-string v0, "NervStaffActivity"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown id:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UnKnown id:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    :sswitch_38
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->b:Ljp/co/evangelion/nervagentapps/b/b;

    :goto_3a
    return-object v0

    :sswitch_3b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c:Ljp/co/evangelion/nervagentapps/b/a;

    goto :goto_3a

    :sswitch_3e
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->d:Ljp/co/evangelion/nervagentapps/d/a;

    goto :goto_3a

    :sswitch_41
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->h:Ljp/co/evangelion/nervagentapps/e/a;

    goto :goto_3a

    :sswitch_44
    const/4 v0, 0x0

    goto :goto_3a

    :sswitch_46
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->i:Ljp/co/evangelion/nervagentapps/i/a;

    goto :goto_3a

    :sswitch_49
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->e:Ljp/co/evangelion/nervagentapps/alarm/l;

    goto :goto_3a

    :sswitch_4c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->f:Ljp/co/evangelion/nervagentapps/alarm/c;

    goto :goto_3a

    :sswitch_4f
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->g:Ljp/co/evangelion/nervagentapps/h/a;

    goto :goto_3a

    :sswitch_data_52
    .sparse-switch
        0x7f070001 -> :sswitch_49
        0x7f0700c1 -> :sswitch_4c
        0x7f07010d -> :sswitch_3b
        0x7f070127 -> :sswitch_38
        0x7f070129 -> :sswitch_3e
        0x7f070130 -> :sswitch_41
        0x7f070132 -> :sswitch_4f
        0x7f070162 -> :sswitch_44
        0x7f070163 -> :sswitch_46
    .end sparse-switch
.end method

.method private c()I
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    invoke-virtual {v0}, Landroid/widget/ViewAnimator;->getCurrentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_5a

    const-string v1, "NervStaffActivity"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown id:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "UnKnown id:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_36
    const v0, 0x7f070127

    :goto_39
    return v0

    :pswitch_3a
    const v0, 0x7f07010d

    goto :goto_39

    :pswitch_3e
    const v0, 0x7f070129

    goto :goto_39

    :pswitch_42
    const v0, 0x7f070130

    goto :goto_39

    :pswitch_46
    const v0, 0x7f070162

    goto :goto_39

    :pswitch_4a
    const v0, 0x7f070163

    goto :goto_39

    :pswitch_4e
    const v0, 0x7f070001

    goto :goto_39

    :pswitch_52
    const v0, 0x7f0700c1

    goto :goto_39

    :pswitch_56
    const v0, 0x7f070132

    goto :goto_39

    :pswitch_data_5a
    .packed-switch 0x7f0700ab
        :pswitch_36
        :pswitch_3a
        :pswitch_3e
        :pswitch_42
        :pswitch_46
        :pswitch_4a
        :pswitch_4e
        :pswitch_52
        :pswitch_56
    .end packed-switch
.end method

.method private static synthetic d()[I
    .registers 3

    sget-object v0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->l:[I

    if-eqz v0, :cond_5

    :goto_4
    return-object v0

    :cond_5
    invoke-static {}, Ljp/co/evangelion/nervagentapps/c;->values()[Ljp/co/evangelion/nervagentapps/c;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->h:Ljp/co/evangelion/nervagentapps/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_16} :catch_7e

    :goto_16
    :try_start_16
    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->g:Ljp/co/evangelion/nervagentapps/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_1f} :catch_7c

    :goto_1f
    :try_start_1f
    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->b:Ljp/co/evangelion/nervagentapps/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_28} :catch_7a

    :goto_28
    :try_start_28
    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->a:Ljp/co/evangelion/nervagentapps/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_31} :catch_78

    :goto_31
    :try_start_31
    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->j:Ljp/co/evangelion/nervagentapps/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_3b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_3b} :catch_76

    :goto_3b
    :try_start_3b
    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->d:Ljp/co/evangelion/nervagentapps/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_44
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3b .. :try_end_44} :catch_74

    :goto_44
    :try_start_44
    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->c:Ljp/co/evangelion/nervagentapps/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_44 .. :try_end_4d} :catch_72

    :goto_4d
    :try_start_4d
    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->i:Ljp/co/evangelion/nervagentapps/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_57
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4d .. :try_end_57} :catch_70

    :goto_57
    :try_start_57
    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->e:Ljp/co/evangelion/nervagentapps/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_60
    .catch Ljava/lang/NoSuchFieldError; {:try_start_57 .. :try_end_60} :catch_6e

    :goto_60
    :try_start_60
    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->f:Ljp/co/evangelion/nervagentapps/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_69
    .catch Ljava/lang/NoSuchFieldError; {:try_start_60 .. :try_end_69} :catch_6c

    :goto_69
    sput-object v0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->l:[I

    goto :goto_4

    :catch_6c
    move-exception v1

    goto :goto_69

    :catch_6e
    move-exception v1

    goto :goto_60

    :catch_70
    move-exception v1

    goto :goto_57

    :catch_72
    move-exception v1

    goto :goto_4d

    :catch_74
    move-exception v1

    goto :goto_44

    :catch_76
    move-exception v1

    goto :goto_3b

    :catch_78
    move-exception v1

    goto :goto_31

    :catch_7a
    move-exception v1

    goto :goto_28

    :catch_7c
    move-exception v1

    goto :goto_1f

    :catch_7e
    move-exception v1

    goto :goto_16
.end method


# virtual methods
.method public final a()Landroid/content/Context;
    .registers 1

    return-object p0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/c;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(Ljp/co/evangelion/nervagentapps/c;Ljava/lang/Object;)V

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/c;Ljava/lang/Object;)V
    .registers 7

    const v1, 0x7f0700c1

    const v0, 0x7f070001

    invoke-static {}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->d()[I

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_54

    const-string v0, "NervStaffActivity"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unknown id : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2b
    return-void

    :pswitch_2c
    const v0, 0x7f070127

    :cond_2f
    :goto_2f
    :pswitch_2f
    invoke-direct {p0, v0, p2}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(ILjava/lang/Object;)V

    goto :goto_2b

    :pswitch_33
    const v0, 0x7f07010d

    goto :goto_2f

    :pswitch_37
    const v0, 0x7f070129

    goto :goto_2f

    :pswitch_3b
    const v0, 0x7f070130

    goto :goto_2f

    :pswitch_3f
    const v0, 0x7f070163

    goto :goto_2f

    :pswitch_43
    move v0, v1

    goto :goto_2f

    :pswitch_45
    const v0, 0x7f070132

    goto :goto_2f

    :pswitch_49
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->e:Ljp/co/evangelion/nervagentapps/alarm/l;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/alarm/l;->p()Z

    move-result v2

    if-nez v2, :cond_2f

    move v0, v1

    goto :goto_2f

    nop

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_2c
        :pswitch_33
        :pswitch_37
        :pswitch_3b
        :pswitch_3f
        :pswitch_3f
        :pswitch_2f
        :pswitch_43
        :pswitch_45
        :pswitch_49
    .end packed-switch
.end method

.method public final a(Landroid/content/Intent;Ljp/co/evangelion/nervagentapps/a;)Z
    .registers 8

    const/4 v0, 0x0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->b:Ljp/co/evangelion/nervagentapps/b/b;

    if-ne v1, p2, :cond_12

    sget-object v1, Ljp/co/evangelion/nervagentapps/f;->b:Ljp/co/evangelion/nervagentapps/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f;->a()I

    move-result v1

    or-int/lit8 v1, v1, 0x0

    :goto_d
    :try_start_d
    invoke-virtual {p0, p1, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_10
    .catch Landroid/content/ActivityNotFoundException; {:try_start_d .. :try_end_10} :catch_86

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c:Ljp/co/evangelion/nervagentapps/b/a;

    if-ne v1, p2, :cond_1f

    sget-object v1, Ljp/co/evangelion/nervagentapps/f;->c:Ljp/co/evangelion/nervagentapps/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f;->a()I

    move-result v1

    or-int/lit8 v1, v1, 0x0

    goto :goto_d

    :cond_1f
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->d:Ljp/co/evangelion/nervagentapps/d/a;

    if-ne v1, p2, :cond_2c

    sget-object v1, Ljp/co/evangelion/nervagentapps/f;->d:Ljp/co/evangelion/nervagentapps/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f;->a()I

    move-result v1

    or-int/lit8 v1, v1, 0x0

    goto :goto_d

    :cond_2c
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->h:Ljp/co/evangelion/nervagentapps/e/a;

    if-ne v1, p2, :cond_39

    sget-object v1, Ljp/co/evangelion/nervagentapps/f;->e:Ljp/co/evangelion/nervagentapps/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f;->a()I

    move-result v1

    or-int/lit8 v1, v1, 0x0

    goto :goto_d

    :cond_39
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->i:Ljp/co/evangelion/nervagentapps/i/a;

    if-ne v1, p2, :cond_46

    sget-object v1, Ljp/co/evangelion/nervagentapps/f;->f:Ljp/co/evangelion/nervagentapps/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f;->a()I

    move-result v1

    or-int/lit8 v1, v1, 0x0

    goto :goto_d

    :cond_46
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->e:Ljp/co/evangelion/nervagentapps/alarm/l;

    if-ne v1, p2, :cond_53

    sget-object v1, Ljp/co/evangelion/nervagentapps/f;->g:Ljp/co/evangelion/nervagentapps/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f;->a()I

    move-result v1

    or-int/lit8 v1, v1, 0x0

    goto :goto_d

    :cond_53
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->f:Ljp/co/evangelion/nervagentapps/alarm/c;

    if-ne v1, p2, :cond_60

    sget-object v1, Ljp/co/evangelion/nervagentapps/f;->h:Ljp/co/evangelion/nervagentapps/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f;->a()I

    move-result v1

    or-int/lit8 v1, v1, 0x0

    goto :goto_d

    :cond_60
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->g:Ljp/co/evangelion/nervagentapps/h/a;

    if-ne v1, p2, :cond_6d

    sget-object v1, Ljp/co/evangelion/nervagentapps/f;->i:Ljp/co/evangelion/nervagentapps/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f;->a()I

    move-result v1

    or-int/lit8 v1, v1, 0x0

    goto :goto_d

    :cond_6d
    const-string v1, "NervStaffActivity"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown child:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catch_86
    move-exception v1

    const-string v2, "NervStaffActivity"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "startActivity:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_11
.end method

.method public findViewById(I)Landroid/view/View;
    .registers 3

    invoke-super {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getContentResolver()Landroid/content/ContentResolver;
    .registers 2

    invoke-super {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    return-object v0
.end method

.method public getResources()Landroid/content/res/Resources;
    .registers 2

    invoke-super {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 7

    const/4 v0, 0x0

    invoke-static {p1}, Ljp/co/evangelion/nervagentapps/f;->b(I)I

    move-result v1

    sget-object v2, Ljp/co/evangelion/nervagentapps/f;->b:Ljp/co/evangelion/nervagentapps/f;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f;->k:I

    if-ne v1, v2, :cond_24

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->b:Ljp/co/evangelion/nervagentapps/b/b;

    :cond_d
    :goto_d
    if-nez v0, :cond_63

    const-string v0, "NervStaffActivity"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Child is not registered:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_23
    return-void

    :cond_24
    sget-object v2, Ljp/co/evangelion/nervagentapps/f;->c:Ljp/co/evangelion/nervagentapps/f;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f;->k:I

    if-ne v1, v2, :cond_2d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c:Ljp/co/evangelion/nervagentapps/b/a;

    goto :goto_d

    :cond_2d
    sget-object v2, Ljp/co/evangelion/nervagentapps/f;->d:Ljp/co/evangelion/nervagentapps/f;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f;->k:I

    if-ne v1, v2, :cond_36

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->d:Ljp/co/evangelion/nervagentapps/d/a;

    goto :goto_d

    :cond_36
    sget-object v2, Ljp/co/evangelion/nervagentapps/f;->e:Ljp/co/evangelion/nervagentapps/f;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f;->k:I

    if-ne v1, v2, :cond_3f

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->h:Ljp/co/evangelion/nervagentapps/e/a;

    goto :goto_d

    :cond_3f
    sget-object v2, Ljp/co/evangelion/nervagentapps/f;->f:Ljp/co/evangelion/nervagentapps/f;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f;->k:I

    if-ne v1, v2, :cond_48

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->i:Ljp/co/evangelion/nervagentapps/i/a;

    goto :goto_d

    :cond_48
    sget-object v2, Ljp/co/evangelion/nervagentapps/f;->g:Ljp/co/evangelion/nervagentapps/f;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f;->k:I

    if-ne v1, v2, :cond_51

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->e:Ljp/co/evangelion/nervagentapps/alarm/l;

    goto :goto_d

    :cond_51
    sget-object v2, Ljp/co/evangelion/nervagentapps/f;->h:Ljp/co/evangelion/nervagentapps/f;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f;->k:I

    if-ne v1, v2, :cond_5a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->f:Ljp/co/evangelion/nervagentapps/alarm/c;

    goto :goto_d

    :cond_5a
    sget-object v2, Ljp/co/evangelion/nervagentapps/f;->i:Ljp/co/evangelion/nervagentapps/f;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f;->k:I

    if-ne v1, v2, :cond_d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->g:Ljp/co/evangelion/nervagentapps/h/a;

    goto :goto_d

    :cond_63
    invoke-static {p1}, Ljp/co/evangelion/nervagentapps/f;->a(I)S

    move-result v1

    invoke-virtual {v0, v1, p2, p3}, Ljp/co/evangelion/nervagentapps/a;->a(SILandroid/content/Intent;)V

    goto :goto_23
.end method

.method public onClick(Landroid/view/View;)V
    .registers 6

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_3c

    const-string v1, "NervStaffActivity"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown id:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1b
    return-void

    :pswitch_1c
    const v0, 0x7f070127

    :goto_1f
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(ILjava/lang/Object;)V

    goto :goto_1b

    :pswitch_24
    const v0, 0x7f070130

    goto :goto_1f

    :pswitch_28
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->e:Ljp/co/evangelion/nervagentapps/alarm/l;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/alarm/l;->p()Z

    move-result v0

    if-eqz v0, :cond_34

    const v0, 0x7f070001

    goto :goto_1f

    :cond_34
    const v0, 0x7f0700c1

    goto :goto_1f

    :pswitch_38
    const v0, 0x7f070132

    goto :goto_1f

    :pswitch_data_3c
    .packed-switch 0x7f0700b4
        :pswitch_1c
        :pswitch_24
        :pswitch_28
        :pswitch_38
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 9

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v1, "SH-06DNERV"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "NervStaffActivity"

    const-string v1, "not supported model."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :goto_17
    return-void

    :cond_18
    const v0, 0x7f03000b

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    invoke-static {p0}, Ljp/co/evangelion/nervagentapps/f/m;->a(Landroid/content/Context;)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->d()Ljp/co/evangelion/nervagentapps/f/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-static {p0}, Ljp/co/evangelion/nervagentapps/f/a/e;->a(Landroid/content/Context;)V

    invoke-static {p0}, Ljp/co/evangelion/nervagentapps/f/a/d;->a(Landroid/content/Context;)V

    invoke-static {p0}, Ljp/co/evangelion/nervagentapps/f/a/b;->a(Landroid/content/Context;)V

    invoke-static {p0}, Ljp/co/evangelion/nervagentapps/a/c;->a(Landroid/content/Context;)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-instance v2, Ljp/co/evangelion/nervagentapps/f/f;

    invoke-direct {v2}, Ljp/co/evangelion/nervagentapps/f/f;-><init>()V

    const-string v3, "contents.ini"

    const-string v4, "PROFILE"

    const-string v5, "NAME"

    const-string v6, ""

    invoke-static {p0, v3, v4, v5, v6}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/f;->b(Ljava/lang/String;)V

    const-string v3, "contents.ini"

    const-string v4, "PROFILE"

    const-string v5, "NAME_E"

    const-string v6, ""

    invoke-static {p0, v3, v4, v5, v6}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/f;->c(Ljava/lang/String;)V

    const-string v3, "contents.ini"

    const-string v4, "PROFILE"

    const-string v5, "DEPARTMENT"

    const-string v6, ""

    invoke-static {p0, v3, v4, v5, v6}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/f;->d(Ljava/lang/String;)V

    const-string v3, "contents.ini"

    const-string v4, "PROFILE"

    const-string v5, "CLASS_NAME"

    const-string v6, ""

    invoke-static {p0, v3, v4, v5, v6}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/f;->e(Ljava/lang/String;)V

    const-string v3, "contents.ini"

    const-string v4, "PROFILE"

    const-string v5, "CONTACT_NO"

    const-string v6, ""

    invoke-static {p0, v3, v4, v5, v6}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/f;->i(Ljava/lang/String;)V

    const-string v3, "contents.ini"

    const-string v4, "SESSION"

    const-string v5, "MESSAGE_FILE"

    const-string v6, ""

    invoke-static {p0, v3, v4, v5, v6}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/f;->g(Ljava/lang/String;)V

    const-string v3, "contents.ini"

    const-string v4, "SESSION"

    const-string v5, "VIDEO_FILE"

    const-string v6, ""

    invoke-static {p0, v3, v4, v5, v6}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/f;->h(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/f;->f(Ljava/lang/String;)V

    const-string v3, "contents.ini"

    const-string v4, "PROFILE"

    const-string v5, "THUMBNAIL"

    const-string v6, ""

    invoke-static {p0, v3, v4, v5, v6}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "drawable"

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v3}, Ljp/co/evangelion/nervagentapps/a/a;->a(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/f;->b(Landroid/graphics/Bitmap;)V

    const-string v3, "contents.ini"

    const-string v4, "PROFILE"

    const-string v5, "CONTACT_ICON"

    const-string v6, ""

    invoke-static {p0, v3, v4, v5, v6}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "drawable"

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v3}, Ljp/co/evangelion/nervagentapps/a/a;->a(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljp/co/evangelion/nervagentapps/f/f;->c(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, p0, v2}, Ljp/co/evangelion/nervagentapps/f/h;->a(Landroid/content/Context;Ljp/co/evangelion/nervagentapps/f/f;)Z

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->f()Ljp/co/evangelion/nervagentapps/f/r;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervagentapps/f/r;->a(Landroid/content/Context;)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->g()Ljp/co/evangelion/nervagentapps/f/r;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervagentapps/f/r;->a(Landroid/content/Context;)V

    new-instance v0, Ljp/co/evangelion/nervagentapps/b/b;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/b/b;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->b:Ljp/co/evangelion/nervagentapps/b/b;

    new-instance v0, Ljp/co/evangelion/nervagentapps/b/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/b/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c:Ljp/co/evangelion/nervagentapps/b/a;

    new-instance v0, Ljp/co/evangelion/nervagentapps/h/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/h/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->g:Ljp/co/evangelion/nervagentapps/h/a;

    new-instance v0, Ljp/co/evangelion/nervagentapps/d/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/d/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->d:Ljp/co/evangelion/nervagentapps/d/a;

    new-instance v0, Ljp/co/evangelion/nervagentapps/e/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/e/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->h:Ljp/co/evangelion/nervagentapps/e/a;

    new-instance v0, Ljp/co/evangelion/nervagentapps/i/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/i/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->i:Ljp/co/evangelion/nervagentapps/i/a;

    new-instance v0, Ljp/co/evangelion/nervagentapps/alarm/l;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/alarm/l;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->e:Ljp/co/evangelion/nervagentapps/alarm/l;

    new-instance v0, Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/alarm/c;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->f:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {p0}, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->a(Ljp/co/evangelion/nervagentapps/b;)V

    const v0, 0x7f070127

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(ILjava/lang/Object;)V

    const v0, 0x7f0700b4

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0700b5

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0700b6

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0700b7

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_17
.end method

.method protected onDestroy()V
    .registers 5

    const/4 v0, 0x0

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    const/4 v1, 0x0

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->a(Ljp/co/evangelion/nervagentapps/b;)V

    const/16 v1, 0x9

    new-array v1, v1, [Ljp/co/evangelion/nervagentapps/a;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->b:Ljp/co/evangelion/nervagentapps/b/b;

    aput-object v2, v1, v0

    const/4 v2, 0x1

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c:Ljp/co/evangelion/nervagentapps/b/a;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->d:Ljp/co/evangelion/nervagentapps/d/a;

    aput-object v3, v1, v2

    const/4 v2, 0x3

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->e:Ljp/co/evangelion/nervagentapps/alarm/l;

    aput-object v3, v1, v2

    const/4 v2, 0x4

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->f:Ljp/co/evangelion/nervagentapps/alarm/c;

    aput-object v3, v1, v2

    const/4 v2, 0x5

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->g:Ljp/co/evangelion/nervagentapps/h/a;

    aput-object v3, v1, v2

    const/4 v2, 0x6

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->h:Ljp/co/evangelion/nervagentapps/e/a;

    aput-object v3, v1, v2

    const/4 v2, 0x7

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->i:Ljp/co/evangelion/nervagentapps/i/a;

    aput-object v3, v1, v2

    :goto_33
    aget-object v2, v1, v0

    if-nez v2, :cond_38

    return-void

    :cond_38
    aget-object v2, v1, v0

    if-eqz v2, :cond_3f

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/a;->i()V

    :cond_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_33
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 8

    const v4, 0x7f070127

    const v3, 0x7f07010d

    const/4 v2, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x4

    if-eq p1, v1, :cond_10

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    :goto_f
    return v0

    :cond_10
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->c()I

    move-result v1

    sparse-switch v1, :sswitch_data_42

    :sswitch_17
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_f

    :sswitch_1c
    invoke-direct {p0, v4, v2}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(ILjava/lang/Object;)V

    goto :goto_f

    :sswitch_20
    invoke-direct {p0, v3, v2}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(ILjava/lang/Object;)V

    goto :goto_f

    :sswitch_24
    invoke-direct {p0, v4, v2}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(ILjava/lang/Object;)V

    goto :goto_f

    :sswitch_28
    invoke-direct {p0, v3, v2}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(ILjava/lang/Object;)V

    goto :goto_f

    :sswitch_2c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->e:Ljp/co/evangelion/nervagentapps/alarm/l;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervagentapps/alarm/l;->a(I)Z

    move-result v0

    goto :goto_f

    :sswitch_33
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->f:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervagentapps/alarm/c;->a(I)Z

    move-result v0

    goto :goto_f

    :sswitch_3a
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->g:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervagentapps/h/a;->a(I)Z

    move-result v0

    goto :goto_f

    nop

    :sswitch_data_42
    .sparse-switch
        0x7f070001 -> :sswitch_2c
        0x7f0700c1 -> :sswitch_33
        0x7f07010d -> :sswitch_1c
        0x7f070127 -> :sswitch_17
        0x7f070129 -> :sswitch_20
        0x7f070130 -> :sswitch_24
        0x7f070132 -> :sswitch_3a
        0x7f070162 -> :sswitch_28
        0x7f070163 -> :sswitch_28
    .end sparse-switch
.end method

.method protected onPause()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->b()Ljp/co/evangelion/nervagentapps/a;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/a;->h()V

    :cond_c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    if-eqz v0, :cond_20

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_1d
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->k:Ljp/co/evangelion/nervagentapps/c/m;

    :cond_20
    return-void
.end method

.method protected onResume()V
    .registers 6

    const/4 v4, 0x0

    const/4 v3, -0x1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "FUNCTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->a(Landroid/content/Context;)V

    if-eqz v1, :cond_67

    const-string v2, "MSG_NOTIFY"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    const-string v1, "FUNCTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    const-string v1, "CONTACT_ID"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v3, :cond_67

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    if-eqz v0, :cond_67

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/e;->b(Ljp/co/evangelion/nervagentapps/f/f;)V

    const v0, 0x7f070129

    invoke-direct {p0, v0, v4}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(ILjava/lang/Object;)V

    :cond_41
    :goto_41
    return-void

    :cond_42
    const-string v2, "CAHNGE_SCREEN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_67

    const-string v1, "screen"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "FUNCTION"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    const-string v0, "alarm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    const v0, 0x7f070001

    invoke-direct {p0, v0, v4}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(ILjava/lang/Object;)V

    goto :goto_41

    :cond_67
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->b()Ljp/co/evangelion/nervagentapps/a;

    move-result-object v0

    if-eqz v0, :cond_41

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/a;->g()V

    goto :goto_41
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    if-eqz v0, :cond_53

    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mFlipper:\ngetCurrentView:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    invoke-virtual {v2}, Landroid/widget/ViewAnimator;->getCurrentView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\ngetChildCount:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\ngetDisplayedChild:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    invoke-virtual {v2}, Landroid/widget/ViewAnimator;->getDisplayedChild()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\ntoString:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->j:Landroid/widget/ViewFlipper;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_52
    return-object v0

    :cond_53
    const-string v0, "mFlipper not create..."

    goto :goto_52
.end method
