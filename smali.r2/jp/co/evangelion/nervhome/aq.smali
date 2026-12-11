.class final Ljp/co/evangelion/nervhome/aq;
.super Ljava/lang/Object;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/Launcher;

.field private b:Landroid/widget/EditText;


# direct methods
.method private constructor <init>(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljp/co/evangelion/nervhome/Launcher;B)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/aq;-><init>(Ljp/co/evangelion/nervhome/Launcher;)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/aq;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/aq;->b()V

    return-void
.end method

.method private b()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->n()V

    :try_start_9
    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/app/Activity;->dismissDialog(I)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_f} :catch_1c

    :goto_f
    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;Z)Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/ac;)Ljp/co/evangelion/nervhome/ac;

    return-void

    :catch_1c
    move-exception v0

    goto :goto_f
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/aq;)V
    .registers 7

    const/4 v5, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->b:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4a

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->s()Ljp/co/evangelion/nervhome/be;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v3}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/ac;

    move-result-object v3

    iget-wide v3, v3, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-virtual {v2, v3, v4}, Ljp/co/evangelion/nervhome/be;->a(J)Ljp/co/evangelion/nervhome/ac;

    move-result-object v2

    invoke-static {v0, v2}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/ac;)Ljp/co/evangelion/nervhome/ac;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/ac;

    move-result-object v0

    iput-object v1, v0, Ljp/co/evangelion/nervhome/ac;->b:Ljava/lang/CharSequence;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v2}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/ac;

    move-result-object v2

    invoke-static {v0, v2}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->c(Ljp/co/evangelion/nervhome/Launcher;)Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->s()Ljp/co/evangelion/nervhome/be;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, v5, v1, v5, v5}, Ljp/co/evangelion/nervhome/be;->a(ZLjp/co/evangelion/nervhome/Launcher;ZZ)V

    :cond_4a
    :goto_4a
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/aq;->b()V

    return-void

    :cond_4e
    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    iget-object v2, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v2}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/ac;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/Workspace;->c(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/FolderIcon;

    if-eqz v0, :cond_72

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->g()Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    goto :goto_4a

    :cond_72
    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->d(Ljp/co/evangelion/nervhome/Launcher;)Z

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->s()Ljp/co/evangelion/nervhome/be;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, v5, v1, v5, v5}, Ljp/co/evangelion/nervhome/be;->a(ZLjp/co/evangelion/nervhome/Launcher;ZZ)V

    goto :goto_4a
.end method


# virtual methods
.method final a()Landroid/app/Dialog;
    .registers 6

    const/4 v4, 0x1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0, v4}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;Z)Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    const v1, 0x7f030016

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v0, 0x7f09002d

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/aq;->b:Landroid/widget/EditText;

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    const v3, 0x7f080014

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    new-instance v2, Ljp/co/evangelion/nervhome/ar;

    invoke-direct {v2, p0}, Ljp/co/evangelion/nervhome/ar;-><init>(Ljp/co/evangelion/nervhome/aq;)V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    const v3, 0x7f080016

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljp/co/evangelion/nervhome/as;

    invoke-direct {v3, p0}, Ljp/co/evangelion/nervhome/as;-><init>(Ljp/co/evangelion/nervhome/aq;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    const v3, 0x7f080015

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljp/co/evangelion/nervhome/at;

    invoke-direct {v3, p0}, Ljp/co/evangelion/nervhome/at;-><init>(Ljp/co/evangelion/nervhome/aq;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervhome/au;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervhome/au;-><init>(Ljp/co/evangelion/nervhome/aq;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object v0
.end method
