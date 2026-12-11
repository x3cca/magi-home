.class final Ljp/co/evangelion/nervagentapps/alarm/h;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarm/c;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarm/c;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/h;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/h;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    check-cast p1, Ljp/co/evangelion/nervagentapps/c/k;

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/c/k;->a()Ljp/co/evangelion/nervagentapps/f/a/g;

    move-result-object v1

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/alarm/c;->a(Ljp/co/evangelion/nervagentapps/alarm/c;Ljp/co/evangelion/nervagentapps/f/a/g;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/h;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/c;->f(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/b;

    move-result-object v0

    const v1, 0x7f0700d8

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/h;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/c;->h(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/f/a/g;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a/g;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
