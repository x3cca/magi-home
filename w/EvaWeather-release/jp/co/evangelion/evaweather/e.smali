.class public final Ljp/co/evangelion/evaweather/e;
.super Ljava/lang/Object;


# static fields
.field static final t:[Ljava/lang/String;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/String;

.field public m:Ljava/lang/String;

.field public n:Ljava/lang/String;

.field public o:Ljava/lang/String;

.field public p:Ljava/lang/String;

.field public q:Ljava/lang/String;

.field public r:Z

.field public s:J

.field private u:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "SUN"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "MON"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "TUE"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "WED"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "THR"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "FRI"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "SAT"

    aput-object v2, v0, v1

    sput-object v0, Ljp/co/evangelion/evaweather/e;->t:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/evangelion/evaweather/e;->u:Landroid/content/Context;

    const-string v0, "--"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->a:Ljava/lang/String;

    const-string v0, "--"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->b:Ljava/lang/String;

    const-string v0, "- -"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->c:Ljava/lang/String;

    const-string v0, "- -"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->d:Ljava/lang/String;

    const-string v0, "0"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->e:Ljava/lang/String;

    const-string v0, "--"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->f:Ljava/lang/String;

    const-string v0, "--"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->g:Ljava/lang/String;

    const-string v0, "- -"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->h:Ljava/lang/String;

    const-string v0, "- -"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->i:Ljava/lang/String;

    const-string v0, "- -"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->j:Ljava/lang/String;

    const-string v0, "- -"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->k:Ljava/lang/String;

    const-string v0, "- -"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->l:Ljava/lang/String;

    const-string v0, "- -"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->m:Ljava/lang/String;

    invoke-virtual {p0}, Ljp/co/evangelion/evaweather/e;->t()V

    return-void
.end method

.method private i(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->u:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    iget-object v2, p0, Ljp/co/evangelion/evaweather/e;->u:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/evaweather/e;->u:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final a(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "J_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/evaweather/e;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->c:Ljava/lang/String;

    return-void
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final b(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "E_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/evaweather/e;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->d:Ljava/lang/String;

    return-void
.end method

.method public final c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final c(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "J_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/evaweather/e;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->h:Ljava/lang/String;

    return-void
.end method

.method public final d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final d(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "E_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/evaweather/e;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->i:Ljava/lang/String;

    return-void
.end method

.method public final e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final e(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "J_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/evaweather/e;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->j:Ljava/lang/String;

    return-void
.end method

.method public final f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->f:Ljava/lang/String;

    return-object v0
.end method

.method public final f(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "E_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/evaweather/e;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->k:Ljava/lang/String;

    return-void
.end method

.method public final g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->g:Ljava/lang/String;

    return-object v0
.end method

.method public final g(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "J_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/evaweather/e;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->l:Ljava/lang/String;

    return-void
.end method

.method public final h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->h:Ljava/lang/String;

    return-object v0
.end method

.method public final h(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "E_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/evaweather/e;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->m:Ljava/lang/String;

    return-void
.end method

.method public final i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->i:Ljava/lang/String;

    return-object v0
.end method

.method public final j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->j:Ljava/lang/String;

    return-object v0
.end method

.method public final k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->k:Ljava/lang/String;

    return-object v0
.end method

.method public final l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->l:Ljava/lang/String;

    return-object v0
.end method

.method public final m()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->m:Ljava/lang/String;

    return-object v0
.end method

.method public final n()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/evaweather/e;->r:Z

    return v0
.end method

.method public final o()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/evaweather/e;->r:Z

    return-void
.end method

.method public final p()J
    .registers 3

    iget-wide v0, p0, Ljp/co/evangelion/evaweather/e;->s:J

    return-wide v0
.end method

.method public final q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->o:Ljava/lang/String;

    return-object v0
.end method

.method public final r()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->p:Ljava/lang/String;

    return-object v0
.end method

.method public final s()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evaweather/e;->q:Ljava/lang/String;

    return-object v0
.end method

.method public final t()V
    .registers 7

    const/4 v5, 0x6

    const/4 v4, 0x7

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/lit8 v3, v0, -0x1

    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-le v0, v5, :cond_14

    add-int/lit8 v0, v0, -0x7

    :cond_14
    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    if-le v1, v5, :cond_1e

    add-int/lit8 v1, v1, -0x7

    :cond_1e
    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x2

    if-le v2, v5, :cond_28

    add-int/lit8 v2, v2, -0x7

    :cond_28
    sget-object v4, Ljp/co/evangelion/evaweather/e;->t:[Ljava/lang/String;

    aget-object v3, v4, v3

    iput-object v3, p0, Ljp/co/evangelion/evaweather/e;->n:Ljava/lang/String;

    sget-object v3, Ljp/co/evangelion/evaweather/e;->t:[Ljava/lang/String;

    aget-object v0, v3, v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->o:Ljava/lang/String;

    sget-object v0, Ljp/co/evangelion/evaweather/e;->t:[Ljava/lang/String;

    aget-object v0, v0, v1

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->p:Ljava/lang/String;

    sget-object v0, Ljp/co/evangelion/evaweather/e;->t:[Ljava/lang/String;

    aget-object v0, v0, v2

    iput-object v0, p0, Ljp/co/evangelion/evaweather/e;->q:Ljava/lang/String;

    return-void
.end method
