.class public final Ljp/co/evangelion/nervagentapps/g/b/f;
.super Ljp/co/evangelion/nervagentapps/g/e;


# instance fields
.field c:Ljp/co/evangelion/nervagentapps/a/e;

.field private d:Ljp/co/evangelion/nervagentapps/f/r;

.field private e:Ljp/co/evangelion/nervagentapps/f/x;

.field private f:Ljp/co/evangelion/nervagentapps/f/h;


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/g/e;-><init>(I)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->f()Ljp/co/evangelion/nervagentapps/f/r;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->d:Ljp/co/evangelion/nervagentapps/f/r;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->c()Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->f:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->c:Ljp/co/evangelion/nervagentapps/a/e;

    return-void
.end method

.method private a(Ljp/co/evangelion/nervagentapps/g/b/e;)Z
    .registers 9

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/g/b/e;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_c

    move v0, v1

    :goto_b
    return v0

    :cond_c
    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/g/b/e;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_12
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1a

    move v0, v1

    goto :goto_b

    :cond_1a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v4, "[[ICON_NO_CHANGE]]"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_46

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->a()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_32

    move v0, v2

    goto :goto_b

    :cond_32
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->f:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/g/a;->a()I

    move-result v4

    invoke-virtual {v0, v4}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    sget-object v4, Ljp/co/evangelion/nervagentapps/f/g;->a:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v0, v4}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/g;)Z

    move-result v0

    if-eqz v0, :cond_12

    move v0, v2

    goto :goto_b

    :cond_46
    const-string v4, "[[ICON_CHANGE]]"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_58

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->a()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_12

    move v0, v2

    goto :goto_b

    :cond_58
    const-string v4, "[[ONESHOT]]"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->c:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v4

    invoke-direct {v0, v4}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->d:Ljp/co/evangelion/nervagentapps/f/r;

    iget v5, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Ljp/co/evangelion/nervagentapps/f/r;->a(II)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v4

    if-nez v4, :cond_94

    const-string v0, "MsgSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "no DB session table. outside session candidate: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v2

    goto/16 :goto_b

    :cond_94
    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v5

    if-eqz v5, :cond_12

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v0

    if-eqz v0, :cond_12

    move v0, v2

    goto/16 :goto_b
.end method

