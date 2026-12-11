.class public final Ljp/co/evangelion/nervagentapps/f/m;
.super Ljava/lang/Object;


# static fields
.field private static a:Landroid/content/Context;

.field private static b:Ljp/co/evangelion/nervagentapps/f/m;


# instance fields
.field private c:Ljp/co/evangelion/nervagentapps/f/h;

.field private d:Ljp/co/evangelion/nervagentapps/f/x;

.field private e:Ljp/co/evangelion/nervagentapps/f/e;

.field private f:Ljp/co/evangelion/nervagentapps/f/b;

.field private g:Ljp/co/evangelion/nervagentapps/f/r;

.field private h:Ljp/co/evangelion/nervagentapps/f/r;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/m;->a:Landroid/content/Context;

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/m;->b:Ljp/co/evangelion/nervagentapps/f/m;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/h;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/h;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/m;->c:Ljp/co/evangelion/nervagentapps/f/h;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/x;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/x;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/m;->d:Ljp/co/evangelion/nervagentapps/f/x;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/e;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/e;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/m;->e:Ljp/co/evangelion/nervagentapps/f/e;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/b;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/b;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/m;->f:Ljp/co/evangelion/nervagentapps/f/b;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/r;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/u;->a:Ljp/co/evangelion/nervagentapps/f/u;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/f/r;-><init>(Ljp/co/evangelion/nervagentapps/f/u;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/m;->g:Ljp/co/evangelion/nervagentapps/f/r;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/r;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/u;->b:Ljp/co/evangelion/nervagentapps/f/u;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/f/r;-><init>(Ljp/co/evangelion/nervagentapps/f/u;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/m;->h:Ljp/co/evangelion/nervagentapps/f/r;

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 3

    const-string v1, "DataAdministrator"

    monitor-enter v1

    :try_start_3
    sput-object p0, Ljp/co/evangelion/nervagentapps/f/m;->a:Landroid/content/Context;

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/m;->b:Ljp/co/evangelion/nervagentapps/f/m;

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    return-void

    :catchall_a
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static a()Z
    .registers 1

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/m;->a:Landroid/content/Context;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method public static b()Ljp/co/evangelion/nervagentapps/f/h;
    .registers 1

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->h()Ljp/co/evangelion/nervagentapps/f/m;

    move-result-object v0

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/m;->c:Ljp/co/evangelion/nervagentapps/f/h;

    return-object v0
.end method

.method public static c()Ljp/co/evangelion/nervagentapps/f/x;
    .registers 1

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->h()Ljp/co/evangelion/nervagentapps/f/m;

    move-result-object v0

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/m;->d:Ljp/co/evangelion/nervagentapps/f/x;

    return-object v0
.end method

.method public static d()Ljp/co/evangelion/nervagentapps/f/e;
    .registers 1

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->h()Ljp/co/evangelion/nervagentapps/f/m;

    move-result-object v0

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/m;->e:Ljp/co/evangelion/nervagentapps/f/e;

    return-object v0
.end method

.method public static e()Ljp/co/evangelion/nervagentapps/f/b;
    .registers 1

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->h()Ljp/co/evangelion/nervagentapps/f/m;

    move-result-object v0

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/m;->f:Ljp/co/evangelion/nervagentapps/f/b;

    return-object v0
.end method

.method public static f()Ljp/co/evangelion/nervagentapps/f/r;
    .registers 1

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->h()Ljp/co/evangelion/nervagentapps/f/m;

    move-result-object v0

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/m;->g:Ljp/co/evangelion/nervagentapps/f/r;

    return-object v0
.end method

.method public static g()Ljp/co/evangelion/nervagentapps/f/r;
    .registers 1

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->h()Ljp/co/evangelion/nervagentapps/f/m;

    move-result-object v0

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/m;->h:Ljp/co/evangelion/nervagentapps/f/r;

    return-object v0
.end method

.method private static h()Ljp/co/evangelion/nervagentapps/f/m;
    .registers 3

    const-string v1, "DataAdministrator"

    monitor-enter v1

    :try_start_3
    sget-object v0, Ljp/co/evangelion/nervagentapps/f/m;->b:Ljp/co/evangelion/nervagentapps/f/m;

    if-eqz v0, :cond_b

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/m;->b:Ljp/co/evangelion/nervagentapps/f/m;

    monitor-exit v1

    :goto_a
    return-object v0

    :cond_b
    sget-object v0, Ljp/co/evangelion/nervagentapps/f/m;->b:Ljp/co/evangelion/nervagentapps/f/m;

    if-nez v0, :cond_26

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/m;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/m;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/m;->b:Ljp/co/evangelion/nervagentapps/f/m;

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/m;->d:Ljp/co/evangelion/nervagentapps/f/x;

    sget-object v2, Ljp/co/evangelion/nervagentapps/f/m;->a:Landroid/content/Context;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/x;->a(Landroid/content/Context;)V

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/m;->b:Ljp/co/evangelion/nervagentapps/f/m;

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/m;->f:Ljp/co/evangelion/nervagentapps/f/b;

    sget-object v2, Ljp/co/evangelion/nervagentapps/f/m;->a:Landroid/content/Context;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/b;->a(Landroid/content/Context;)V

    :cond_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_2a

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/m;->b:Ljp/co/evangelion/nervagentapps/f/m;

    goto :goto_a

    :catchall_2a
    move-exception v0

    monitor-exit v1

    throw v0
.end method
