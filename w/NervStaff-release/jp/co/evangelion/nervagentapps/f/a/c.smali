.class public final Ljp/co/evangelion/nervagentapps/f/a/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private a:S

.field private b:S


# direct methods
.method public constructor <init>(II)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->a:S

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->b:S

    if-ltz p1, :cond_e

    const/16 v1, 0x17

    if-ge v1, p1, :cond_f

    :cond_e
    move p1, v0

    :cond_f
    if-ltz p2, :cond_15

    const/16 v1, 0x3b

    if-ge v1, p2, :cond_16

    :cond_15
    move p2, v0

    :cond_16
    int-to-short v0, p1

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->a:S

    int-to-short v0, p2

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->b:S

    return-void
.end method

.method public constructor <init>(SS)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->a:S

    iput-short v0, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->b:S

    if-ltz p1, :cond_e

    const/16 v1, 0x17

    if-ge v1, p1, :cond_f

    :cond_e
    move p1, v0

    :cond_f
    if-ltz p2, :cond_15

    const/16 v1, 0x3b

    if-ge v1, p2, :cond_16

    :cond_15
    move p2, v0

    :cond_16
    iput-short p1, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->a:S

    iput-short p2, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->b:S

    return-void
.end method


# virtual methods
.method public final a()S
    .registers 2

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->a:S

    return v0
.end method

.method public final a(S)V
    .registers 3

    if-ltz p1, :cond_6

    const/16 v0, 0x17

    if-ge v0, p1, :cond_7

    :cond_6
    const/4 p1, 0x0

    :cond_7
    iput-short p1, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->a:S

    return-void
.end method

.method public final b()S
    .registers 2

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->b:S

    return v0
.end method

.method public final b(S)V
    .registers 3

    if-ltz p1, :cond_6

    const/16 v0, 0x3b

    if-ge v0, p1, :cond_7

    :cond_6
    const/4 p1, 0x0

    :cond_7
    iput-short p1, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->b:S

    return-void
.end method

.method public final c()Ljp/co/evangelion/nervagentapps/f/a/c;
    .registers 2

    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/a/c;
    :try_end_6
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_6} :catch_7

    :goto_6
    return-object v0

    :catch_7
    move-exception v0

    const/4 v0, 0x0

    goto :goto_6
.end method

.method public final synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/f/a/c;->c()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    const/16 v2, 0xa

    new-instance v1, Ljava/lang/StringBuilder;

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->a:S

    if-ge v0, v2, :cond_54

    const-string v0, "0"

    :goto_a
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->a:S

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short v0, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->b:S

    if-ge v0, v2, :cond_57

    const-string v0, "0"

    :goto_41
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-short v1, p0, Ljp/co/evangelion/nervagentapps/f/a/c;->b:S

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_54
    const-string v0, ""

    goto :goto_a

    :cond_57
    const-string v0, ""

    goto :goto_41
.end method
