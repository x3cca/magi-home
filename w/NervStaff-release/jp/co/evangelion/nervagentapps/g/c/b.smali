.class public final Ljp/co/evangelion/nervagentapps/g/c/b;
.super Ljp/co/evangelion/nervagentapps/g/e;


# instance fields
.field private c:Ljp/co/evangelion/nervagentapps/f/r;

.field private d:Ljp/co/evangelion/nervagentapps/f/r;

.field private e:Ljp/co/evangelion/nervagentapps/a/e;

.field private f:Ljp/co/evangelion/nervagentapps/g/c/d;


# direct methods
.method public constructor <init>(I)V
    .registers 4

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/g/e;-><init>(I)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->g()Ljp/co/evangelion/nervagentapps/f/r;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->c:Ljp/co/evangelion/nervagentapps/f/r;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->f()Ljp/co/evangelion/nervagentapps/f/r;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->d:Ljp/co/evangelion/nervagentapps/f/r;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->e:Ljp/co/evangelion/nervagentapps/a/e;

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/c/d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljp/co/evangelion/nervagentapps/g/c/d;-><init>(Ljp/co/evangelion/nervagentapps/g/c/b;B)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->f:Ljp/co/evangelion/nervagentapps/g/c/d;

    return-void
.end method

.method private a(Ljp/co/evangelion/nervagentapps/g/c/a;Ljp/co/evangelion/nervagentapps/f/o;I)Z
    .registers 11

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/g/c/a;->d:Ljava/util/ArrayList;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_e

    :cond_c
    move v0, v2

    :goto_d
    return v0

    :cond_e
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_12
    :goto_12
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1a

    move v0, v2

    goto :goto_d

    :cond_1a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    if-eqz v0, :cond_12

    aget-object v4, v0, v1

    const-string v5, "[[ONESHOT]]"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_55

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->e:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v4

    invoke-direct {v0, v4}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->c:Ljp/co/evangelion/nervagentapps/f/r;

    iget v5, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Ljp/co/evangelion/nervagentapps/f/r;->a(II)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v4

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v5

    if-eqz v5, :cond_12

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v0

    if-eqz v0, :cond_12

    move v0, v1

    goto :goto_d

    :cond_55
    const-string v5, "[[MESSAGE_DENY]]"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_88

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/g/c/a;->e()I

    move-result v4

    if-eq p3, v4, :cond_12

    new-instance v4, Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->e:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v5

    invoke-direct {v4, v5}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    if-nez p2, :cond_72

    move v0, v1

    goto :goto_d

    :cond_72
    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v5

    invoke-static {v5, v4}, Ljp/co/evangelion/nervagentapps/f/w;->b(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v4

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge v4, v0, :cond_12

    move v0, v1

    goto :goto_d

    :cond_88
    const-string v5, "[[MESSAGING]]"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_cf

    if-eqz p2, :cond_cd

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/o;->d()Ljp/co/evangelion/nervagentapps/f/p;

    move-result-object v0

    sget-object v4, Ljp/co/evangelion/nervagentapps/f/p;->b:Ljp/co/evangelion/nervagentapps/f/p;

    if-ne v0, v4, :cond_a0

    move v0, v2

    :goto_9b
    if-nez v0, :cond_12

    move v0, v1

    goto/16 :goto_d

    :cond_a0
    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/o;->a()I

    move-result v4

    invoke-virtual {v0, v4}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    if-eqz v0, :cond_cb

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->u()Ljp/co/evangelion/nervagentapps/g/b/f;

    move-result-object v0

    if-eqz v0, :cond_cb

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v4

    invoke-virtual {v0, v4}, Ljp/co/evangelion/nervagentapps/g/e;->a(I)Ljp/co/evangelion/nervagentapps/g/a;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/b/e;

    if-eqz v0, :cond_cb

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/b/e;->f()Z

    move-result v0

    if-eqz v0, :cond_cb

    move v0, v2

    :goto_c7
    if-eqz v0, :cond_cd

    move v0, v2

    goto :goto_9b

    :cond_cb
    move v0, v1

    goto :goto_c7

    :cond_cd
    move v0, v1

    goto :goto_9b

    :cond_cf
    const-string v5, "[[CONTINUE]]"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    const-string v5, "[[VIDEO_COMP]]"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10c

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->c:Ljp/co/evangelion/nervagentapps/f/r;

    iget v4, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-virtual {v0, v4}, Ljp/co/evangelion/nervagentapps/f/r;->a(I)Ljp/co/evangelion/nervagentapps/f/q;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_eb
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v5

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v6

    if-eq v5, v6, :cond_eb

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->d()Ljp/co/evangelion/nervagentapps/f/p;

    move-result-object v0

    sget-object v5, Ljp/co/evangelion/nervagentapps/f/p;->a:Ljp/co/evangelion/nervagentapps/f/p;

    if-ne v0, v5, :cond_eb

    move v0, v1

    goto/16 :goto_d

    :cond_10c
    const-string v5, "[[MESSAGE_COMP]]"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12f

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->d:Ljp/co/evangelion/nervagentapps/f/r;

    iget v5, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v4, v5, v0}, Ljp/co/evangelion/nervagentapps/f/r;->a(II)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->c()Z

    move-result v0

    if-nez v0, :cond_12

    move v0, v1

    goto/16 :goto_d

    :cond_12f
    const-string v0, "[[UNREAD]]"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14e

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->c:Ljp/co/evangelion/nervagentapps/f/r;

    iget v4, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v5

    invoke-virtual {v0, v4, v5}, Ljp/co/evangelion/nervagentapps/f/r;->a(II)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->d()Ljp/co/evangelion/nervagentapps/f/p;

    move-result-object v0

    sget-object v4, Ljp/co/evangelion/nervagentapps/f/p;->a:Ljp/co/evangelion/nervagentapps/f/p;

    if-eq v0, v4, :cond_12

    move v0, v1

    goto/16 :goto_d

    :cond_14e
    const-string v0, "VideoSessionManager"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Unknown beginterm:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_12
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Ljp/co/evangelion/nervagentapps/g/c/c;
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->f:Ljp/co/evangelion/nervagentapps/g/c/d;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "VideoSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not found Combi name : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_21
    return-object v0

    :cond_22
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/c/c;

    iget-object v2, v0, Ljp/co/evangelion/nervagentapps/g/c/c;->a:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_21
