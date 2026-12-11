.class public final Ljp/co/evangelion/nervagentapps/alarm/c;
.super Ljp/co/evangelion/nervagentapps/a;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field b:Ljp/co/evangelion/nervagentapps/f/h;

.field private c:Ljp/co/evangelion/nervagentapps/f/b;

.field private d:Ljp/co/evangelion/nervagentapps/f/a;

.field private e:Ljp/co/evangelion/nervagentapps/f/a/c;

.field private f:Ljp/co/evangelion/nervagentapps/f/a/g;

.field private g:Ljava/lang/Boolean;

.field private h:Ljava/lang/Boolean;

.field private i:Ljp/co/evangelion/nervagentapps/c/a;

.field private j:Ljp/co/evangelion/nervagentapps/c/f;

.field private k:Ljp/co/evangelion/nervagentapps/c/k;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->c:Ljp/co/evangelion/nervagentapps/f/b;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->e:Ljp/co/evangelion/nervagentapps/f/a/c;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->f:Ljp/co/evangelion/nervagentapps/f/a/g;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->g:Ljava/lang/Boolean;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->h:Ljava/lang/Boolean;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->b:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->e()Ljp/co/evangelion/nervagentapps/f/b;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->c:Ljp/co/evangelion/nervagentapps/f/b;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->c:Ljp/co/evangelion/nervagentapps/f/b;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/b;->a()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700c9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700cb

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700d0

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700d3

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700db

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700de

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700e9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700f7

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700fa

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070106

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070108

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070109

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07010a

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static a(Ljp/co/evangelion/nervagentapps/f/a/a;)Ljp/co/evangelion/nervagentapps/f/a/a;
    .registers 2

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    const v0, 0xffff

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    return-object p0
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/f/a;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    return-object v0
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarm/c;Ljava/lang/Boolean;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->h:Ljava/lang/Boolean;

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarm/c;Ljp/co/evangelion/nervagentapps/f/a/g;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->f:Ljp/co/evangelion/nervagentapps/f/a/g;

    return-void
.end method

