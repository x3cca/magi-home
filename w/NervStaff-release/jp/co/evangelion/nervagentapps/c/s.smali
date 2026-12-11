.class final Ljp/co/evangelion/nervagentapps/c/s;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/c/r;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/c/r;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/s;->a:Ljp/co/evangelion/nervagentapps/c/r;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/s;->a:Ljp/co/evangelion/nervagentapps/c/r;

    const v1, 0x7f070075

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v0

    packed-switch v0, :pswitch_data_50

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/s;->a:Ljp/co/evangelion/nervagentapps/c/r;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->e:Ljp/co/evangelion/nervagentapps/f/a/b;

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/c/r;->a(Ljp/co/evangelion/nervagentapps/c/r;Ljp/co/evangelion/nervagentapps/f/a/b;)V

    :goto_19
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/s;->a:Ljp/co/evangelion/nervagentapps/c/r;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/r;->a(Ljp/co/evangelion/nervagentapps/c/r;)Ljp/co/evangelion/nervagentapps/c/q;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/s;->a:Ljp/co/evangelion/nervagentapps/c/r;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/r;->a(Ljp/co/evangelion/nervagentapps/c/r;)Ljp/co/evangelion/nervagentapps/c/q;

    move-result-object v0

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/c/q;->a()V

    :cond_2a
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/s;->a:Ljp/co/evangelion/nervagentapps/c/r;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void

    :pswitch_30
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/s;->a:Ljp/co/evangelion/nervagentapps/c/r;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->a:Ljp/co/evangelion/nervagentapps/f/a/b;

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/c/r;->a(Ljp/co/evangelion/nervagentapps/c/r;Ljp/co/evangelion/nervagentapps/f/a/b;)V

    goto :goto_19

    :pswitch_38
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/s;->a:Ljp/co/evangelion/nervagentapps/c/r;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->b:Ljp/co/evangelion/nervagentapps/f/a/b;

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/c/r;->a(Ljp/co/evangelion/nervagentapps/c/r;Ljp/co/evangelion/nervagentapps/f/a/b;)V

    goto :goto_19

    :pswitch_40
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/s;->a:Ljp/co/evangelion/nervagentapps/c/r;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->c:Ljp/co/evangelion/nervagentapps/f/a/b;

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/c/r;->a(Ljp/co/evangelion/nervagentapps/c/r;Ljp/co/evangelion/nervagentapps/f/a/b;)V

    goto :goto_19

    :pswitch_48
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/s;->a:Ljp/co/evangelion/nervagentapps/c/r;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->d:Ljp/co/evangelion/nervagentapps/f/a/b;

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/c/r;->a(Ljp/co/evangelion/nervagentapps/c/r;Ljp/co/evangelion/nervagentapps/f/a/b;)V

    goto :goto_19

    :pswitch_data_50
    .packed-switch 0x7f070076
        :pswitch_30
        :pswitch_38
        :pswitch_40
        :pswitch_48
    .end packed-switch
.end method
