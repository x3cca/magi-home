.class public final Ljp/co/evangelion/cpucounter/b;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:[Ljava/lang/String;

.field public e:[Ljava/lang/String;

.field public f:[Ljava/lang/String;

.field public g:I

.field public h:I

.field public i:I


# direct methods
.method public constructor <init>(III)V
    .registers 7

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v1, "--"

    iput-object v1, p0, Ljp/co/evangelion/cpucounter/b;->a:Ljava/lang/String;

    const-string v1, "--"

    iput-object v1, p0, Ljp/co/evangelion/cpucounter/b;->b:Ljava/lang/String;

    const-string v1, "--"

    iput-object v1, p0, Ljp/co/evangelion/cpucounter/b;->c:Ljava/lang/String;

    iput v0, p0, Ljp/co/evangelion/cpucounter/b;->i:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/cpucounter/b;->a:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/cpucounter/b;->b:Ljava/lang/String;

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/cpucounter/b;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/b;->a()I

    move-result v1

    iput v1, p0, Ljp/co/evangelion/cpucounter/b;->i:I

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/b;->a:Ljava/lang/String;

    iget v2, p0, Ljp/co/evangelion/cpucounter/b;->i:I

    invoke-static {v1, v2}, Ljp/co/evangelion/cpucounter/b;->a(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/cpucounter/b;->d:[Ljava/lang/String;

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/b;->b:Ljava/lang/String;

    iget v2, p0, Ljp/co/evangelion/cpucounter/b;->i:I

    invoke-static {v1, v2}, Ljp/co/evangelion/cpucounter/b;->a(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/cpucounter/b;->e:[Ljava/lang/String;

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/b;->c:Ljava/lang/String;

    iget v2, p0, Ljp/co/evangelion/cpucounter/b;->i:I

    invoke-static {v1, v2}, Ljp/co/evangelion/cpucounter/b;->a(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/cpucounter/b;->f:[Ljava/lang/String;

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/b;->b:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    div-int/lit8 v1, v1, 0x7

    iput v1, p0, Ljp/co/evangelion/cpucounter/b;->h:I

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/b;->a:Ljava/lang/String;

    iget v2, p0, Ljp/co/evangelion/cpucounter/b;->h:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    div-int/lit8 v1, v1, 0x7

    if-lez v1, :cond_68

    add-int v0, v1, v2

    :cond_68
    iput v0, p0, Ljp/co/evangelion/cpucounter/b;->g:I

    return-void
.end method

.method private a()I
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x3

    new-array v2, v1, [I

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/b;->a:Ljava/lang/String;

    invoke-static {v1}, Ljp/co/evangelion/cpucounter/b;->a(Ljava/lang/String;)I

    move-result v1

    aput v1, v2, v0

    const/4 v1, 0x1

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/b;->b:Ljava/lang/String;

    invoke-static {v3}, Ljp/co/evangelion/cpucounter/b;->a(Ljava/lang/String;)I

    move-result v3

    aput v3, v2, v1

    const/4 v1, 0x2

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/b;->c:Ljava/lang/String;

    invoke-static {v3}, Ljp/co/evangelion/cpucounter/b;->a(Ljava/lang/String;)I

    move-result v3

    aput v3, v2, v1

    move v1, v0

    :goto_1f
    array-length v3, v2

    if-ge v0, v3, :cond_2b

    aget v3, v2, v0

    if-le v3, v1, :cond_28

    aget v1, v2, v0

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    :cond_2b
    return v1
.end method

.method private static a(Ljava/lang/String;)I
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_1d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v0

    add-int/lit8 v3, v2, -0x1

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1d
    return v1
.end method

.method private static a(Ljava/lang/String;I)[Ljava/lang/String;
    .registers 11

    const/4 v1, 0x0

    new-array v6, p1, [Ljava/lang/String;

    const-string v0, ""

    move-object v2, v0

    move v3, v1

    move v0, v1

    :goto_8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v0, v4, :cond_45

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v0

    add-int/lit8 v5, v4, -0x1

    invoke-virtual {p0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    move v4, v1

    :goto_1e
    if-gt v4, v7, :cond_3e

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v6, v3

    add-int/lit8 v5, v3, 0x1

    add-int/lit8 v3, v4, 0x1

    move v4, v3

    move v3, v5

    goto :goto_1e

    :cond_3e
    add-int/lit8 v2, v3, -0x1

    aget-object v2, v6, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_45
    move v0, v3

    :goto_46
    if-ge v3, p1, :cond_4f

    aput-object v2, v6, v0

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_46

    :cond_4f
    return-object v6
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EvaCPUInfo [usr="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sys="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", idle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/b;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxGreenHexId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/cpucounter/b;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxOrangeHexId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/cpucounter/b;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/cpucounter/b;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
