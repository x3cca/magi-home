.class final Ljp/co/evangelion/nervagentapps/c/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/c/a;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/c/a;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/b;->a:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/b;->a:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/a;->a(Ljp/co/evangelion/nervagentapps/c/a;)Ljp/co/evangelion/nervagentapps/c/q;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/b;->a:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/a;->a(Ljp/co/evangelion/nervagentapps/c/a;)Ljp/co/evangelion/nervagentapps/c/q;

    move-result-object v0

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/c/q;->a()V

    :cond_11
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/b;->a:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
