.class public final Ljp/co/evangelion/nervagentapps/c/f;
.super Landroid/app/Dialog;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private a:Ljp/co/evangelion/nervagentapps/c/q;

.field private b:Z

.field private c:Z

.field private d:S

.field private e:S

.field private f:I

.field private final g:Ljp/co/evangelion/nervagentapps/c/v;

.field private final h:I

.field private i:Z

.field private j:Landroid/os/Handler;

.field private k:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 5

    const/4 v2, 0x0

    invoke-interface {p1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x7f090000

    invoke-direct {p0, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->a:Ljp/co/evangelion/nervagentapps/c/q;

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->b:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->c:Z

    iput-short v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    iput-short v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    iput v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->f:I

    const/16 v0, 0x32

    iput v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->h:I

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->i:Z

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->j:Landroid/os/Handler;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v0, 0x7f030007

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    invoke-interface {p1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervagentapps/c/v;

    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v0

    invoke-direct {v1, v0}, Ljp/co/evangelion/nervagentapps/c/v;-><init>(I)V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->g:Ljp/co/evangelion/nervagentapps/c/v;

    new-instance v0, Ljp/co/evangelion/nervagentapps/c/g;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/c/g;-><init>(Ljp/co/evangelion/nervagentapps/c/f;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->k:Ljava/lang/Runnable;

    const v0, 0x7f070087

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v0, 0x7f070081

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v0, 0x7f070091

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v0, 0x7f070089

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v0, 0x7f070086

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f070090

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private a(I)V
    .registers 8

    const/16 v0, 0x17

    const/16 v5, 0x9

    if-gez p1, :cond_83

    add-int/lit8 p1, p1, 0x18

    :cond_8
    :goto_8
    add-int/lit8 v1, p1, -0x1

    if-gez v1, :cond_88

    move v3, v0

    :goto_d
    add-int/lit8 v1, p1, 0x1

    if-le v1, v0, :cond_8c

    const/4 v0, 0x0

    move v1, v0

    :goto_13
    const v0, 0x7f070082

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    if-le v3, v5, :cond_90

    const-string v2, ""

    :goto_22
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f070083

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    if-le p1, v5, :cond_93

    const-string v2, ""

    :goto_47
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f070085

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    if-le v1, v5, :cond_96

    const-string v2, ""

    :goto_6c
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_83
    if-le p1, v0, :cond_8

    add-int/lit8 p1, p1, -0x18

    goto :goto_8

    :cond_88
    add-int/lit8 v1, p1, -0x1

    move v3, v1

    goto :goto_d

    :cond_8c
    add-int/lit8 v0, p1, 0x1

    move v1, v0

    goto :goto_13

    :cond_90
    const-string v2, "0"

    goto :goto_22

    :cond_93
    const-string v2, "0"

    goto :goto_47

    :cond_96
    const-string v2, "0"

    goto :goto_6c
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/c/f;I)V
    .registers 2

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/c/f;->a(I)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/c/f;)Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->i:Z

    return v0
.end method

.method private b(I)V
    .registers 8

    const/16 v0, 0x3b

    const/16 v5, 0x9

    if-gez p1, :cond_83

    add-int/lit8 p1, p1, 0x3c

    :cond_8
    :goto_8
    add-int/lit8 v1, p1, -0x1

    if-gez v1, :cond_88

    move v3, v0

    :goto_d
    add-int/lit8 v1, p1, 0x1

    if-le v1, v0, :cond_8c

    const/4 v0, 0x0

    move v1, v0

    :goto_13
    const v0, 0x7f07008c

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    if-le v3, v5, :cond_90

    const-string v2, ""

    :goto_22
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f07008e

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    if-le p1, v5, :cond_93

    const-string v2, ""

    :goto_47
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f07008f

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    if-le v1, v5, :cond_96

    const-string v2, ""

    :goto_6c
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_83
    if-le p1, v0, :cond_8

    add-int/lit8 p1, p1, -0x3c

    goto :goto_8

    :cond_88
    add-int/lit8 v1, p1, -0x1

    move v3, v1

    goto :goto_d

    :cond_8c
    add-int/lit8 v0, p1, 0x1

    move v1, v0

    goto :goto_13

    :cond_90
    const-string v2, "0"

    goto :goto_22

    :cond_93
    const-string v2, "0"

    goto :goto_47

    :cond_96
    const-string v2, "0"

    goto :goto_6c
.end method

.method static synthetic b(Ljp/co/evangelion/nervagentapps/c/f;I)V
    .registers 2

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/c/f;->b(I)V

    return-void
.end method

.method static synthetic b(Ljp/co/evangelion/nervagentapps/c/f;)Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->c:Z

    return v0
.end method

.method private c()V
    .registers 3

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    const/16 v1, 0x17

    if-le v0, v1, :cond_10

    const/4 v0, 0x0

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    :cond_10
    return-void
.end method

.method static synthetic c(Ljp/co/evangelion/nervagentapps/c/f;)Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->b:Z

    return v0
.end method

.method private d()V
    .registers 2

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    add-int/lit8 v0, v0, -0x1

    int-to-short v0, v0

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    if-gez v0, :cond_f

    const/16 v0, 0x17

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    :cond_f
    return-void
.end method

.method static synthetic d(Ljp/co/evangelion/nervagentapps/c/f;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->c()V

    return-void
.end method

.method private e()V
    .registers 3

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    const/16 v1, 0x3b

    if-le v0, v1, :cond_10

    const/4 v0, 0x0

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    :cond_10
    return-void
.end method

.method static synthetic e(Ljp/co/evangelion/nervagentapps/c/f;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->d()V

    return-void
.end method

.method static synthetic f(Ljp/co/evangelion/nervagentapps/c/f;)S
    .registers 2

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    return v0
.end method

.method private f()V
    .registers 2

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    add-int/lit8 v0, v0, -0x1

    int-to-short v0, v0

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    if-gez v0, :cond_f

    const/16 v0, 0x3b

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    :cond_f
    return-void
.end method

.method static synthetic g(Ljp/co/evangelion/nervagentapps/c/f;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->e()V

    return-void
.end method

.method static synthetic h(Ljp/co/evangelion/nervagentapps/c/f;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->f()V

    return-void
.end method

.method static synthetic i(Ljp/co/evangelion/nervagentapps/c/f;)S
    .registers 2

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    return v0
.end method

.method static synthetic j(Ljp/co/evangelion/nervagentapps/c/f;)Landroid/os/Handler;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->j:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic k(Ljp/co/evangelion/nervagentapps/c/f;)Ljp/co/evangelion/nervagentapps/c/q;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->a:Ljp/co/evangelion/nervagentapps/c/q;

    return-object v0
.end method


# virtual methods
.method public final a()S
    .registers 2

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    return v0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/c/q;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/f;->a:Ljp/co/evangelion/nervagentapps/c/q;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/a/c;)V
    .registers 4

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    :cond_9
    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a/c;->a()S

    move-result v0

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a/c;->b()S

    move-result v0

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/c/f;->a(I)V

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/c/f;->b(I)V

    const v0, 0x7f07007c

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervagentapps/c/h;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/c/h;-><init>(Ljp/co/evangelion/nervagentapps/c/f;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f07007d

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervagentapps/c/i;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/c/i;-><init>(Ljp/co/evangelion/nervagentapps/c/f;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Ljp/co/evangelion/nervagentapps/c/j;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/c/j;-><init>(Ljp/co/evangelion/nervagentapps/c/f;)V

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public final b()S
    .registers 2

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    return v0
.end method

.method public final onClick(Landroid/view/View;)V
    .registers 3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_2c

    :goto_7
    return-void

    :sswitch_8
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->d()V

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/c/f;->a(I)V

    goto :goto_7

    :sswitch_11
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->c()V

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/c/f;->a(I)V

    goto :goto_7

    :sswitch_1a
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->f()V

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/c/f;->b(I)V

    goto :goto_7

    :sswitch_23
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->e()V

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/c/f;->b(I)V

    goto :goto_7

    :sswitch_data_2c
    .sparse-switch
        0x7f070081 -> :sswitch_11
        0x7f070087 -> :sswitch_8
        0x7f070089 -> :sswitch_23
        0x7f070091 -> :sswitch_1a
    .end sparse-switch
.end method

.method public final onLongClick(Landroid/view/View;)Z
    .registers 7

    const-wide/16 v3, 0x32

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->i:Z

    sparse-switch v0, :sswitch_data_5a

    :goto_d
    return v2

    :sswitch_e
    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->b:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->c:Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->j:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->k:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->j:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->k:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_d

    :sswitch_21
    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->b:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->c:Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->j:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->k:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->j:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->k:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_d

    :sswitch_34
    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->b:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->c:Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->j:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->k:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->j:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->k:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_d

    :sswitch_47
    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->b:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->c:Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->j:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->k:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->j:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->k:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_d

    :sswitch_data_5a
    .sparse-switch
        0x7f070081 -> :sswitch_21
        0x7f070087 -> :sswitch_e
        0x7f070089 -> :sswitch_47
        0x7f070091 -> :sswitch_34
    .end sparse-switch
.end method

.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 10

    const/4 v6, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-ne v3, v0, :cond_10

    sparse-switch v2, :sswitch_data_b8

    :cond_10
    :goto_10
    const v4, 0x7f070086

    if-ne v2, v4, :cond_69

    if-nez v3, :cond_1e

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    iput v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->f:I

    :cond_1e
    if-ne v3, v6, :cond_33

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->g:Ljp/co/evangelion/nervagentapps/c/v;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    iget v5, p0, Ljp/co/evangelion/nervagentapps/c/f;->f:I

    invoke-virtual {v2, v4, v5}, Ljp/co/evangelion/nervagentapps/c/v;->a(II)I

    move-result v2

    iget-short v4, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    add-int/2addr v2, v4

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervagentapps/c/f;->a(I)V

    :cond_33
    if-ne v3, v0, :cond_50

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->g:Ljp/co/evangelion/nervagentapps/c/v;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    iget v4, p0, Ljp/co/evangelion/nervagentapps/c/f;->f:I

    invoke-virtual {v2, v3, v4}, Ljp/co/evangelion/nervagentapps/c/v;->a(II)I

    move-result v2

    if-ltz v2, :cond_5b

    :goto_44
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    move v2, v1

    :goto_49
    if-lt v2, v3, :cond_5d

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->d:S

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/c/f;->a(I)V

    :cond_50
    :goto_50
    return v1

    :sswitch_51
    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/c/f;->i:Z

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/c/f;->j:Landroid/os/Handler;

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/c/f;->k:Ljava/lang/Runnable;

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_10

    :cond_5b
    move v0, v1

    goto :goto_44

    :cond_5d
    if-eqz v0, :cond_65

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->c()V

    :goto_62
    add-int/lit8 v2, v2, 0x1

    goto :goto_49

    :cond_65
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->d()V

    goto :goto_62

    :cond_69
    const v4, 0x7f070090

    if-ne v2, v4, :cond_50

    if-nez v3, :cond_77

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    iput v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->f:I

    :cond_77
    if-ne v3, v6, :cond_8c

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->g:Ljp/co/evangelion/nervagentapps/c/v;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    iget v5, p0, Ljp/co/evangelion/nervagentapps/c/f;->f:I

    invoke-virtual {v2, v4, v5}, Ljp/co/evangelion/nervagentapps/c/v;->a(II)I

    move-result v2

    iget-short v4, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    add-int/2addr v2, v4

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervagentapps/c/f;->b(I)V

    :cond_8c
    if-ne v3, v0, :cond_50

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/c/f;->g:Ljp/co/evangelion/nervagentapps/c/v;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    iget v4, p0, Ljp/co/evangelion/nervagentapps/c/f;->f:I

    invoke-virtual {v2, v3, v4}, Ljp/co/evangelion/nervagentapps/c/v;->a(II)I

    move-result v2

    if-ltz v2, :cond_aa

    :goto_9d
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    move v2, v1

    :goto_a2
    if-lt v2, v3, :cond_ac

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/c/f;->e:S

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/c/f;->b(I)V

    goto :goto_50

    :cond_aa
    move v0, v1

    goto :goto_9d

    :cond_ac
    if-eqz v0, :cond_b4

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->e()V

    :goto_b1
    add-int/lit8 v2, v2, 0x1

    goto :goto_a2

    :cond_b4
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/c/f;->f()V

    goto :goto_b1

    :sswitch_data_b8
    .sparse-switch
        0x7f070081 -> :sswitch_51
        0x7f070087 -> :sswitch_51
        0x7f070089 -> :sswitch_51
        0x7f070091 -> :sswitch_51
    .end sparse-switch
.end method
