.class public abstract Ljp/co/evangelion/nervagentapps/a;
.super Ljava/lang/Object;


# instance fields
.field protected a:Ljp/co/evangelion/nervagentapps/b;

.field private b:Ljava/lang/Object;

.field private c:Z


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/a;->c:Z

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Ljp/co/evangelion/nervagentapps/a/f;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public final a(Ljava/lang/String;)Landroid/content/Context;
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ljp/co/evangelion/nervagentapps/a/f;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public final a(Ljava/lang/Object;)V
    .registers 2

    if-eqz p1, :cond_4

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/a;->b:Ljava/lang/Object;

    :cond_4
    return-void
.end method

.method protected a(SILandroid/content/Intent;)V
    .registers 4

    return-void
.end method

.method protected final a()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/a;->c:Z

    return v0
.end method

.method public a(I)Z
    .registers 3

    const/4 v0, 0x0

    return v0
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Ljp/co/evangelion/nervagentapps/a/f;->c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public final b()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final c(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Ljp/co/evangelion/nervagentapps/a/f;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public final c()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->b:Ljava/lang/Object;

    return-void
.end method

.method public final d(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Ljp/co/evangelion/nervagentapps/a/f;->e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public final d()V
    .registers 1

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->j()V

    return-void
.end method

.method public final e()V
    .registers 1

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->k()V

    return-void
.end method

.method public final f()V
    .registers 1

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->l()V

    return-void
.end method

.method public final g()V
    .registers 1

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->m()V

    return-void
.end method

.method public final h()V
    .registers 1

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->n()V

    return-void
.end method

.method public final i()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/a;->c:Z

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->o()V

    return-void
.end method

.method protected j()V
    .registers 1

    return-void
.end method

.method protected k()V
    .registers 1

    return-void
.end method

.method protected l()V
    .registers 1

    return-void
.end method

.method protected m()V
    .registers 1

    return-void
.end method

.method protected n()V
    .registers 1

    return-void
.end method

.method protected o()V
    .registers 1

    return-void
.end method