.end method

.method public final b()Ljp/co/evangelion/nervagentapps/g/c/a;
    .registers 12

    const/4 v1, 0x0

    const/4 v5, 0x0

    const/4 v3, -0x1

    new-instance v4, Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->e:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v0

    invoke-direct {v4, v0}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->c:Ljp/co/evangelion/nervagentapps/f/r;

    iget v2, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-virtual {v0, v2, v5}, Ljp/co/evangelion/nervagentapps/f/r;->a(IZ)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v2

    if-eqz v2, :cond_b8

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/g/e;->a(I)Ljp/co/evangelion/nervagentapps/g/a;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/c/a;

    :goto_22
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iget-object v6, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    monitor-enter v6

    if-eqz v0, :cond_b6

    :try_start_2c
    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v2

    if-eqz v2, :cond_b6

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/c/a;->e()I

    move-result v0

    move v2, v0

    :goto_3b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->d:Ljp/co/evangelion/nervagentapps/f/r;

    iget v7, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    const/4 v8, 0x0

    invoke-virtual {v0, v7, v8}, Ljp/co/evangelion/nervagentapps/f/r;->a(IZ)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v7

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_4a
    :goto_4a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_78

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_b4

    new-instance v1, Ljava/util/Random;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->e:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Random;-><init>(J)V

    invoke-virtual {v1}, Ljava/util/Random;->nextInt()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ge v1, v0, :cond_ab

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/c/a;

    :goto_76
    monitor-exit v6

    :goto_77
    return-object v0

    :cond_78
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/c/a;

    if-eq v2, v3, :cond_8c

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/c/a;->e()I

    move-result v9

    if-eq v9, v3, :cond_8c

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/c/a;->e()I

    move-result v9

    if-ne v9, v2, :cond_4a

    :cond_8c
    iget-object v9, v0, Ljp/co/evangelion/nervagentapps/g/c/a;->c:Ljp/co/evangelion/nervagentapps/g/d;

    iget v10, v4, Ljp/co/evangelion/nervagentapps/f/w;->d:I

    invoke-static {v9, v10}, Ljp/co/evangelion/nervagentapps/g/c/b;->a(Ljp/co/evangelion/nervagentapps/g/d;I)Z

    move-result v9

    if-eqz v9, :cond_4a

    invoke-direct {p0, v0, v7, v2}, Ljp/co/evangelion/nervagentapps/g/c/b;->a(Ljp/co/evangelion/nervagentapps/g/c/a;Ljp/co/evangelion/nervagentapps/f/o;I)Z

    move-result v9

    if-eqz v9, :cond_4a

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/c/a;->c()Z

    move-result v9

    if-nez v9, :cond_a7

    monitor-exit v6
    :try_end_a3
    .catchall {:try_start_2c .. :try_end_a3} :catchall_a4

    goto :goto_77

    :catchall_a4
    move-exception v0

    monitor-exit v6

    throw v0

    :cond_a7
    :try_start_a7
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    :cond_ab
    rem-int v0, v1, v0

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/c/a;
    :try_end_b3
    .catchall {:try_start_a7 .. :try_end_b3} :catchall_a4

    goto :goto_76

    :cond_b4
    move-object v0, v1

    goto :goto_76

    :cond_b6
    move v2, v3

    goto :goto_3b

    :cond_b8
    move-object v0, v1

    goto/16 :goto_22
