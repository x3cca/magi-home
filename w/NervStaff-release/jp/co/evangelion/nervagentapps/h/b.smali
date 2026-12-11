.class final Ljp/co/evangelion/nervagentapps/h/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervagentapps/c/q;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/h/a;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/h/a;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/h/b;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/b;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/h/a;->a(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/c/m;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervagentapps/c/p;->b:Ljp/co/evangelion/nervagentapps/c/p;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/c/m;->a(Ljp/co/evangelion/nervagentapps/c/p;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/b;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/h/a;->b(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/b;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/h/a;->b(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/x;->b(Ljava/lang/String;)V

    :cond_25
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/b;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/h/a;->a(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/c/m;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervagentapps/c/p;->a:Ljp/co/evangelion/nervagentapps/c/p;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/c/m;->a(Ljp/co/evangelion/nervagentapps/c/p;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/b;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/h/a;->b(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/b;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/h/a;->b(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/x;->a(Ljava/lang/String;)V

    :cond_4a
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/b;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/h/a;->b(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->g()I

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/b;->a:Ljp/co/evangelion/nervagentapps/h/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/h/a;->c(Ljp/co/evangelion/nervagentapps/h/a;)V

    return-void
.end method
