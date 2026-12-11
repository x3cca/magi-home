.class public final Ljp/co/evangelion/nervagentapps/f/q;
.super Ljava/util/ArrayList;


# instance fields
.field private final a:I

.field private b:Ljp/co/evangelion/nervagentapps/f/r;


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/q;->b:Ljp/co/evangelion/nervagentapps/f/r;

    iput p1, p0, Ljp/co/evangelion/nervagentapps/f/q;->a:I

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/q;->a:I

    return v0
.end method

.method public final a(I)Ljp/co/evangelion/nervagentapps/f/o;
    .registers 5

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_e

    monitor-exit p0

    const/4 v0, 0x0

    :goto_d
    return-object v0

    :cond_e
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v2

    if-ne v2, p1, :cond_5

    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1c

    goto :goto_d

    :catchall_1c
    move-exception v0

    monitor-exit p0

    throw v0
.end method
