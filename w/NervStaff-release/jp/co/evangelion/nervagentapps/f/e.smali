.class public final Ljp/co/evangelion/nervagentapps/f/e;
.super Ljava/lang/Object;


# instance fields
.field private a:I

.field private b:J

.field private c:I

.field private d:J


# direct methods
.method public constructor <init>()V
    .registers 4

    const-wide/16 v1, 0x0

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/e;->a:I

    iput-wide v1, p0, Ljp/co/evangelion/nervagentapps/f/e;->b:J

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/e;->c:I

    iput-wide v1, p0, Ljp/co/evangelion/nervagentapps/f/e;->d:J

    return-void
.end method


# virtual methods
.method public final a()Ljp/co/evangelion/nervagentapps/f/f;
    .registers 3

    monitor-enter p0

    :try_start_1
    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/e;->a:I

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    monitor-exit p0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_d

    return-object v0

    :catchall_d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/f;)V
    .registers 4

    monitor-enter p0

    :try_start_1
    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/e;->a:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljp/co/evangelion/nervagentapps/f/e;->b:J

    monitor-exit p0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_f

    return-void

    :catchall_f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final b()Ljp/co/evangelion/nervagentapps/f/f;
    .registers 3

    monitor-enter p0

    :try_start_1
    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/e;->c:I

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    monitor-exit p0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_d

    return-object v0

    :catchall_d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final b(Ljp/co/evangelion/nervagentapps/f/f;)V
    .registers 4

    monitor-enter p0

    :try_start_1
    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/e;->c:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljp/co/evangelion/nervagentapps/f/e;->d:J

    monitor-exit p0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_f

    return-void

    :catchall_f
    move-exception v0

    monitor-exit p0

    throw v0
.end method
