.class public final Ljp/co/evangelion/nervagentapps/g/a/b;
.super Ljp/co/evangelion/nervagentapps/g/e;


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/g/e;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Z)Ljp/co/evangelion/nervagentapps/g/a/a;
    .registers 7

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    monitor-enter v2

    :try_start_8
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_e
    :goto_e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1c

    monitor-exit v2
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_2c

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/a/f;->a(Ljava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/a/a;

    return-object v0

    :cond_1c
    :try_start_1c
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/a/a;

    if-eqz p1, :cond_28

    iget-boolean v4, v0, Ljp/co/evangelion/nervagentapps/g/a/a;->d:Z

    if-nez v4, :cond_e

    :cond_28
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2b
    .catchall {:try_start_1c .. :try_end_2b} :catchall_2c

    goto :goto_e

    :catchall_2c
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method public final b(Landroid/content/Context;Ljava/lang/String;)V
    .registers 14

    const/4 v10, 0x1

    const/4 v5, -0x1

    const/4 v2, 0x0

    invoke-static {p1, p2}, Ljp/co/evangelion/nervagentapps/a/b;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v6

    if-nez v6, :cond_36

    const-string v0, "AlarmSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "loadSessionData failed : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "AlarmSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  filename : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_35
    :goto_35
    return-void

    :cond_36
    move v1, v2

    move v3, v2

    move v4, v5

    :goto_39
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_35

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    array-length v7, v0

    if-eqz v7, :cond_5d

    const-string v7, "[[*S]]"

    aget-object v8, v0, v2

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_61

    aget-object v0, v0, v10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move v3, v1

    :cond_5d
    :goto_5d
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_39

    :cond_61
    const-string v7, "[[*E]]"

    aget-object v8, v0, v2

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b0

    aget-object v7, v0, v10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-eq v4, v7, :cond_98

    const-string v7, "AlarmSessionManager"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Difference between session:"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " / "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget-object v0, v0, v10

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5d

    :cond_98
    new-instance v0, Ljp/co/evangelion/nervagentapps/g/a/a;

    iget v7, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    invoke-direct {v0, v7, v4}, Ljp/co/evangelion/nervagentapps/g/a/a;-><init>(II)V

    invoke-virtual {v0, v6, v3, v1}, Ljp/co/evangelion/nervagentapps/g/a/a;->a(Ljava/util/ArrayList;II)V

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    monitor-enter v4

    :try_start_a5
    iget-object v7, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v4
    :try_end_ab
    .catchall {:try_start_a5 .. :try_end_ab} :catchall_ad

    move v4, v5

    goto :goto_5d

    :catchall_ad
    move-exception v0

    monitor-exit v4

    throw v0

    :cond_b0
    const-string v7, "[[EOF]]"

    aget-object v0, v0, v2

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    if-eq v4, v5, :cond_35

    const-string v0, "AlarmSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Session is not closed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_35
.end method

.method public final c(I)Ljp/co/evangelion/nervagentapps/g/a/a;
    .registers 3

    invoke-virtual {p0, p1}, Ljp/co/evangelion/nervagentapps/g/e;->a(I)Ljp/co/evangelion/nervagentapps/g/a;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/a/a;

    return-object v0
.end method