.method static synthetic b(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/c/a;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    return-object v0
.end method

.method static synthetic c(Ljp/co/evangelion/nervagentapps/alarm/c;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/c;->p()V

    return-void
.end method

.method static synthetic d(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/f/a/c;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->e:Ljp/co/evangelion/nervagentapps/f/a/c;

    return-object v0
.end method

.method static synthetic e(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/c/f;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    return-object v0
.end method

.method static synthetic f(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/b;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    return-object v0
.end method

.method static synthetic g(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->h:Ljava/lang/Boolean;

    return-object v0
.end method

.method static synthetic h(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/f/a/g;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->f:Ljp/co/evangelion/nervagentapps/f/a/g;

    return-object v0
.end method

.method private p()V
    .registers 11

    const v9, 0x7f080044

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700e5

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a;->j()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v2

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->b:Ljp/co/evangelion/nervagentapps/f/h;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/a;->j()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v3

    iget v3, v3, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    invoke-virtual {v1, v3}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v3

    if-nez v3, :cond_62

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-static {v2}, Ljp/co/evangelion/nervagentapps/alarm/c;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/f/a;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->j()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v0

    iget v0, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_61

    const-string v0, "AlarmDitailsScreen"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " sound target apk uninstalled. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/a;->j()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v2

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_61
    :goto_61
    return-void

    :cond_62
    invoke-static {v2}, Ljp/co/evangelion/nervagentapps/f/a/a;->b(Ljp/co/evangelion/nervagentapps/f/a/a;)Z

    move-result v1

    if-eqz v1, :cond_76

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_72
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_61

    :cond_76
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->c:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v3, v1}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/g;)Z

    move-result v1

    if-nez v1, :cond_92

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-static {v2}, Ljp/co/evangelion/nervagentapps/alarm/c;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/f/a;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_72

    :cond_92
    invoke-static {v2}, Ljp/co/evangelion/nervagentapps/f/a/a;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)Z

    move-result v1

    if-eqz v1, :cond_a6

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080046

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_72

    :cond_a6
    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/f;->t()Ljp/co/evangelion/nervagentapps/g/a/b;

    move-result-object v1

    if-nez v1, :cond_107

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljp/co/evangelion/nervagentapps/a;->a(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v4

    if-nez v4, :cond_e6

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-static {v2}, Ljp/co/evangelion/nervagentapps/alarm/c;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/f/a;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "AlarmDitailsScreen"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not Found Context, sound target apk uninstalled. : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_61

    :cond_e6
    new-instance v1, Ljp/co/evangelion/nervagentapps/g/a/b;

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v5

    invoke-direct {v1, v5}, Ljp/co/evangelion/nervagentapps/g/a/b;-><init>(I)V

    const-string v5, "contents.ini"

    const-string v6, "SESSION"

    const-string v7, "ALARM_FILE"

    const-string v8, ""

    invoke-static {v4, v5, v6, v7, v8}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v5}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v1, v5, v4}, Ljp/co/evangelion/nervagentapps/g/a/b;->b(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/g/a/b;)V

    :cond_107
    sget-object v4, Ljp/co/evangelion/nervagentapps/f/g;->c:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v3, v4}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/g;)Z

    move-result v3

    if-nez v3, :cond_124

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-static {v2}, Ljp/co/evangelion/nervagentapps/alarm/c;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/f/a;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_72

    :cond_124
    iget v2, v2, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/g/a/b;->c(I)Ljp/co/evangelion/nervagentapps/g/a/a;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/g/a/a;->e()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_72
.end method

.method private q()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->e:Ljp/co/evangelion/nervagentapps/f/a/c;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->f:Ljp/co/evangelion/nervagentapps/f/a/g;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->g:Ljava/lang/Boolean;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->h:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public final a(I)Z
    .registers 4

    const/4 v0, 0x4

    if-eq p1, v0, :cond_5

    const/4 v0, 0x0

    :goto_4
    return v0

    :cond_5
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/c;->q()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->g:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    const/4 v0, 0x1

    goto :goto_4
.end method

.method public final k()V
    .registers 7

    const v5, 0x7f0700cd

    const/4 v4, 0x0

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->b()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_b

    :goto_a
    return-void

    :cond_b
    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/a;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/a;->a(Ljava/lang/Object;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->h:Ljava/lang/Boolean;

    if-nez v0, :cond_4d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700c9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v2, 0x7f070109

    invoke-interface {v1, v2}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_f4

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->h:Ljava/lang/Boolean;

    :goto_44
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->h:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :cond_4d
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->e:Ljp/co/evangelion/nervagentapps/f/a/c;

    if-nez v0, :cond_7c

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->e()Z

    move-result v0

    if-eqz v0, :cond_105

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0, v5}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v1

    new-instance v2, Ljp/co/evangelion/nervagentapps/f/a/c;

    iget v3, v1, Landroid/text/format/Time;->hour:I

    iget v1, v1, Landroid/text/format/Time;->minute:I

    invoke-direct {v2, v3, v1}, Ljp/co/evangelion/nervagentapps/f/a/c;-><init>(II)V

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->e:Ljp/co/evangelion/nervagentapps/f/a/c;

    :goto_73
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->e:Ljp/co/evangelion/nervagentapps/f/a/c;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a/c;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->f:Ljp/co/evangelion/nervagentapps/f/a/g;

    if-nez v0, :cond_a7

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->e()Z

    move-result v0

    if-eqz v0, :cond_117

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/a/g;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->f:Ljp/co/evangelion/nervagentapps/f/a/g;

    :goto_8f
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700d8

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a;->i()Ljp/co/evangelion/nervagentapps/f/a/g;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a/g;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_a7
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/c;->p()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->g:Ljava/lang/Boolean;

    if-nez v0, :cond_d0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700f7

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a;->e()Z

    move-result v1

    if-eqz v1, :cond_121

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->g:Ljava/lang/Boolean;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->g:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :cond_d0
    :goto_d0
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700a9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700c2

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    new-instance v1, Ljp/co/evangelion/nervagentapps/alarm/d;

    invoke-direct {v1, p0, v0}, Ljp/co/evangelion/nervagentapps/alarm/d;-><init>(Ljp/co/evangelion/nervagentapps/alarm/c;Landroid/widget/ScrollView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_a

    :cond_f4
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a;->g()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->h:Ljava/lang/Boolean;

    goto/16 :goto_44

    :cond_105
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0, v5}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a;->h()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->e:Ljp/co/evangelion/nervagentapps/f/a/c;

    goto/16 :goto_73

    :cond_117
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->i()Ljp/co/evangelion/nervagentapps/f/a/g;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->f:Ljp/co/evangelion/nervagentapps/f/a/g;

    goto/16 :goto_8f

    :cond_121
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a;->k()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->g:Ljava/lang/Boolean;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->g:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_d0
.end method

.method public final l()V
    .registers 3

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/alarm/c;->n()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700a9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public final n()V
    .registers 3

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    if-eqz v0, :cond_14

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_12
    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    :cond_14
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    if-eqz v0, :cond_27

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_25
    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    :cond_27
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_38
    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    :cond_3a
    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .registers 6

    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    if-eqz v2, :cond_d

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->e:Ljp/co/evangelion/nervagentapps/f/a/c;

    if-nez v2, :cond_22

    :cond_d
    const-string v1, "AlarmDitailsScreen"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onClick already finished dialog :"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_21
    return-void

    :cond_22
    sparse-switch v0, :sswitch_data_18a

    goto :goto_21

    :sswitch_26
    check-cast p1, Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->h:Ljava/lang/Boolean;

    goto :goto_21

    :sswitch_33
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    if-eqz v0, :cond_46

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_44
    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    :cond_46
    new-instance v0, Ljp/co/evangelion/nervagentapps/c/f;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/c/f;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    new-instance v1, Ljp/co/evangelion/nervagentapps/alarm/g;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/alarm/g;-><init>(Ljp/co/evangelion/nervagentapps/alarm/c;)V

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/c/f;->a(Ljp/co/evangelion/nervagentapps/c/q;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->j:Ljp/co/evangelion/nervagentapps/c/f;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->e:Ljp/co/evangelion/nervagentapps/f/a/c;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/c/f;->a(Ljp/co/evangelion/nervagentapps/f/a/c;)V

    goto :goto_21

    :sswitch_61
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    if-eqz v0, :cond_74

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_72

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_72
    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    :cond_74
    new-instance v0, Ljp/co/evangelion/nervagentapps/c/k;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/c/k;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    new-instance v1, Ljp/co/evangelion/nervagentapps/alarm/h;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/alarm/h;-><init>(Ljp/co/evangelion/nervagentapps/alarm/c;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->k:Ljp/co/evangelion/nervagentapps/c/k;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->f:Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/c/k;->a(Ljp/co/evangelion/nervagentapps/f/a/g;)V

    goto :goto_21

    :sswitch_8f
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->j()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v0

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    if-eqz v2, :cond_a8

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_a6

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    :cond_a6
    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    :cond_a8
    new-instance v1, Ljp/co/evangelion/nervagentapps/c/a;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-direct {v1, v2}, Ljp/co/evangelion/nervagentapps/c/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    new-instance v2, Ljp/co/evangelion/nervagentapps/alarm/e;

    invoke-direct {v2, p0}, Ljp/co/evangelion/nervagentapps/alarm/e;-><init>(Ljp/co/evangelion/nervagentapps/alarm/c;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    new-instance v2, Ljp/co/evangelion/nervagentapps/alarm/f;

    invoke-direct {v2, p0}, Ljp/co/evangelion/nervagentapps/alarm/f;-><init>(Ljp/co/evangelion/nervagentapps/alarm/c;)V

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/c/a;->a(Ljp/co/evangelion/nervagentapps/c/q;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->i:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/c/a;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)V

    goto/16 :goto_21

    :sswitch_cc
    check-cast p1, Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->g:Ljava/lang/Boolean;

    goto/16 :goto_21

    :sswitch_da
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->i:Ljp/co/evangelion/nervagentapps/c;

    new-instance v2, Ljp/co/evangelion/nervagentapps/h/g;

    sget-object v3, Ljp/co/evangelion/nervagentapps/h/h;->a:Ljp/co/evangelion/nervagentapps/h/h;

    invoke-direct {v2, v3}, Ljp/co/evangelion/nervagentapps/h/g;-><init>(Ljp/co/evangelion/nervagentapps/h/h;)V

    invoke-interface {v0, v1, v2}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;Ljava/lang/Object;)V

    goto/16 :goto_21

    :sswitch_ea
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->h:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/a;->a(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->g:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/a;->b(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->f:Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/a;->a(Ljp/co/evangelion/nervagentapps/f/a/g;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->e:Ljp/co/evangelion/nervagentapps/f/a/c;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/a;->a(Ljp/co/evangelion/nervagentapps/f/a/c;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v0

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_154

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->c:Ljp/co/evangelion/nervagentapps/f/b;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/b;->a(Ljp/co/evangelion/nervagentapps/f/a;)I

    move-result v0

    :goto_125
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->b:Ljp/co/evangelion/nervagentapps/f/h;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/a;->j()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v3

    iget v3, v3, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v2

    if-eqz v2, :cond_139

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v1

    :cond_139
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v2}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->c:Ljp/co/evangelion/nervagentapps/f/b;

    invoke-virtual {v3, v0}, Ljp/co/evangelion/nervagentapps/f/b;->a(I)Ljp/co/evangelion/nervagentapps/f/a;

    move-result-object v0

    invoke-static {v2, v0, v1}, Ljp/co/evangelion/nervagentapps/alarmservice/a;->a(Landroid/content/Context;Ljp/co/evangelion/nervagentapps/f/a;Ljava/lang/String;)Z

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/c;->q()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->g:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    goto/16 :goto_21

    :cond_154
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->c:Ljp/co/evangelion/nervagentapps/f/b;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/b;->b(Ljp/co/evangelion/nervagentapps/f/a;)Z

    goto :goto_125

    :sswitch_15c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->c:Ljp/co/evangelion/nervagentapps/f/b;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/b;->b(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/c;->d:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/alarmservice/a;->a(Landroid/content/Context;Ljp/co/evangelion/nervagentapps/f/a;)Z

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/c;->q()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->g:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    goto/16 :goto_21

    :sswitch_17e
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/c;->q()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->g:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    goto/16 :goto_21

    :sswitch_data_18a
    .sparse-switch
        0x7f0700c9 -> :sswitch_26
        0x7f0700cb -> :sswitch_33
        0x7f0700d0 -> :sswitch_33
        0x7f0700d3 -> :sswitch_61
        0x7f0700db -> :sswitch_61
        0x7f0700de -> :sswitch_8f
        0x7f0700e9 -> :sswitch_8f
        0x7f0700f7 -> :sswitch_cc
        0x7f0700fa -> :sswitch_da
        0x7f070106 -> :sswitch_da
        0x7f070108 -> :sswitch_ea
        0x7f070109 -> :sswitch_15c
        0x7f07010a -> :sswitch_17e
    .end sparse-switch
.end method
