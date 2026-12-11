.class final Ljp/co/evangelion/nervagentapps/h/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervagentapps/c/q;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/h/a;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/h/a;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/h/d;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/d;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/h/a;->b(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/d;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/h/a;->d(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/c/w;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/c/w;->a()Ljp/co/evangelion/nervagentapps/f/a/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/x;->a(Ljp/co/evangelion/nervagentapps/f/a/d;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/d;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/h/a;->b(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->g()I

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/d;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/h/a;->c(Ljp/co/evangelion/nervagentapps/h/a;)V

    return-void
.end method
