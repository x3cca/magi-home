.class public final Ljp/co/evangelion/nervagentapps/f/o;
.super Ljava/lang/Object;


# instance fields
.field a:Ljp/co/evangelion/nervagentapps/f/p;

.field b:Ljp/co/evangelion/nervagentapps/f/w;

.field c:Ljp/co/evangelion/nervagentapps/f/w;

.field d:Ljp/co/evangelion/nervagentapps/f/w;

.field e:I

.field f:Ljp/co/evangelion/nervagentapps/f/r;

.field private final g:I

.field private final h:I


# direct methods
.method public constructor <init>(IILjp/co/evangelion/nervagentapps/f/r;)V
    .registers 6

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/p;->a:Ljp/co/evangelion/nervagentapps/f/p;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/o;->b:Ljp/co/evangelion/nervagentapps/f/w;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    iput p1, p0, Ljp/co/evangelion/nervagentapps/f/o;->g:I

    iput p2, p0, Ljp/co/evangelion/nervagentapps/f/o;->h:I

    iput-object p3, p0, Ljp/co/evangelion/nervagentapps/f/o;->f:Ljp/co/evangelion/nervagentapps/f/r;

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->g:I

    return v0
.end method

.method final a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;Z)V
    .registers 7

    if-nez p3, :cond_2b

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/p;->c:Ljp/co/evangelion/nervagentapps/f/p;

    if-ne v0, v1, :cond_2b

    const-string v0, "SessProgress"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Already finished session. :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Ljp/co/evangelion/nervagentapps/f/o;->g:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Ljp/co/evangelion/nervagentapps/f/o;->h:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2a
    return-void

    :cond_2b
    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    if-eqz p2, :cond_35

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/p;->c:Ljp/co/evangelion/nervagentapps/f/p;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    iput-object p2, p0, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    :cond_35
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->f:Ljp/co/evangelion/nervagentapps/f/r;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervagentapps/f/r;->b(Ljp/co/evangelion/nervagentapps/f/o;)V

    goto :goto_2a
.end method

.method public final a(Z)V
    .registers 4

    if-nez p1, :cond_9

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/p;->c:Ljp/co/evangelion/nervagentapps/f/p;

    if-ne v0, v1, :cond_9

    :goto_8
    return-void

    :cond_9
    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v1

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3a

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v1

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->b:Ljp/co/evangelion/nervagentapps/f/w;

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/p;->b:Ljp/co/evangelion/nervagentapps/f/p;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->f:Ljp/co/evangelion/nervagentapps/f/r;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervagentapps/f/r;->b(Ljp/co/evangelion/nervagentapps/f/o;)V

    goto :goto_8

    :cond_3a
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->f:Ljp/co/evangelion/nervagentapps/f/r;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervagentapps/f/r;->a(Ljp/co/evangelion/nervagentapps/f/o;)V

    goto :goto_8
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->h:I

    return v0
.end method

.method public final c()Z
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/p;->c:Ljp/co/evangelion/nervagentapps/f/p;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public final d()Ljp/co/evangelion/nervagentapps/f/p;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    return-object v0
.end method

.method public final e()Ljp/co/evangelion/nervagentapps/f/w;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    return-object v0
.end method

.method public final f()Ljp/co/evangelion/nervagentapps/f/w;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    return-object v0
.end method

.method public final g()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    return v0
.end method

.method public final h()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->f:Ljp/co/evangelion/nervagentapps/f/r;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervagentapps/f/r;->a(Ljp/co/evangelion/nervagentapps/f/o;)V

    return-void
.end method

.method public final i()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/f/o;->a(Z)V

    return-void
.end method

.method public final j()V
    .registers 3

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v1

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v0, v1}, Ljp/co/evangelion/nervagentapps/f/o;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;Z)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ", mContactNo:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/o;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSessionNo:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/o;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAlreadyPlay:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/f/p;->a(Ljp/co/evangelion/nervagentapps/f/p;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mStartTime:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->b:Ljp/co/evangelion/nervagentapps/f/w;

    if-eqz v0, :cond_76

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->b:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/w;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_39
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mLastTime:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    if-eqz v0, :cond_79

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/w;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4d
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mEndTime:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    if-eqz v0, :cond_7c

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/w;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_61
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mCurrentPos:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_76
    const-string v0, "null"

    goto :goto_39

    :cond_79
    const-string v0, "null"

    goto :goto_4d

    :cond_7c
    const-string v0, "null"

    goto :goto_61
.end method
