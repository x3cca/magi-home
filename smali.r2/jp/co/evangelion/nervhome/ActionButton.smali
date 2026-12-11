.class public Ljp/co/evangelion/nervhome/ActionButton;
.super Ljp/co/evangelion/nervhome/CounterImageView;

# interfaces
.implements Landroid/view/View$OnLongClickListener;
.implements Ljp/co/evangelion/nervhome/s;
.implements Ljp/co/evangelion/nervhome/v;
.implements Ljp/co/evangelion/nervhome/x;


# instance fields
.field public a:Z

.field private b:Ljp/co/evangelion/nervhome/Launcher;

.field private c:I

.field private d:Ljp/co/evangelion/nervhome/ad;

.field private e:Landroid/graphics/drawable/Drawable;

.field private f:Landroid/graphics/drawable/Drawable;

.field private g:Landroid/graphics/drawable/Drawable;

.field private h:I

.field private i:Landroid/graphics/drawable/Drawable;

.field private j:Z

.field private k:Z

.field private l:I

.field private m:Landroid/view/GestureDetector;

.field private n:Ljp/co/evangelion/nervhome/a;

.field private o:I

.field private p:Ljp/co/evangelion/nervhome/b;

.field private q:Ljp/co/evangelion/nervhome/r;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const/4 v1, 0x0

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/CounterImageView;-><init>(Landroid/content/Context;)V

    const/16 v0, -0x12c

    iput v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->c:I

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->j:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->k:Z

    iput v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->l:I

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->a:Z

    const/4 v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->o:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Ljp/co/evangelion/nervhome/ActionButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 8

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {p0, p1, p2, p3}, Ljp/co/evangelion/nervhome/CounterImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v0, -0x12c

    iput v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->c:I

    iput-boolean v3, p0, Ljp/co/evangelion/nervhome/ActionButton;->j:Z

    iput-boolean v3, p0, Ljp/co/evangelion/nervhome/ActionButton;->k:Z

    iput v3, p0, Ljp/co/evangelion/nervhome/ActionButton;->l:I

    iput-boolean v3, p0, Ljp/co/evangelion/nervhome/ActionButton;->a:Z

    iput v2, p0, Ljp/co/evangelion/nervhome/ActionButton;->o:I

    invoke-virtual {p0, v2}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V

    sget-object v0, Ljp/co/evangelion/nervhome/by;->a:[I

    invoke-virtual {p1, p2, v0, p3, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->c:I

    invoke-virtual {v0, v2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->c:I

    invoke-virtual {v0, v3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->o:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020063

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    new-instance v0, Ljp/co/evangelion/nervhome/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/a;-><init>(Ljp/co/evangelion/nervhome/ActionButton;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->n:Ljp/co/evangelion/nervhome/a;

    new-instance v0, Landroid/view/GestureDetector;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->n:Ljp/co/evangelion/nervhome/a;

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->m:Landroid/view/GestureDetector;

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const/4 v0, -0x5

    invoke-virtual {p0, v3, v0, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/ActionButton;)I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->o:I

    return v0
.end method

.method private a(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->g:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_c

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->g:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->g:Landroid/graphics/drawable/Drawable;

    :cond_c
    iput-object p1, p0, Ljp/co/evangelion/nervhome/ActionButton;->g:Landroid/graphics/drawable/Drawable;

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->j:Z

    if-nez v0, :cond_17

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->g:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_17
    return-void
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/ActionButton;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->p:Ljp/co/evangelion/nervhome/b;

    if-eqz v0, :cond_b

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->performHapticFeedback(II)Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->p:Ljp/co/evangelion/nervhome/b;

    :cond_b
    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 5

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->i:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_15

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->i:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    const/4 v1, 0x0

    iput-object v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->i:Landroid/graphics/drawable/Drawable;

    :cond_15
    iput p1, p0, Ljp/co/evangelion/nervhome/ActionButton;->h:I

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->i:Landroid/graphics/drawable/Drawable;

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->j:Z

    if-eqz v0, :cond_28

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->i:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_28} :catch_29

    :cond_28
    :goto_28
    return-void

    :catch_29
    move-exception v0

    goto :goto_28
.end method

.method public final a(Landroid/view/View;Z)V
    .registers 3

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .registers 7

    const/4 v4, 0x1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    if-nez v0, :cond_6

    :cond_5
    :goto_5
    return-void

    :cond_6
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    instance-of v0, v0, Ljp/co/evangelion/nervhome/e;

    if-eqz v0, :cond_5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    iget v3, v0, Ljp/co/evangelion/nervhome/ad;->m:I

    if-eqz v3, :cond_1e

    iget v3, v0, Ljp/co/evangelion/nervhome/ad;->m:I

    if-ne v3, v4, :cond_5

    :cond_1e
    const-string v3, "android.intent.action.MAIN"

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->d()Ljp/co/evangelion/nervhome/be;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1, v2, v0, v3}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Ljp/co/evangelion/nervhome/e;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v2, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    iget-object v2, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v1, v2}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    iput-boolean v4, v0, Ljp/co/evangelion/nervhome/e;->g:Z

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/ad;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_5
.end method

.method final a(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    return-void
.end method

.method protected final a(Ljp/co/evangelion/nervhome/ad;)V
    .registers 8

    const-wide/16 v4, -0x1

    const/4 v2, 0x0

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    if-eqz p1, :cond_80

    iget v0, p1, Ljp/co/evangelion/nervhome/ad;->m:I

    packed-switch v0, :pswitch_data_82

    :goto_c
    :pswitch_c
    return-void

    :pswitch_d
    iget-wide v0, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    cmp-long v0, v0, v4

    if-nez v0, :cond_7e

    new-instance v1, Ljp/co/evangelion/nervhome/e;

    check-cast p1, Ljp/co/evangelion/nervhome/e;

    invoke-direct {v1, p1}, Ljp/co/evangelion/nervhome/e;-><init>(Ljp/co/evangelion/nervhome/e;)V

    :goto_1a
    move-object v0, v1

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget v3, v0, Ljp/co/evangelion/nervhome/e;->b:I

    move-object v0, v1

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget v0, v0, Ljp/co/evangelion/nervhome/e;->c:I

    invoke-virtual {p0, v3, v0}, Ljp/co/evangelion/nervhome/CounterImageView;->a(II)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/ad;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :goto_2d
    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    if-eqz v0, :cond_71

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    iget v1, v0, Ljp/co/evangelion/nervhome/ad;->m:I

    packed-switch v1, :pswitch_data_90

    :cond_3b
    :goto_3b
    :pswitch_3b
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_c

    :pswitch_3f
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/ad;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_2d

    :pswitch_46
    iget-wide v1, v0, Ljp/co/evangelion/nervhome/ad;->n:J

    cmp-long v1, v1, v4

    if-nez v1, :cond_54

    new-instance v1, Ljp/co/evangelion/nervhome/e;

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    invoke-direct {v1, v0}, Ljp/co/evangelion/nervhome/e;-><init>(Ljp/co/evangelion/nervhome/e;)V

    move-object v0, v1

    :cond_54
    iget-object v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/ad;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :goto_5a
    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_60
    iget v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->h:I

    if-eqz v0, :cond_3b

    iget v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->h:I

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/ActionButton;->a(I)V

    goto :goto_3b

    :pswitch_6a
    iget-object v1, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/ad;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_5a

    :cond_71
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/ad;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_60

    :cond_7e
    move-object v1, p1

    goto :goto_1a

    :cond_80
    move-object v0, v2

    goto :goto_2d

    :pswitch_data_82
    .packed-switch 0x0
        :pswitch_d
        :pswitch_d
        :pswitch_3f
        :pswitch_3f
        :pswitch_c
    .end packed-switch

    :pswitch_data_90
    .packed-switch 0x0
        :pswitch_46
        :pswitch_46
        :pswitch_6a
        :pswitch_6a
        :pswitch_3b
    .end packed-switch
.end method

.method public final a(Ljp/co/evangelion/nervhome/b;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ActionButton;->p:Ljp/co/evangelion/nervhome/b;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/r;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ActionButton;->q:Ljp/co/evangelion/nervhome/r;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/v;IIIILjava/lang/Object;)V
    .registers 14

    const/4 v2, 0x0

    const/4 v4, -0x1

    const/4 v0, 0x1

    move-object v1, p6

    check-cast v1, Ljp/co/evangelion/nervhome/ad;

    iget v3, v1, Ljp/co/evangelion/nervhome/ad;->m:I

    packed-switch v3, :pswitch_data_4c

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f080087

    invoke-static {v0, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    move v0, v2

    :pswitch_1a
    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->d()Ljp/co/evangelion/nervhome/be;

    move-result-object v2

    if-eqz v0, :cond_46

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    if-eqz v0, :cond_30

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/ad;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    invoke-static {v0, v3}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;)V

    :cond_30
    invoke-virtual {v2, v1}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/ad;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    iget v2, p0, Ljp/co/evangelion/nervhome/ActionButton;->c:I

    int-to-long v2, v2

    move v5, v4

    move v6, v4

    invoke-static/range {v0 .. v6}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIII)V

    invoke-virtual {p0, v1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    :goto_40
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->q()V

    return-void

    :cond_46
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_40

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
    .end packed-switch
.end method

.method public final a()Z
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method public final a(Ljava/lang/Object;)Z
    .registers 3

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->j:Z

    if-nez v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setPressed(Z)V

    return-void
.end method

.method public final b(I)V
    .registers 2

    iput p1, p0, Ljp/co/evangelion/nervhome/ActionButton;->l:I

    return-void
.end method

.method public final b(Ljava/lang/Object;)V
    .registers 2

    return-void
.end method

.method public final c()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setPressed(Z)V

    return-void
.end method

.method public final d()V
    .registers 1

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 2

    invoke-super {p0, p1}, Ljp/co/evangelion/nervhome/CounterImageView;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public final e()V
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->k:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->k:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->e:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/ActionButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_c
    return-void
.end method

.method public final f()V
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->j:Z

    if-eqz v0, :cond_10

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->j:Z

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->j:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->i:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_10
    :goto_10
    return-void

    :cond_11
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->g:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_10
.end method

.method public getTag()Ljava/lang/Object;
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->j:Z

    if-nez v0, :cond_7

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    :goto_6
    return-object v0

    :cond_7
    iget v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->l:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_6
.end method

.method public onLongClick(Landroid/view/View;)Z
    .registers 8

    const/4 v1, 0x1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->q:Ljp/co/evangelion/nervhome/r;

    if-eqz v0, :cond_13

    invoke-virtual {p1}, Landroid/view/View;->isInTouchMode()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    if-eqz v0, :cond_13

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->j:Z

    if-eqz v0, :cond_15

    :cond_13
    const/4 v0, 0x0

    :goto_14
    return v0

    :cond_15
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->e()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->b:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    invoke-virtual {v0, v2, p1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/ad;Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ad;

    iget-wide v2, v0, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v4, -0x2bc

    cmp-long v0, v2, v4

    if-nez v0, :cond_31

    move v0, v1

    goto :goto_14

    :cond_31
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->q:Ljp/co/evangelion/nervhome/r;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/ActionButton;->d:Ljp/co/evangelion/nervhome/ad;

    invoke-interface {v0, p1, p0, v2, v1}, Ljp/co/evangelion/nervhome/r;->a(Landroid/view/View;Ljp/co/evangelion/nervhome/v;Ljava/lang/Object;I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    move v0, v1

    goto :goto_14
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->m:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->a:Z

    if-nez v0, :cond_13

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_9

    :cond_13
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->f:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_13

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->e:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ActionButton;->e:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    :cond_11
    iput-object p1, p0, Ljp/co/evangelion/nervhome/ActionButton;->e:Landroid/graphics/drawable/Drawable;

    :cond_13
    return-void
.end method
