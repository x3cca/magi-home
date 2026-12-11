.class final Landroid/support/v4/app/p;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/Object;


# instance fields
.field private b:Z

.field private c:[I

.field private d:[Ljava/lang/Object;

.field private e:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/support/v4/app/p;->a:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/support/v4/app/p;-><init>(B)V

    return-void
.end method

.method private constructor <init>(B)V
    .registers 5

    const/16 v2, 0xd

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v1, p0, Landroid/support/v4/app/p;->b:Z

    new-array v0, v2, [I

    iput-object v0, p0, Landroid/support/v4/app/p;->c:[I

    new-array v0, v2, [Ljava/lang/Object;

    iput-object v0, p0, Landroid/support/v4/app/p;->d:[Ljava/lang/Object;

    iput v1, p0, Landroid/support/v4/app/p;->e:I

    return-void
.end method

.method private static a([III)I
    .registers 7

    add-int/lit8 v2, p1, 0x0

    const/4 v0, -0x1

    move v1, v0

    move v0, v2

    :goto_5
    sub-int v2, v0, v1

    const/4 v3, 0x1

    if-le v2, v3, :cond_16

    add-int v2, v0, v1

    div-int/lit8 v2, v2, 0x2

    aget v3, p0, v2

    if-ge v3, p2, :cond_14

    move v1, v2

    goto :goto_5

    :cond_14
    move v0, v2

    goto :goto_5

    :cond_16
    add-int/lit8 v1, p1, 0x0

    if-ne v0, v1, :cond_1f

    add-int/lit8 v0, p1, 0x0

    xor-int/lit8 v0, v0, -0x1

    :cond_1e
    :goto_1e
    return v0

    :cond_1f
    aget v1, p0, v0

    if-eq v1, p2, :cond_1e

    xor-int/lit8 v0, v0, -0x1

    goto :goto_1e
.end method

.method private c()V
    .registers 9

    const/4 v2, 0x0

    iget v3, p0, Landroid/support/v4/app/p;->e:I

    iget-object v4, p0, Landroid/support/v4/app/p;->c:[I

    iget-object v5, p0, Landroid/support/v4/app/p;->d:[Ljava/lang/Object;

    move v1, v2

    move v0, v2

    :goto_9
    if-ge v1, v3, :cond_1e

    aget-object v6, v5, v1

    sget-object v7, Landroid/support/v4/app/p;->a:Ljava/lang/Object;

    if-eq v6, v7, :cond_1b

    if-eq v1, v0, :cond_19

    aget v7, v4, v1

    aput v7, v4, v0

    aput-object v6, v5, v0

    :cond_19
    add-int/lit8 v0, v0, 0x1

    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_1e
    iput-boolean v2, p0, Landroid/support/v4/app/p;->b:Z

    iput v0, p0, Landroid/support/v4/app/p;->e:I

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget-boolean v0, p0, Landroid/support/v4/app/p;->b:Z

    if-eqz v0, :cond_7

    invoke-direct {p0}, Landroid/support/v4/app/p;->c()V

    :cond_7
    iget v0, p0, Landroid/support/v4/app/p;->e:I

    return v0
.end method

.method public final a(I)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Landroid/support/v4/app/p;->c:[I

    iget v1, p0, Landroid/support/v4/app/p;->e:I

    invoke-static {v0, v1, p1}, Landroid/support/v4/app/p;->a([III)I

    move-result v0

    if-ltz v0, :cond_12

    iget-object v1, p0, Landroid/support/v4/app/p;->d:[Ljava/lang/Object;

    aget-object v1, v1, v0

    sget-object v2, Landroid/support/v4/app/p;->a:Ljava/lang/Object;

    if-ne v1, v2, :cond_14

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return-object v0

    :cond_14
    iget-object v1, p0, Landroid/support/v4/app/p;->d:[Ljava/lang/Object;

    aget-object v0, v1, v0

    goto :goto_13
.end method

.method public final b()V
    .registers 6

    const/4 v1, 0x0

    iget v2, p0, Landroid/support/v4/app/p;->e:I

    iget-object v3, p0, Landroid/support/v4/app/p;->d:[Ljava/lang/Object;

    move v0, v1

    :goto_6
    if-ge v0, v2, :cond_e

    const/4 v4, 0x0

    aput-object v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_e
    iput v1, p0, Landroid/support/v4/app/p;->e:I

    iput-boolean v1, p0, Landroid/support/v4/app/p;->b:Z

    return-void
.end method

.method public final b(I)V
    .registers 5

    iget-object v0, p0, Landroid/support/v4/app/p;->c:[I

    iget v1, p0, Landroid/support/v4/app/p;->e:I

    invoke-static {v0, v1, p1}, Landroid/support/v4/app/p;->a([III)I

    move-result v0

    if-ltz v0, :cond_1b

    iget-object v1, p0, Landroid/support/v4/app/p;->d:[Ljava/lang/Object;

    aget-object v1, v1, v0

    sget-object v2, Landroid/support/v4/app/p;->a:Ljava/lang/Object;

    if-eq v1, v2, :cond_1b

    iget-object v1, p0, Landroid/support/v4/app/p;->d:[Ljava/lang/Object;

    sget-object v2, Landroid/support/v4/app/p;->a:Ljava/lang/Object;

    aput-object v2, v1, v0

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/support/v4/app/p;->b:Z

    :cond_1b
    return-void
.end method

.method public final c(I)V
    .registers 4

    iget-object v0, p0, Landroid/support/v4/app/p;->d:[Ljava/lang/Object;

    aget-object v0, v0, p1

    sget-object v1, Landroid/support/v4/app/p;->a:Ljava/lang/Object;

    if-eq v0, v1, :cond_11

    iget-object v0, p0, Landroid/support/v4/app/p;->d:[Ljava/lang/Object;

    sget-object v1, Landroid/support/v4/app/p;->a:Ljava/lang/Object;

    aput-object v1, v0, p1

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/support/v4/app/p;->b:Z

    :cond_11
    return-void
.end method

.method public final d(I)I
    .registers 3

    iget-boolean v0, p0, Landroid/support/v4/app/p;->b:Z

    if-eqz v0, :cond_7

    invoke-direct {p0}, Landroid/support/v4/app/p;->c()V

    :cond_7
    iget-object v0, p0, Landroid/support/v4/app/p;->c:[I

    aget v0, v0, p1

    return v0
.end method

.method public final e(I)Ljava/lang/Object;
    .registers 3

    iget-boolean v0, p0, Landroid/support/v4/app/p;->b:Z

    if-eqz v0, :cond_7

    invoke-direct {p0}, Landroid/support/v4/app/p;->c()V

    :cond_7
    iget-object v0, p0, Landroid/support/v4/app/p;->d:[Ljava/lang/Object;

    aget-object v0, v0, p1

    return-object v0
.end method
