.class public final Ljp/co/evangelion/nervagentapps/f/a/f;
.super Ljava/lang/Object;


# instance fields
.field private a:Z

.field private b:Ljp/co/evangelion/nervagentapps/f/a/e;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/f/a/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a/f;->a:Z

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a/f;->b:Ljp/co/evangelion/nervagentapps/f/a/e;

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/a/f;->b:Ljp/co/evangelion/nervagentapps/f/a/e;

    return-void
.end method

.method public constructor <init>(Ljp/co/evangelion/nervagentapps/f/a/e;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a/f;->a:Z

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a/f;->b:Ljp/co/evangelion/nervagentapps/f/a/e;

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/a/f;->b:Ljp/co/evangelion/nervagentapps/f/a/e;

    iput-boolean p2, p0, Ljp/co/evangelion/nervagentapps/f/a/f;->a:Z

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 2

    iput-boolean p1, p0, Ljp/co/evangelion/nervagentapps/f/a/f;->a:Z

    return-void
.end method

.method public final a()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a/f;->a:Z

    return v0
.end method

.method public final b()Ljp/co/evangelion/nervagentapps/f/a/e;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a/f;->b:Ljp/co/evangelion/nervagentapps/f/a/e;

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a/f;->b:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/e;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
