.class final Ljp/co/evangelion/nervagentapps/alarm/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervagentapps/c/q;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarm/c;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarm/c;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/f;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/f;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/c;->a(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/f/a;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->j()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/f;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/c;->b(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/c/a;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/c/a;->a()I

    move-result v1

    iput v1, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/f;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/c;->b(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/c/a;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/c/a;->b()I

    move-result v1

    iput v1, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/f;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/c;->a(Ljp/co/evangelion/nervagentapps/alarm/c;)Ljp/co/evangelion/nervagentapps/f/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/a;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/f;->a:Ljp/co/evangelion/nervagentapps/alarm/c;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/c;->c(Ljp/co/evangelion/nervagentapps/alarm/c;)V

    return-void
.end method
