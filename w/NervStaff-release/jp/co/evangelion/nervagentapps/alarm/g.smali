.class final Ljp/co/evangelion/nervagentapps/alarm/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervagentapps/c/q;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarm/c;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarm/c;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/g;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/g;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/c;->d(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/g;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/c;->e(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/c/f;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/c/f;->a()S

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/a/c;->a(S)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/g;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/c;->d(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/g;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/c;->e(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/c/f;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/c/f;->b()S

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/a/c;->b(S)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/g;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/c;->f(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/b;

    move-result-object v0

    const v1, 0x7f0700cd

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/g;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/c;->d(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a/c;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/g;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/alarm/c;->a(Ljp/co/evangelion/nervagentapps/alarm/c;Ljava/lang/Boolean;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/g;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/c;->f(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/b;

    move-result-object v0

    const v1, 0x7f0700c9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/g;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/c;->g(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void
.end method
