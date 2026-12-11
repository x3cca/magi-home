.class public final Ljp/co/evangelion/nervagentapps/g/b/e;
.super Ljp/co/evangelion/nervagentapps/g/a;


# instance fields
.field c:Ljp/co/evangelion/nervagentapps/g/d;

.field d:Ljp/co/evangelion/nervagentapps/g/d;

.field e:Ljp/co/evangelion/nervagentapps/g/d;

.field f:Ljp/co/evangelion/nervagentapps/g/c;

.field g:Ljava/util/ArrayList;

.field private h:Ljava/util/ArrayList;

.field private i:Ljp/co/evangelion/nervagentapps/a/e;

.field private j:Z

.field private k:I

.field private l:Ljp/co/evangelion/nervagentapps/f/r;


# direct methods
.method public constructor <init>(II)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervagentapps/g/a;-><init>(II)V

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/d;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/g/d;-><init>(Ljp/co/evangelion/nervagentapps/g/a;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->c:Ljp/co/evangelion/nervagentapps/g/d;

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/d;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/g/d;-><init>(Ljp/co/evangelion/nervagentapps/g/a;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->d:Ljp/co/evangelion/nervagentapps/g/d;

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/d;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/g/d;-><init>(Ljp/co/evangelion/nervagentapps/g/a;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->e:Ljp/co/evangelion/nervagentapps/g/d;

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/c;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/g/c;-><init>(Ljp/co/evangelion/nervagentapps/g/a;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->f:Ljp/co/evangelion/nervagentapps/g/c;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->g:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->h:Ljava/util/ArrayList;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->i:Ljp/co/evangelion/nervagentapps/a/e;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->j:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->k:I

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->f()Ljp/co/evangelion/nervagentapps/f/r;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->l:Ljp/co/evangelion/nervagentapps/f/r;

    return-void
.end method

.method private b(Ljava/util/ArrayList;II)V
    .registers 7

    :goto_0
    if-lt p2, p3, :cond_3

    :cond_2
    return-void

    :cond_3
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    array-length v1, v0

    if-eqz v1, :cond_1c

    const/4 v1, 0x0

    aget-object v1, v0, v1

    const-string v2, "[[*E]]"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->h:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1c
    add-int/lit8 p2, p2, 0x1

    goto :goto_0
.end method


# virtual methods
.method public final a(Ljp/co/evangelion/nervagentapps/f/f;)Ljp/co/evangelion/nervagentapps/g/b/c;
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->i:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v0

    invoke-static {}, Ljp/co/evangelion/nervagentapps/g/b/a;->b()Ljp/co/evangelion/nervagentapps/g/b/a;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljp/co/evangelion/nervagentapps/g/b/a;->a(Ljp/co/evangelion/nervagentapps/f/f;)Z

    move-result v1

    if-eqz v1, :cond_13

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->c:Ljp/co/evangelion/nervagentapps/g/b/c;

    :goto_12
    return-object v0

    :cond_13
    iget v1, v0, Landroid/text/format/Time;->hour:I

    sget-object v2, Ljp/co/evangelion/nervagentapps/g/b/c;->a:Ljp/co/evangelion/nervagentapps/g/b/c;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/g/b/c;->c()I

    move-result v2

    if-gt v1, v2, :cond_20

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->a:Ljp/co/evangelion/nervagentapps/g/b/c;

    goto :goto_12

    :cond_20
    iget v0, v0, Landroid/text/format/Time;->hour:I

    sget-object v1, Ljp/co/evangelion/nervagentapps/g/b/c;->b:Ljp/co/evangelion/nervagentapps/g/b/c;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/g/b/c;->c()I

    move-result v1

    if-gt v0, v1, :cond_2d

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->b:Ljp/co/evangelion/nervagentapps/g/b/c;

    goto :goto_12

    :cond_2d
    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->c:Ljp/co/evangelion/nervagentapps/g/b/c;

    goto :goto_12
.end method

.method public final a(Ljava/util/ArrayList;II)V
    .registers 11

    const/4 v4, 0x0

    const/4 v1, 0x1

    move v2, v4

    move v3, p2

    :goto_4
    if-lt v3, p3, :cond_12

    const-string v0, "MsgSessionData"

    const-string v1, "Undefined [[BODY]] Tag."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v3

    :goto_e
    invoke-direct {p0, p1, v0, p3}, Ljp/co/evangelion/nervagentapps/g/b/e;->b(Ljava/util/ArrayList;II)V

    return-void

    :cond_12
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    array-length v5, v0

    if-eqz v5, :cond_b7

    aget-object v5, v0, v4

    const-string v6, "[[BEGINTERMS]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2a

    move v0, v1

    :goto_26
    add-int/lit8 v3, v3, 0x1

    move v2, v0

    goto :goto_4

    :cond_2a
    const-string v6, "[[BODY]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_35

    add-int/lit8 v0, v3, 0x1

    goto :goto_e

    :cond_35
    if-eqz v2, :cond_b7

    const-string v6, "[[SES_ENABLE]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_46

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->c:Ljp/co/evangelion/nervagentapps/g/d;

    invoke-virtual {v5, v0}, Ljp/co/evangelion/nervagentapps/g/d;->a([Ljava/lang/String;)V

    move v0, v2

    goto :goto_26

    :cond_46
    const-string v6, "[[WAIT4RELEASE]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_55

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->d:Ljp/co/evangelion/nervagentapps/g/d;

    invoke-virtual {v5, v0}, Ljp/co/evangelion/nervagentapps/g/d;->a([Ljava/lang/String;)V

    move v0, v2

    goto :goto_26

    :cond_55
    const-string v6, "[[WAIT4AFTERDAY]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_64

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->e:Ljp/co/evangelion/nervagentapps/g/d;

    invoke-virtual {v5, v0}, Ljp/co/evangelion/nervagentapps/g/d;->a([Ljava/lang/String;)V

    move v0, v2

    goto :goto_26

    :cond_64
    const-string v6, "[[PLAY]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_73

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->f:Ljp/co/evangelion/nervagentapps/g/c;

    invoke-virtual {v5, v0}, Ljp/co/evangelion/nervagentapps/g/c;->a([Ljava/lang/String;)V

    move v0, v2

    goto :goto_26

    :cond_73
    const-string v6, "[[ICON_CHANGE]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8b

    const-string v6, "[[ICON_NO_CHANGE]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8b

    const-string v6, "[[ONESHOT]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_97

    :cond_8b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->g:Ljava/util/ArrayList;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v0, v2

    goto :goto_26

    :cond_97
    const-string v6, "[[LOOPMESSAGE]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a3

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->j:Z

    move v0, v2

    goto :goto_26

    :cond_a3
    const-string v6, "[[UNREAD]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b7

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->k:I

    :cond_b7
    move v0, v2

    goto/16 :goto_26
.end method

.method public final a(I)[Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_a

    const/4 v0, 0x0

    :goto_9
    return-object v0

    :cond_a
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    goto :goto_9
.end method

.method public final c()Z
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->l:Ljp/co/evangelion/nervagentapps/f/r;

    iget v1, p0, Ljp/co/evangelion/nervagentapps/g/a;->a:I

    iget v2, p0, Ljp/co/evangelion/nervagentapps/g/a;->b:I

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervagentapps/f/r;->a(II)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v0

    if-nez v0, :cond_30

    const-string v0, "MsgSessionData"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "May be a different number of sessions DB and scripts.   con:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Ljp/co/evangelion/nervagentapps/g/a;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", sess:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Ljp/co/evangelion/nervagentapps/g/a;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    :goto_2f
    return v0

    :cond_30
    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->c()Z

    move-result v0

    goto :goto_2f
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->h:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_9
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->c:Ljp/co/evangelion/nervagentapps/g/d;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->c:Ljp/co/evangelion/nervagentapps/g/d;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_12
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->d:Ljp/co/evangelion/nervagentapps/g/d;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->d:Ljp/co/evangelion/nervagentapps/g/d;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->e:Ljp/co/evangelion/nervagentapps/g/d;

    if-eqz v0, :cond_24

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->e:Ljp/co/evangelion/nervagentapps/g/d;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_24
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->f:Ljp/co/evangelion/nervagentapps/g/c;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->f:Ljp/co/evangelion/nervagentapps/g/c;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_2d
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_36

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_36
    invoke-super {p0}, Ljp/co/evangelion/nervagentapps/g/a;->d()V

    return-void
.end method

.method public final e()Ljp/co/evangelion/nervagentapps/g/b/d;
    .registers 4

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->i:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v1

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->l:Ljp/co/evangelion/nervagentapps/f/r;

    iget v2, p0, Ljp/co/evangelion/nervagentapps/g/a;->a:I

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/f/r;->b(I)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v1

    if-nez v1, :cond_18

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/d;->a:Ljp/co/evangelion/nervagentapps/g/b/d;

    :goto_17
    return-object v0

    :cond_18
    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/o;->f()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v2

    if-eqz v2, :cond_25

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/d;->a:Ljp/co/evangelion/nervagentapps/g/b/d;

    goto :goto_17

    :cond_25
    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/w;->b(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v2

    if-eqz v2, :cond_2e

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/d;->b:Ljp/co/evangelion/nervagentapps/g/b/d;

    goto :goto_17

    :cond_2e
    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/w;->d(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v0

    if-eqz v0, :cond_37

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/d;->c:Ljp/co/evangelion/nervagentapps/g/b/d;

    goto :goto_17

    :cond_37
    const-string v0, "MsgSessionData"

    const-string v1, "There was a problem in time series."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/d;->d:Ljp/co/evangelion/nervagentapps/g/b/d;

    goto :goto_17
.end method

.method public final f()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->j:Z

    return v0
.end method

.method public final g()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/g/b/e;->k:I

    return v0
.end method
