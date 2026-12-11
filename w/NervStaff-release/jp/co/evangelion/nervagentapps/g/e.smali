.class public abstract Ljp/co/evangelion/nervagentapps/g/e;
.super Ljava/lang/Object;


# instance fields
.field protected a:Ljava/util/ArrayList;

.field protected b:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    iput p1, p0, Ljp/co/evangelion/nervagentapps/g/e;->b:I

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)I
    .registers 9

    const/4 v3, 0x0

    const-string v4, "[[*S]]"

    const/4 v0, -0x1

    invoke-static {p0, p1}, Ljp/co/evangelion/nervagentapps/a/b;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v5

    move v1, v0

    move v2, v3

    :goto_a
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_11

    return v1

    :cond_11
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    array-length v6, v0

    if-eqz v6, :cond_34

    aget-object v6, v0, v3

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_34

    const/4 v6, 0x1

    aget-object v0, v0, v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge v1, v0, :cond_34

    :goto_2f
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move v1, v0

    goto :goto_a

    :cond_34
    move v0, v1

    goto :goto_2f
.end method

.method public static a(Ljp/co/evangelion/nervagentapps/g/d;I)Z
    .registers 9

    const/4 v6, -0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    monitor-enter p0

    :try_start_4
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_d

    monitor-exit p0

    move v0, v1

    :goto_c
    return v0

    :cond_d
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_11
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1a

    monitor-exit p0

    move v0, v2

    goto :goto_c

    :cond_1a
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/b;

    iget v3, v0, Ljp/co/evangelion/nervagentapps/g/b;->b:I

    iget v4, v0, Ljp/co/evangelion/nervagentapps/g/b;->a:I

    if-le v4, v3, :cond_45

    add-int/lit8 v3, v3, 0x18

    iget v4, v0, Ljp/co/evangelion/nervagentapps/g/b;->a:I

    if-le v4, p1, :cond_45

    add-int/lit8 v4, p1, 0x18

    :goto_2e
    iget v0, v0, Ljp/co/evangelion/nervagentapps/g/b;->a:I

    if-eq v0, v6, :cond_3a

    if-le v0, v4, :cond_3a

    move v0, v2

    :goto_35
    if-eqz v0, :cond_11

    monitor-exit p0
    :try_end_38
    .catchall {:try_start_4 .. :try_end_38} :catchall_42

    move v0, v1

    goto :goto_c

    :cond_3a
    if-eq v3, v6, :cond_40

    if-ge v3, v4, :cond_40

    move v0, v2

    goto :goto_35

    :cond_40
    move v0, v1

    goto :goto_35

    :catchall_42
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_45
    move v4, p1

    goto :goto_2e
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public final a(I)Ljp/co/evangelion/nervagentapps/g/a;
    .registers 6

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_26

    const-string v0, "SessionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown sessionNo:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v1

    const/4 v0, 0x0

    :goto_25
    return-object v0

    :cond_26
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v3

    if-ne v3, p1, :cond_9

    monitor-exit v1
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_34

    goto :goto_25

    :catchall_34
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final b(I)Ljp/co/evangelion/nervagentapps/g/a;
    .registers 6

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v0, p1, :cond_32

    const-string v0, "SessionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "exceeded the number of the array :"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v1

    const/4 v0, 0x0

    :goto_31
    return-object v0

    :cond_32
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/a;

    monitor-exit v1
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_3c

    goto :goto_31

    :catchall_3c
    move-exception v0

    monitor-exit v1

    throw v0
.end method