.end method

.method public final b(Landroid/content/Context;Ljava/lang/String;)V
    .registers 16

    const/4 v4, 0x0

    const/4 v6, -0x1

    const/4 v12, 0x1

    const/4 v7, 0x0

    invoke-static {p1, p2}, Ljp/co/evangelion/nervagentapps/a/b;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v8

    move v2, v7

    move v1, v7

    move-object v3, v4

    move v5, v6

    :goto_c
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_1c

    :cond_12
    :goto_12
    if-eqz v3, :cond_1b

    const-string v0, "VideoSessionManager"

    const-string v1, "Combination Tag is not closed."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    return-void

    :cond_1c
    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    array-length v9, v0

    if-eqz v9, :cond_ea

    const-string v9, "[[#S]]"

    aget-object v10, v0, v7

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3f

    new-instance v3, Ljp/co/evangelion/nervagentapps/g/c/c;

    aget-object v0, v0, v12

    invoke-direct {v3, p0, v0}, Ljp/co/evangelion/nervagentapps/g/c/c;-><init>(Ljp/co/evangelion/nervagentapps/g/c/b;Ljava/lang/String;)V

    move v0, v1

    move-object v1, v3

    move v3, v5

    :goto_39
    add-int/lit8 v2, v2, 0x1

    move v5, v3

    move-object v3, v1

    move v1, v0

    goto :goto_c

    :cond_3f
    const-string v9, "[[#E]]"

    aget-object v10, v0, v7

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_52

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/b;->f:Ljp/co/evangelion/nervagentapps/g/c/d;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v0, v1

    move v3, v5

    move-object v1, v4

    goto :goto_39

    :cond_52
    if-eqz v3, :cond_5b

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v0, v1

    move-object v1, v3

    move v3, v5

    goto :goto_39

    :cond_5b
    const-string v9, "[[*S]]"

    aget-object v10, v0, v7

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_73

    aget-object v0, v0, v12

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move-object v1, v3

    move v3, v0

    move v0, v2

    goto :goto_39

    :cond_73
    const-string v9, "[[*E]]"

    aget-object v10, v0, v7

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c8

    aget-object v9, v0, v12

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-eq v5, v9, :cond_ad

    const-string v9, "VideoSessionManager"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Difference between session:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " / "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    aget-object v0, v0, v12

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v1

    move-object v1, v3

    move v3, v5

    goto :goto_39

    :cond_ad
    new-instance v0, Ljp/co/evangelion/nervagentapps/g/c/a;

    iget v9, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-direct {v0, v9, v5}, Ljp/co/evangelion/nervagentapps/g/c/a;-><init>(II)V

    invoke-virtual {v0, v8, v1, v2}, Ljp/co/evangelion/nervagentapps/g/c/a;->a(Ljava/util/ArrayList;II)V

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    monitor-enter v5

    :try_start_ba
    iget-object v9, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v5
    :try_end_c0
    .catchall {:try_start_ba .. :try_end_c0} :catchall_c5

    move v0, v1

    move-object v1, v3

    move v3, v6

    goto/16 :goto_39

    :catchall_c5
    move-exception v0

    monitor-exit v5

    throw v0

    :cond_c8
    const-string v9, "[[EOF]]"

    aget-object v0, v0, v7

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ea

    if-eq v5, v6, :cond_12

    const-string v0, "VideoSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Session is not closed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_12

    :cond_ea
    move v0, v1

    move-object v1, v3

    move v3, v5

    goto/16 :goto_39
.end method
