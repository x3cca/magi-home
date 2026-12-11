.class public final Ljp/co/evangelion/nervagentapps/g/c/a;
.super Ljp/co/evangelion/nervagentapps/g/a;


# instance fields
.field c:Ljp/co/evangelion/nervagentapps/g/d;

.field d:Ljava/util/ArrayList;

.field e:Ljava/util/ArrayList;

.field private f:I

.field private g:Ljp/co/evangelion/nervagentapps/f/r;


# direct methods
.method public constructor <init>(II)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervagentapps/g/a;-><init>(II)V

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/d;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/g/d;-><init>(Ljp/co/evangelion/nervagentapps/g/a;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->c:Ljp/co/evangelion/nervagentapps/g/d;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->d:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->e:Ljava/util/ArrayList;

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->f:I

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->g()Ljp/co/evangelion/nervagentapps/f/r;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->g:Ljp/co/evangelion/nervagentapps/f/r;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;II)V
    .registers 13

    const/4 v3, 0x1

    const/4 v2, 0x0

    move v4, v2

    move v5, p2

    :goto_4
    if-lt v5, p3, :cond_12

    const-string v0, "VideoSessionData"

    const-string v1, "Undefined [[ACTIN]] Tag."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v5

    :goto_e
    move v1, v0

    :goto_f
    if-lt v1, p3, :cond_9d

    :cond_11
    return-void

    :cond_12
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    array-length v1, v0

    if-eqz v1, :cond_8e

    aget-object v6, v0, v2

    const-string v1, "[[BEGINTERMS]]"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    move v0, v3

    :goto_26
    add-int/lit8 v5, v5, 0x1

    move v4, v0

    goto :goto_4

    :cond_2a
    const-string v1, "[[ACTIN]]"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_37

    iget v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->f:I

    add-int/lit8 v0, v5, 0x1

    goto :goto_e

    :cond_37
    if-eqz v4, :cond_8e

    const-string v1, "[[SES_ENABLE]]"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->c:Ljp/co/evangelion/nervagentapps/g/d;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/g/d;->a([Ljava/lang/String;)V

    move v0, v4

    goto :goto_26

    :cond_48
    const-string v1, "[[CATEGORY]]"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5e

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->f:I

    move v0, v4

    goto :goto_26

    :cond_5e
    const/4 v1, 0x7

    new-array v7, v1, [Ljava/lang/String;

    const-string v1, "[[MESSAGING]]"

    aput-object v1, v7, v2

    const-string v1, "[[ONESHOT]]"

    aput-object v1, v7, v3

    const/4 v1, 0x2

    const-string v8, "[[CONTINUE]]"

    aput-object v8, v7, v1

    const/4 v1, 0x3

    const-string v8, "[[VIDEO_COMP]]"

    aput-object v8, v7, v1

    const/4 v1, 0x4

    const-string v8, "[[MESSAGE_COMP]]"

    aput-object v8, v7, v1

    const/4 v1, 0x5

    const-string v8, "[[UNREAD]]"

    aput-object v8, v7, v1

    const/4 v1, 0x6

    const-string v8, "[[MESSAGE_DENY]]"

    aput-object v8, v7, v1

    move v1, v2

    :goto_83
    array-length v8, v7

    if-lt v1, v8, :cond_90

    move v1, v2

    :goto_87
    if-eqz v1, :cond_8e

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8e
    move v0, v4

    goto :goto_26

    :cond_90
    aget-object v8, v7, v1

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9a

    move v1, v3

    goto :goto_87

    :cond_9a
    add-int/lit8 v1, v1, 0x1

    goto :goto_83

    :cond_9d
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    array-length v3, v0

    if-eqz v3, :cond_b5

    aget-object v3, v0, v2

    const-string v4, "[[*E]]"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b5
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_f
.end method

.method public final a(I)[Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_26

    const-string v0, "VideoSessionData"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mBodyData unkown index : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    div-int v2, p1, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_25
    return-object v0

    :cond_26
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    goto :goto_25
.end method

.method public final a(Ljava/lang/String;)[Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x0

    :goto_d
    return-object v0

    :cond_e
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_d
.end method

.method public final c()Z
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->g:Ljp/co/evangelion/nervagentapps/f/r;

    iget v1, p0, Ljp/co/evangelion/nervagentapps/g/a;->a:I

    iget v2, p0, Ljp/co/evangelion/nervagentapps/g/a;->b:I

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervagentapps/f/r;->a(II)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->d()Ljp/co/evangelion/nervagentapps/f/p;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/p;->c:Ljp/co/evangelion/nervagentapps/f/p;

    if-eq v0, v1, :cond_16

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/p;->b:Ljp/co/evangelion/nervagentapps/f/p;

    if-ne v0, v1, :cond_18

    :cond_16
    const/4 v0, 0x1

    :goto_17
    return v0

    :cond_18
    const/4 v0, 0x0

    goto :goto_17
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->e:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_9
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->c:Ljp/co/evangelion/nervagentapps/g/d;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->c:Ljp/co/evangelion/nervagentapps/g/d;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_12
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->d:Ljava/util/ArrayList;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1b
    invoke-super {p0}, Ljp/co/evangelion/nervagentapps/g/a;->d()V

    return-void
.end method

.method public final e()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/g/c/a;->f:I

    return v0
.end method
