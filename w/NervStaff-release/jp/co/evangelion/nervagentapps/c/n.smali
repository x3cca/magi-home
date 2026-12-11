.class final Ljp/co/evangelion/nervagentapps/c/n;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/c/m;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/c/m;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/n;->a:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/n;->a:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/m;->a(Ljp/co/evangelion/nervagentapps/c/m;)Ljp/co/evangelion/nervagentapps/b;

    move-result-object v0

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/n;->a:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/m;->b(Ljp/co/evangelion/nervagentapps/c/m;)Ljp/co/evangelion/nervagentapps/c/q;

    move-result-object v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/n;->a:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/m;->b(Ljp/co/evangelion/nervagentapps/c/m;)Ljp/co/evangelion/nervagentapps/c/q;

    move-result-object v0

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/c/q;->a()V

    :cond_2b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/n;->a:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
