.class public final Ljp/co/evangelion/nervagentapps/c/m;
.super Landroid/app/Dialog;


# instance fields
.field private a:Ljp/co/evangelion/nervagentapps/b;

.field private b:Ljp/co/evangelion/nervagentapps/f/x;

.field private c:Ljp/co/evangelion/nervagentapps/c/q;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 4

    invoke-interface {p1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x7f090000

    invoke-direct {p0, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/c/m;->c:Ljp/co/evangelion/nervagentapps/c/q;

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/m;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->c()Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/c/m;->b:Ljp/co/evangelion/nervagentapps/f/x;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v0, 0x7f03000a

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/c/m;)Ljp/co/evangelion/nervagentapps/b;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/m;->a:Ljp/co/evangelion/nervagentapps/b;

    return-object v0
.end method

.method static synthetic b(Ljp/co/evangelion/nervagentapps/c/m;)Ljp/co/evangelion/nervagentapps/c/q;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/m;->c:Ljp/co/evangelion/nervagentapps/c/q;

    return-object v0
.end method


# virtual methods
.method public final a(Ljp/co/evangelion/nervagentapps/c/p;)Ljava/lang/String;
    .registers 3

    sget-object v0, Ljp/co/evangelion/nervagentapps/c/p;->a:Ljp/co/evangelion/nervagentapps/c/p;

    if-ne p1, v0, :cond_16

    const v0, 0x7f0700a2

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    :goto_d
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_16
    const v0, 0x7f0700a0

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_d
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/c/q;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/m;->c:Ljp/co/evangelion/nervagentapps/c/q;

    return-void
.end method

.method public final b(Ljp/co/evangelion/nervagentapps/c/p;)V
    .registers 5

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    :cond_9
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/m;->b:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->c()Ljava/lang/String;

    move-result-object v1

    const v0, 0x7f0700a0

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    sget-object v2, Ljp/co/evangelion/nervagentapps/c/p;->b:Ljp/co/evangelion/nervagentapps/c/p;

    if-ne p1, v2, :cond_1f

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_1f
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_2f
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/m;->b:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->b()Ljava/lang/String;

    move-result-object v1

    const v0, 0x7f0700a2

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    sget-object v2, Ljp/co/evangelion/nervagentapps/c/p;->a:Ljp/co/evangelion/nervagentapps/c/p;

    if-ne p1, v2, :cond_45

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_45
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_55

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_55
    const v0, 0x7f0700a3

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervagentapps/c/n;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/c/n;-><init>(Ljp/co/evangelion/nervagentapps/c/m;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Ljp/co/evangelion/nervagentapps/c/o;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/c/o;-><init>(Ljp/co/evangelion/nervagentapps/c/m;)V

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method
