.class public final Ljp/co/evangelion/nervagentapps/g/b/a;
.super Ljava/lang/Object;


# static fields
.field private static e:Ljp/co/evangelion/nervagentapps/g/b/a;


# instance fields
.field private a:I

.field private final b:I

.field private c:Ljp/co/evangelion/nervagentapps/g/b/b;

.field private d:Ljp/co/evangelion/nervagentapps/a/e;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/a;->e:Ljp/co/evangelion/nervagentapps/g/b/a;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/b/a;->a:I

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/b/a;->b:I

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/a;->c:Ljp/co/evangelion/nervagentapps/g/b/b;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/a;->d:Ljp/co/evangelion/nervagentapps/a/e;

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/b;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/g/b/b;-><init>(Ljp/co/evangelion/nervagentapps/g/b/a;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/a;->c:Ljp/co/evangelion/nervagentapps/g/b/b;

    return-void
.end method

.method public static b()Ljp/co/evangelion/nervagentapps/g/b/a;
    .registers 2

    const-string v1, "Declare"

    monitor-enter v1

    :try_start_3
    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/a;->e:Ljp/co/evangelion/nervagentapps/g/b/a;

    if-nez v0, :cond_e

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/a;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/g/b/a;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/a;->e:Ljp/co/evangelion/nervagentapps/g/b/a;

    :cond_e
    monitor-exit v1
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_12

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/a;->e:Ljp/co/evangelion/nervagentapps/g/b/a;

    return-object v0

    :catchall_12
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/g/b/a;->a:I

    return v0
.end method

.method public final a([Ljava/lang/String;)V
    .registers 11

    const/4 v2, -0x1

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v1, 0x0

    const/4 v6, 0x1

    aget-object v3, p1, v1

    new-array v4, v8, [Ljp/co/evangelion/nervagentapps/g/b/c;

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->a:Ljp/co/evangelion/nervagentapps/g/b/c;

    aput-object v0, v4, v1

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->b:Ljp/co/evangelion/nervagentapps/g/b/c;

    aput-object v0, v4, v6

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->c:Ljp/co/evangelion/nervagentapps/g/b/c;

    aput-object v0, v4, v7

    move v0, v1

    :goto_16
    array-length v5, v4

    if-lt v0, v5, :cond_56

    new-array v0, v8, [Ljp/co/evangelion/nervagentapps/g/b/d;

    sget-object v2, Ljp/co/evangelion/nervagentapps/g/b/d;->a:Ljp/co/evangelion/nervagentapps/g/b/d;

    aput-object v2, v0, v1

    sget-object v2, Ljp/co/evangelion/nervagentapps/g/b/d;->c:Ljp/co/evangelion/nervagentapps/g/b/d;

    aput-object v2, v0, v6

    sget-object v2, Ljp/co/evangelion/nervagentapps/g/b/d;->b:Ljp/co/evangelion/nervagentapps/g/b/d;

    aput-object v2, v0, v7

    :goto_27
    array-length v2, v0

    if-lt v1, v2, :cond_95

    const-string v0, "[[BEDTIME]]"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ad

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/a;->c:Ljp/co/evangelion/nervagentapps/g/b/b;

    aget-object v1, p1, v6

    invoke-static {v1}, Ljava/lang/Short;->valueOf(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Short;->shortValue()S

    move-result v1

    aget-object v2, p1, v7

    invoke-static {v2}, Ljava/lang/Short;->valueOf(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Short;->shortValue()S

    move-result v2

    aget-object v3, p1, v8

    invoke-static {v3}, Ljava/lang/Short;->valueOf(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Short;->shortValue()S

    move-result v3

    invoke-static {v0, v1, v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/b;->a(Ljp/co/evangelion/nervagentapps/g/b/b;SSS)V

    :cond_55
    :goto_55
    return-void

    :cond_56
    aget-object v5, v4, v0

    invoke-virtual {v5}, Ljp/co/evangelion/nervagentapps/g/b/c;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_92

    aget-object v1, p1, v6

    const-string v3, "[[BEDTIME]]"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c2

    aget-object v1, p1, v6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_76
    aget-object v3, p1, v7

    const-string v5, "[[BEDTIME]]"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8a

    aget-object v2, p1, v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_8a
    aget-object v0, v4, v0

    aget-object v3, p1, v8

    invoke-virtual {v0, v1, v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/c;->a(IILjava/lang/String;)V

    goto :goto_55

    :cond_92
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    :cond_95
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/g/b/d;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a9

    aget-object v0, v0, v1

    aget-object v1, p1, v6

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/g/b/d;->a(Ljava/lang/String;)V

    goto :goto_55

    :cond_a9
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_27

    :cond_ad
    const-string v0, "[[RECVINTERVAL]]"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    aget-object v0, p1, v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/b/a;->a:I

    goto :goto_55

    :cond_c2
    move v1, v2

    goto :goto_76
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/f;)Z
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/a;->c:Ljp/co/evangelion/nervagentapps/g/b/b;

    new-instance v1, Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/g/b/a;->d:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v2

    invoke-direct {v1, v2}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    invoke-virtual {v0, v1, p1}, Ljp/co/evangelion/nervagentapps/g/b/b;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/f;)Z

    move-result v0

    return v0
.end method
