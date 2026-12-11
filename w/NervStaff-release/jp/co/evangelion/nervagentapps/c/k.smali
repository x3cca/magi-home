.class public final Ljp/co/evangelion/nervagentapps/c/k;
.super Landroid/app/Dialog;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private a:Ljp/co/evangelion/nervagentapps/f/a/g;

.field private b:[I


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 6

    const/4 v3, 0x1

    invoke-interface {p1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x7f090000

    invoke-direct {p0, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/e;->h:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/e;->a()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    invoke-virtual {p0, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v0, 0x7f030004

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    const/4 v1, 0x0

    const v2, 0x7f070044

    aput v2, v0, v1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    const v1, 0x7f07004c

    aput v1, v0, v3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    const/4 v1, 0x2

    const v2, 0x7f070054

    aput v2, v0, v1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    const/4 v1, 0x3

    const v2, 0x7f07005c

    aput v2, v0, v1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    const/4 v1, 0x4

    const v2, 0x7f070064

    aput v2, v0, v1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    const/4 v1, 0x5

    const v2, 0x7f07006b

    aput v2, v0, v1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    const/4 v1, 0x6

    const v2, 0x7f070071

    aput v2, v0, v1

    return-void
.end method


# virtual methods
.method public final a()Ljp/co/evangelion/nervagentapps/f/a/g;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->a:Ljp/co/evangelion/nervagentapps/f/a/g;

    return-object v0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/a/g;)V
    .registers 6

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a/g;->c()Ljp/co/evangelion/nervagentapps/f/a/g;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->a:Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    :cond_f
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->a:Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/g;->a()[Ljp/co/evangelion/nervagentapps/f/a/f;

    move-result-object v2

    const/4 v0, 0x0

    move v1, v0

    :goto_17
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    array-length v0, v0

    if-lt v1, v0, :cond_40

    const v0, 0x7f070073

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f070074

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Ljp/co/evangelion/nervagentapps/c/l;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/c/l;-><init>(Ljp/co/evangelion/nervagentapps/c/k;)V

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void

    :cond_40
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    aget-object v3, v2, v1

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/a/f;->a()Z

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_17
.end method

.method public final onClick(Landroid/view/View;)V
    .registers 6

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f070073

    if-ne v0, v1, :cond_31

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->a:Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/g;->a()[Ljp/co/evangelion/nervagentapps/f/a/f;

    move-result-object v2

    const/4 v0, 0x0

    move v1, v0

    :goto_11
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    array-length v0, v0

    if-lt v1, v0, :cond_1a

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    :cond_19
    :goto_19
    return-void

    :cond_1a
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/k;->b:[I

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    aget-object v3, v2, v1

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    invoke-virtual {v3, v0}, Ljp/co/evangelion/nervagentapps/f/a/f;->a(Z)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_11

    :cond_31
    const v1, 0x7f070074

    if-ne v0, v1, :cond_19

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    goto :goto_19
.end method
