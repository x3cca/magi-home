.class public final Ljp/co/evangelion/nervagentapps/g/b/b;
.super Ljava/lang/Object;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/g/b/a;

.field private b:I

.field private c:I

.field private d:I

.field private e:I


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/g/b/a;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->a:Ljp/co/evangelion/nervagentapps/g/b/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/g/b/b;SSS)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iput p1, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->b:I

    iput p2, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->c:I

    iput p3, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->d:I

    sub-int v0, p2, p3

    if-gez v0, :cond_13

    sub-int v0, p2, p3

    rsub-int/lit8 v0, v0, 0x18

    :goto_f
    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->e:I

    monitor-exit p0
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_16

    return-void

    :cond_13
    sub-int v0, p2, p3

    goto :goto_f

    :catchall_16
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public final a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/f;)Z
    .registers 11

    const/16 v7, 0x18

    const/4 v3, 0x0

    const/4 v2, 0x1

    iget v0, p1, Ljp/co/evangelion/nervagentapps/f/w;->d:I

    iget v1, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->e:I

    if-gt v1, v0, :cond_13

    iget v1, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->b:I

    iget v4, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->d:I

    add-int/2addr v1, v4

    if-gt v0, v1, :cond_13

    move v0, v2

    :goto_12
    return v0

    :cond_13
    iget v1, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->b:I

    if-ge v0, v1, :cond_1d

    iget v1, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->c:I

    if-ge v1, v0, :cond_1d

    move v0, v2

    goto :goto_12

    :cond_1d
    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/f;->p()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v1

    if-eqz v1, :cond_3e

    iget v0, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->b:I

    iget v4, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->c:I

    if-le v0, v4, :cond_a7

    iget v5, v1, Ljp/co/evangelion/nervagentapps/f/w;->d:I

    iget v6, p1, Ljp/co/evangelion/nervagentapps/f/w;->d:I

    if-gt v0, v5, :cond_8d

    if-ge v5, v7, :cond_8d

    if-gt v0, v6, :cond_8d

    if-ge v6, v7, :cond_8d

    invoke-virtual {v1, p1}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v0

    if-eqz v0, :cond_af

    move v0, v2

    :goto_3c
    if-nez v0, :cond_78

    :cond_3e
    iget v1, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->b:I

    iget v0, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->e:I

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/w;->b()Ljp/co/evangelion/nervagentapps/f/w;

    if-ne v1, v0, :cond_b1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_4b
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v4, 0x17

    if-le v1, v4, :cond_cd

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, -0x18

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1, v2}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;I)Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v1

    :goto_61
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x405e000000000000L    # 120.0

    mul-double/2addr v4, v6

    double-to-int v4, v4

    rem-int/lit8 v4, v4, 0x3c

    iput v4, v1, Ljp/co/evangelion/nervagentapps/f/w;->e:I

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v1, Ljp/co/evangelion/nervagentapps/f/w;->d:I

    iget v0, p0, Ljp/co/evangelion/nervagentapps/g/b/b;->d:I

    invoke-virtual {p2, v1, v0}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/w;I)V

    :cond_78
    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/f;->q()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v0

    invoke-static {v1, p1}, Ljp/co/evangelion/nervagentapps/f/w;->d(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v1

    if-gtz v1, :cond_d2

    invoke-static {p1, v0}, Ljp/co/evangelion/nervagentapps/f/w;->d(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v0

    if-gtz v0, :cond_d2

    move v0, v2

    :goto_89
    if-eqz v0, :cond_d4

    move v0, v2

    goto :goto_12

    :cond_8d
    if-gt v5, v4, :cond_99

    if-gt v6, v4, :cond_99

    invoke-virtual {v1, p1}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v0

    if-eqz v0, :cond_af

    move v0, v2

    goto :goto_3c

    :cond_99
    if-gt v0, v5, :cond_af

    if-ge v5, v7, :cond_af

    if-gt v6, v4, :cond_af

    invoke-virtual {v1, p1}, Ljp/co/evangelion/nervagentapps/f/w;->d(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v0

    if-eqz v0, :cond_af

    move v0, v2

    goto :goto_3c

    :cond_a7
    invoke-virtual {p1, v1}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v0

    if-eqz v0, :cond_af

    move v0, v2

    goto :goto_3c

    :cond_af
    move v0, v3

    goto :goto_3c

    :cond_b1
    if-le v1, v0, :cond_b5

    add-int/lit8 v0, v0, 0x18

    :cond_b5
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :goto_ba
    if-lt v1, v0, :cond_c3

    invoke-static {v4}, Ljp/co/evangelion/nervagentapps/a/f;->a(Ljava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    goto :goto_4b

    :cond_c3
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_ba

    :cond_cd
    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/w;->b()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v1

    goto :goto_61

    :cond_d2
    move v0, v3

    goto :goto_89

    :cond_d4
    move v0, v3

    goto/16 :goto_12
.end method