.method private a(Ljp/co/evangelion/nervagentapps/g/d;Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/o;)Z
    .registers 12

    const/4 v2, 0x1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_9

    move v0, v2

    :goto_8
    return v0

    :cond_9
    invoke-virtual {p3}, Ljp/co/evangelion/nervagentapps/f/o;->f()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v3

    monitor-enter p1

    :try_start_e
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_12
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1b

    monitor-exit p1

    const/4 v0, 0x0

    goto :goto_8

    :cond_1b
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/b;

    iget v1, v0, Ljp/co/evangelion/nervagentapps/g/b;->a:I

    const/4 v5, -0x2

    if-ne v1, v5, :cond_31

    invoke-static {v3, p2}, Ljp/co/evangelion/nervagentapps/f/w;->b(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v1

    iget v0, v0, Ljp/co/evangelion/nervagentapps/g/b;->b:I

    if-lt v1, v0, :cond_12

    monitor-exit p1

    move v0, v2

    goto :goto_8

    :cond_31
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->d:Ljp/co/evangelion/nervagentapps/f/r;

    iget v5, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-virtual {v1, v5}, Ljp/co/evangelion/nervagentapps/f/r;->a(I)Ljp/co/evangelion/nervagentapps/f/q;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervagentapps/f/o;

    iget v6, v0, Ljp/co/evangelion/nervagentapps/g/b;->a:I

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v7

    if-ne v6, v7, :cond_3d

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/o;->c()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-static {v3, p2}, Ljp/co/evangelion/nervagentapps/f/w;->b(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v1

    iget v6, v0, Ljp/co/evangelion/nervagentapps/g/b;->b:I

    if-le v1, v6, :cond_3d

    monitor-exit p1
    :try_end_60
    .catchall {:try_start_e .. :try_end_60} :catchall_62

    move v0, v2

    goto :goto_8

    :catchall_62
    move-exception v0

    monitor-exit p1

    throw v0
.end method

.method private b(Ljp/co/evangelion/nervagentapps/g/d;Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/o;)Z
    .registers 12

    const/4 v2, 0x1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_9

    move v0, v2

    :goto_8
    return v0

    :cond_9
    invoke-virtual {p3}, Ljp/co/evangelion/nervagentapps/f/o;->f()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v3

    monitor-enter p1

    :try_start_e
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_12
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1b

    monitor-exit p1

    const/4 v0, 0x0

    goto :goto_8

    :cond_1b
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/b;

    iget v1, v0, Ljp/co/evangelion/nervagentapps/g/b;->a:I

    const/4 v5, -0x2

    if-ne v1, v5, :cond_31

    invoke-static {v3, p2}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v1

    iget v0, v0, Ljp/co/evangelion/nervagentapps/g/b;->b:I

    if-lt v1, v0, :cond_12

    monitor-exit p1

    move v0, v2

    goto :goto_8

    :cond_31
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->d:Ljp/co/evangelion/nervagentapps/f/r;

    iget v5, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-virtual {v1, v5}, Ljp/co/evangelion/nervagentapps/f/r;->a(I)Ljp/co/evangelion/nervagentapps/f/q;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervagentapps/f/o;

    iget v6, v0, Ljp/co/evangelion/nervagentapps/g/b;->a:I

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v7

    if-ne v6, v7, :cond_3d

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/o;->c()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-static {v3, p2}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v1

    iget v6, v0, Ljp/co/evangelion/nervagentapps/g/b;->b:I

    if-le v1, v6, :cond_3d

    monitor-exit p1
    :try_end_60
    .catchall {:try_start_e .. :try_end_60} :catchall_62

    move v0, v2

    goto :goto_8

    :catchall_62
    move-exception v0

    monitor-exit p1

    throw v0
.end method


# virtual methods
.method public final b()Ljp/co/evangelion/nervagentapps/g/b/e;
    .registers 15

    const/4 v2, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->d:Ljp/co/evangelion/nervagentapps/f/r;

    iget v1, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/r;->a(I)Ljp/co/evangelion/nervagentapps/f/q;

    move-result-object v0

    if-nez v0, :cond_23

    const-string v0, "MsgSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No Target SessProgressList :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_22
    return-object v0

    :cond_23
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_27
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_55

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->d:Ljp/co/evangelion/nervagentapps/f/r;

    iget v1, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/r;->b(I)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v6

    new-instance v7, Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/f;->c:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v0

    invoke-direct {v7, v0}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iget-object v8, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    monitor-enter v8

    :try_start_43
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_49
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_6e

    move-object v0, v2

    :goto_50
    monitor-exit v8
    :try_end_51
    .catchall {:try_start_43 .. :try_end_51} :catchall_52

    goto :goto_22

    :catchall_52
    move-exception v0

    monitor-exit v8

    throw v0

    :cond_55
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->d()Ljp/co/evangelion/nervagentapps/f/p;

    move-result-object v3

    sget-object v4, Ljp/co/evangelion/nervagentapps/f/p;->b:Ljp/co/evangelion/nervagentapps/f/p;

    if-ne v3, v4, :cond_27

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/g/e;->a(I)Ljp/co/evangelion/nervagentapps/g/a;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/b/e;

    goto :goto_22

    :cond_6e
    :try_start_6e
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/b/e;

    iget-object v1, v0, Ljp/co/evangelion/nervagentapps/g/b/e;->f:Ljp/co/evangelion/nervagentapps/g/c;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/b/e;->f()Z

    move-result v3

    if-nez v3, :cond_82

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/b/e;->c()Z

    move-result v3

    if-nez v3, :cond_49

    :cond_82
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_9c

    if-eqz v6, :cond_49

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/o;->f()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v10

    const/4 v3, 0x0

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_93
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d1

    move v1, v3

    :cond_9a
    if-eqz v1, :cond_49

    :cond_9c
    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    iget-object v1, v0, Ljp/co/evangelion/nervagentapps/g/b/e;->c:Ljp/co/evangelion/nervagentapps/g/d;

    iget v3, v7, Ljp/co/evangelion/nervagentapps/f/w;->d:I

    invoke-static {v1, v3}, Ljp/co/evangelion/nervagentapps/g/b/f;->a(Ljp/co/evangelion/nervagentapps/g/d;I)Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/b/e;->g()I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_ba

    invoke-virtual {p0, v1}, Ljp/co/evangelion/nervagentapps/g/e;->a(I)Ljp/co/evangelion/nervagentapps/g/a;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/g/a;->c()Z

    move-result v1

    if-nez v1, :cond_49

    :cond_ba
    iget-object v1, v0, Ljp/co/evangelion/nervagentapps/g/b/e;->d:Ljp/co/evangelion/nervagentapps/g/d;

    invoke-direct {p0, v1, v7, v6}, Ljp/co/evangelion/nervagentapps/g/b/f;->a(Ljp/co/evangelion/nervagentapps/g/d;Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/o;)Z

    move-result v1

    if-eqz v1, :cond_49

    iget-object v1, v0, Ljp/co/evangelion/nervagentapps/g/b/e;->e:Ljp/co/evangelion/nervagentapps/g/d;

    invoke-direct {p0, v1, v7, v6}, Ljp/co/evangelion/nervagentapps/g/b/f;->b(Ljp/co/evangelion/nervagentapps/g/d;Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/o;)Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/g/b/f;->a(Ljp/co/evangelion/nervagentapps/g/b/e;)Z

    move-result v1

    if-eqz v1, :cond_49

    goto :goto_50

    :cond_d1
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    const/4 v4, 0x1

    aget-object v4, v1, v4

    const-string v5, "NEXTDAY"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_107

    const/4 v4, 0x2

    :goto_e3
    array-length v5, v1

    if-lt v4, v5, :cond_eb

    move v1, v3

    :goto_e7
    if-nez v1, :cond_9a

    move v3, v1

    goto :goto_93

    :cond_eb
    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v5

    aget-object v12, v1, v4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ne v5, v12, :cond_104

    invoke-virtual {v10, v7}, Ljp/co/evangelion/nervagentapps/f/w;->b(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v5

    if-eqz v5, :cond_104

    const/4 v3, 0x1

    move v1, v3

    goto :goto_e7

    :cond_104
    add-int/lit8 v4, v4, 0x1

    goto :goto_e3

    :cond_107
    const/4 v4, 0x1

    aget-object v4, v1, v4

    const-string v5, "SAMEDAY"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_134

    const/4 v4, 0x2

    :goto_113
    array-length v5, v1

    if-lt v4, v5, :cond_118

    move v1, v3

    goto :goto_e7

    :cond_118
    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v5

    aget-object v12, v1, v4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ne v5, v12, :cond_131

    invoke-virtual {v10, v7}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v5

    if-eqz v5, :cond_131

    const/4 v3, 0x1

    move v1, v3

    goto :goto_e7

    :cond_131
    add-int/lit8 v4, v4, 0x1

    goto :goto_113

    :cond_134
    const/4 v4, 0x1

    aget-object v4, v1, v4

    const-string v5, "ANOTHERDAY"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_161

    const/4 v4, 0x2

    :goto_140
    array-length v5, v1

    if-lt v4, v5, :cond_145

    move v1, v3

    goto :goto_e7

    :cond_145
    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v5

    aget-object v12, v1, v4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ne v5, v12, :cond_15e

    invoke-virtual {v10, v7}, Ljp/co/evangelion/nervagentapps/f/w;->c(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v5

    if-eqz v5, :cond_15e

    const/4 v3, 0x1

    move v1, v3

    goto :goto_e7

    :cond_15e
    add-int/lit8 v4, v4, 0x1

    goto :goto_140

    :cond_161
    const/4 v4, 0x1

    aget-object v4, v1, v4

    const-string v5, "AFTERDAY"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_190

    const/4 v4, 0x2

    :goto_16d
    array-length v5, v1

    if-lt v4, v5, :cond_173

    move v1, v3

    goto/16 :goto_e7

    :cond_173
    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v5

    aget-object v12, v1, v4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ne v5, v12, :cond_18d

    invoke-virtual {v10, v7}, Ljp/co/evangelion/nervagentapps/f/w;->d(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v5

    if-eqz v5, :cond_18d

    const/4 v3, 0x1

    move v1, v3

    goto/16 :goto_e7

    :cond_18d
    add-int/lit8 v4, v4, 0x1

    goto :goto_16d

    :cond_190
    const/4 v4, 0x1

    aget-object v4, v1, v4

    const-string v5, "FINISH"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1bd

    const/4 v4, 0x2

    :goto_19c
    array-length v5, v1

    if-lt v4, v5, :cond_1a2

    move v1, v3

    goto/16 :goto_e7

    :cond_1a2
    aget-object v5, v1, v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {p0, v5}, Ljp/co/evangelion/nervagentapps/g/e;->a(I)Ljp/co/evangelion/nervagentapps/g/a;

    move-result-object v5

    invoke-virtual {v5}, Ljp/co/evangelion/nervagentapps/g/a;->c()Z

    move-result v5

    if-eqz v5, :cond_1ba

    const/4 v3, 0x1

    move v1, v3

    goto/16 :goto_e7

    :cond_1ba
    add-int/lit8 v4, v4, 0x1

    goto :goto_19c

    :cond_1bd
    const/4 v4, 0x1

    aget-object v4, v1, v4

    const-string v5, "FINISHES"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ed

    const/4 v4, 0x0

    const/4 v5, 0x2

    :goto_1ca
    array-length v12, v1

    if-lt v5, v12, :cond_1d4

    move v1, v4

    :goto_1ce
    if-nez v1, :cond_242

    const/4 v3, 0x1

    move v1, v3

    goto/16 :goto_e7

    :cond_1d4
    aget-object v12, v1, v5

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-virtual {p0, v12}, Ljp/co/evangelion/nervagentapps/g/e;->a(I)Ljp/co/evangelion/nervagentapps/g/a;

    move-result-object v12

    invoke-virtual {v12}, Ljp/co/evangelion/nervagentapps/g/a;->c()Z

    move-result v12

    if-nez v12, :cond_1ea

    const/4 v1, 0x1

    goto :goto_1ce

    :cond_1ea
    add-int/lit8 v5, v5, 0x1

    goto :goto_1ca

    :cond_1ed
    const/4 v4, 0x1

    aget-object v4, v1, v4

    const-string v5, "BEFORE"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_216

    const/4 v4, 0x2

    :goto_1f9
    array-length v5, v1

    if-lt v4, v5, :cond_1ff

    move v1, v3

    goto/16 :goto_e7

    :cond_1ff
    aget-object v5, v1, v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v12

    if-ne v12, v5, :cond_213

    const/4 v3, 0x1

    move v1, v3

    goto/16 :goto_e7

    :cond_213
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f9

    :cond_216
    const/4 v4, 0x1

    aget-object v4, v1, v4

    const-string v5, "DIFFERENCE"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_242

    const/4 v4, 0x0

    const/4 v5, 0x2

    :goto_223
    array-length v12, v1

    if-lt v5, v12, :cond_22d

    move v1, v4

    :goto_227
    if-nez v1, :cond_242

    const/4 v3, 0x1

    move v1, v3

    goto/16 :goto_e7

    :cond_22d
    aget-object v12, v1, v5

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/o;->b()I
    :try_end_23a
    .catchall {:try_start_6e .. :try_end_23a} :catchall_52

    move-result v13

    if-ne v13, v12, :cond_23f

    const/4 v1, 0x1

    goto :goto_227

    :cond_23f
    add-int/lit8 v5, v5, 0x1

    goto :goto_223

    :cond_242
    move v1, v3

    goto/16 :goto_e7
.end method

.method public final b(Landroid/content/Context;Ljava/lang/String;)V
    .registers 15

    const/4 v5, -0x1

    const/4 v7, 0x1

    const/4 v2, 0x0

    invoke-static {p1, p2}, Ljp/co/evangelion/nervagentapps/a/b;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v8

    move v1, v2

    move v3, v2

    move v4, v5

    move v6, v2

    :goto_b
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_1b

    :cond_11
    :goto_11
    if-eqz v6, :cond_1a

    const-string v0, "MsgSessionManager"

    const-string v1, "Declare Tag is not closed."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a
    return-void

    :cond_1b
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    array-length v9, v0

    if-eqz v9, :cond_39

    const-string v9, "[[DECLARE]]"

    aget-object v10, v0, v2

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3f

    const-string v6, "START"

    aget-object v0, v0, v7

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    move v6, v7

    :cond_39
    :goto_39
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_b

    :cond_3d
    move v6, v2

    goto :goto_39

    :cond_3f
    if-eqz v6, :cond_49

    invoke-static {}, Ljp/co/evangelion/nervagentapps/g/b/a;->b()Ljp/co/evangelion/nervagentapps/g/b/a;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljp/co/evangelion/nervagentapps/g/b/a;->a([Ljava/lang/String;)V

    goto :goto_39

    :cond_49
    const-string v9, "[[*S]]"

    aget-object v10, v0, v2

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5f

    aget-object v0, v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move v3, v1

    goto :goto_39

    :cond_5f
    const-string v9, "[[*E]]"

    aget-object v10, v0, v2

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ae

    aget-object v9, v0, v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-eq v4, v9, :cond_96

    const-string v9, "MsgSessionManager"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Difference between session:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " / "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    aget-object v0, v0, v7

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_39

    :cond_96
    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/e;

    iget v9, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-direct {v0, v9, v4}, Ljp/co/evangelion/nervagentapps/g/b/e;-><init>(II)V

    invoke-virtual {v0, v8, v3, v1}, Ljp/co/evangelion/nervagentapps/g/b/e;->a(Ljava/util/ArrayList;II)V

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    monitor-enter v4

    :try_start_a3
    iget-object v9, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v4
    :try_end_a9
    .catchall {:try_start_a3 .. :try_end_a9} :catchall_ab

    move v4, v5

    goto :goto_39

    :catchall_ab
    move-exception v0

    monitor-exit v4

    throw v0

    :cond_ae
    const-string v9, "[[EOF]]"

    aget-object v0, v0, v2

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    if-eq v4, v5, :cond_11

    const-string v0, "MsgSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Session is not closed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_11
.end method
