.class public Ljp/co/evangelion/nervagentapps/f/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field protected a:Z

.field protected b:Z

.field protected c:Ljp/co/evangelion/nervagentapps/f/a/c;

.field protected d:Ljp/co/evangelion/nervagentapps/f/a/g;

.field protected e:Ljp/co/evangelion/nervagentapps/f/a/a;

.field private f:I

.field private g:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->f:I

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->g:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->a:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->b:Z

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/c;

    invoke-direct {v0, v1, v1}, Ljp/co/evangelion/nervagentapps/f/a/c;-><init>(II)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/a/g;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/a;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/a/a;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    return-void
.end method


# virtual methods
.method final a(I)V
    .registers 2

    iput p1, p0, Ljp/co/evangelion/nervagentapps/f/a;->f:I

    return-void
.end method

.method public final a(II)V
    .registers 6

    int-to-short v0, p1

    int-to-short v1, p2

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    if-nez v2, :cond_e

    new-instance v2, Ljp/co/evangelion/nervagentapps/f/a/c;

    invoke-direct {v2, v0, v1}, Ljp/co/evangelion/nervagentapps/f/a/c;-><init>(SS)V

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    :goto_d
    return-void

    :cond_e
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervagentapps/f/a/c;->a(S)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/a/c;->b(S)V

    goto :goto_d
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/a/a;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/a/c;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/a/g;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/a;)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->g:Z

    iget-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->a:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->a:Z

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    iget-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->b:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->b:Z

    return-void
.end method

.method public final a(Z)V
    .registers 2

    iput-boolean p1, p0, Ljp/co/evangelion/nervagentapps/f/a;->a:Z

    return-void
.end method

.method public final b()V
    .registers 3

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->g:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->a:Z

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/c;

    invoke-direct {v0, v1, v1}, Ljp/co/evangelion/nervagentapps/f/a/c;-><init>(II)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/a/g;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/a;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/a/a;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->b:Z

    return-void
.end method

.method public final b(Ljp/co/evangelion/nervagentapps/f/a;)V
    .registers 3

    iget v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->f:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->f:I

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->e()Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x0

    :goto_b
    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->g:Z

    iget-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->a:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->a:Z

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    iget-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->b:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->b:Z

    return-void

    :cond_22
    const/4 v0, 0x1

    goto :goto_b
.end method

.method public final b(Z)V
    .registers 2

    iput-boolean p1, p0, Ljp/co/evangelion/nervagentapps/f/a;->b:Z

    return-void
.end method

.method final c()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->g:Z

    return-void
.end method

.method public synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/f/a;->l()Ljp/co/evangelion/nervagentapps/f/a;

    move-result-object v0

    return-object v0
.end method

.method final d()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->g:Z

    return-void
.end method

.method public final e()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->g:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x1

    goto :goto_5
.end method

.method public final f()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->f:I

    return v0
.end method

.method public final g()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->a:Z

    return v0
.end method

.method public final h()Ljp/co/evangelion/nervagentapps/f/a/c;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    return-object v0
.end method

.method public final i()Ljp/co/evangelion/nervagentapps/f/a/g;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    return-object v0
.end method

.method public final j()Ljp/co/evangelion/nervagentapps/f/a/a;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    return-object v0
.end method

.method public final k()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->b:Z

    return v0
.end method

.method public final l()Ljp/co/evangelion/nervagentapps/f/a;
    .registers 3

    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/a;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    if-eqz v1, :cond_12

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a/a;->a()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    :cond_12
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    if-eqz v1, :cond_1e

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a/c;->c()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    :cond_1e
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    if-eqz v1, :cond_2a

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a/g;->c()Ljp/co/evangelion/nervagentapps/f/a/g;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;
    :try_end_2a
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_2a} :catch_2b

    :cond_2a
    :goto_2a
    return-object v0

    :catch_2b
    move-exception v0

    const/4 v0, 0x0

    goto :goto_2a
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v1, Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " mId:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Ljp/co/evangelion/nervagentapps/f/a;->f:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",mUsed:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Ljp/co/evangelion/nervagentapps/f/a;->g:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",mEnable:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Ljp/co/evangelion/nervagentapps/f/a;->a:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",mVibrate:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Ljp/co/evangelion/nervagentapps/f/a;->b:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",mTime:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    if-eqz v0, :cond_71

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->c:Ljp/co/evangelion/nervagentapps/f/a/c;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/c;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_43
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",mWeek:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    if-eqz v0, :cond_74

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/g;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_57
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    if-eqz v0, :cond_77

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/a;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_65
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v1

    :cond_71
    const-string v0, "null"

    goto :goto_43

    :cond_74
    const-string v0, "null"

    goto :goto_57

    :cond_77
    const-string v0, ",mSound:null"

    goto :goto_65
.end method
