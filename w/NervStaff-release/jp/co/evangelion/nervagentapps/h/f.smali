.class final Ljp/co/evangelion/nervagentapps/h/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervagentapps/c/q;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/h/a;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/h/a;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/h/f;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/f;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/h/a;->b(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/f;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/h/a;->e(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/c/r;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/c/r;->a()Ljp/co/evangelion/nervagentapps/f/a/b;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/x;->a(Ljp/co/evangelion/nervagentapps/f/a/b;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/f;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/h/a;->b(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->g()I

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/f;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/h/a;->c(Ljp/co/evangelion/nervagentapps/h/a;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/f;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/h/a;->f(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/b;

    move-result-object v0

    const v1, 0x7f070160

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/f;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/h/a;->b(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->f()Ljp/co/evangelion/nervagentapps/f/a/b;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a/b;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
