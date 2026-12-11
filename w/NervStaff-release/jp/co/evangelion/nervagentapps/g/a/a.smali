.class public final Ljp/co/evangelion/nervagentapps/g/a/a;
.super Ljp/co/evangelion/nervagentapps/g/a;


# instance fields
.field c:Ljava/lang/String;

.field d:Z

.field e:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(II)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervagentapps/g/a;-><init>(II)V

    const-string v0, ""

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->c:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->d:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->e:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;II)V
    .registers 11

    const/4 v1, 0x1

    const/4 v4, 0x0

    move v2, v4

    move v3, p2

    :goto_4
    if-lt v3, p3, :cond_12

    const-string v0, "AlarmSessionData"

    const-string v1, "Undefined [[ACTIN]] Tag."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v3

    :goto_e
    move v1, v0

    :goto_f
    if-lt v1, p3, :cond_51

    :cond_11
    return-void

    :cond_12
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    array-length v5, v0

    if-eqz v5, :cond_4f

    aget-object v5, v0, v4

    const-string v6, "[[SESSION_INFO]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2a

    move v0, v1

    :goto_26
    add-int/lit8 v3, v3, 0x1

    move v2, v0

    goto :goto_4

    :cond_2a
    const-string v6, "[[ACTIN]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_35

    add-int/lit8 v0, v3, 0x1

    goto :goto_e

    :cond_35
    if-eqz v2, :cond_4f

    const-string v6, "[[TITLE]]"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_45

    aget-object v0, v0, v1

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->c:Ljava/lang/String;

    move v0, v2

    goto :goto_26

    :cond_45
    const-string v0, "[[GIFT1]]"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->d:Z

    :cond_4f
    move v0, v2

    goto :goto_26

    :cond_51
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    array-length v2, v0

    if-eqz v2, :cond_69

    aget-object v2, v0, v4

    const-string v3, "[[*E]]"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_69
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_f
.end method

.method public final a(I)[Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_26

    const-string v0, "AlarmSessionData"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mBodyData unkown index : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->e:Ljava/util/ArrayList;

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
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    goto :goto_25
.end method

.method public final c()Z
    .registers 3

    const-string v0, "AlarmSessionData"

    const-string v1, "not implement. always return false "

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->e:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_9
    invoke-super {p0}, Ljp/co/evangelion/nervagentapps/g/a;->d()V

    return-void
.end method

.method public final e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final f()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/g/a/a;->d:Z

    return v0
.end method
