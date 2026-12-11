.class public final Ljp/co/evangelion/storagecounter/b;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:[[Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;


# direct methods
.method public constructor <init>([Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    aget-object v0, p1, v0

    const-string v1, "\\."

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/b;->c:Ljava/lang/String;

    const/4 v0, 0x1

    aget-object v0, p1, v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/b;->d:Ljava/lang/String;

    const/4 v0, 0x2

    aget-object v0, p1, v0

    const-string v1, "\\."

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/b;->e:Ljava/lang/String;

    const/4 v0, 0x3

    aget-object v0, p1, v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/b;->f:Ljava/lang/String;

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/b;->b()I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/storagecounter/b;->a:I

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/b;->a()[[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/b;->b:[[Ljava/lang/String;

    return-void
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

.method private a(Ljava/lang/String;Z)[Ljava/lang/String;
    .registers 12

    const/4 v1, 0x0

    iget v0, p0, Ljp/co/evangelion/storagecounter/b;->a:I

    new-array v7, v0, [Ljava/lang/String;

    const-string v0, "0"

    aput-object v0, v7, v1

    const-string v2, ""

    const-string v0, ""

    move-object v3, v2

    move v4, v1

    move-object v2, v0

    move v0, v1

    :goto_11
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v0, v5, :cond_68

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v0

    add-int/lit8 v6, v5, -0x1

    invoke-virtual {p1, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    move v5, v1

    :goto_27
    if-gt v5, v8, :cond_64

    if-eqz p2, :cond_4e

    const/4 v2, 0x1

    if-ne v0, v2, :cond_4e

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "."

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_45
    aput-object v2, v7, v4

    add-int/lit8 v6, v4, 0x1

    add-int/lit8 v4, v5, 0x1

    move v5, v4

    move v4, v6

    goto :goto_27

    :cond_4e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_45

    :cond_64
    add-int/lit8 v0, v0, 0x1

    move-object v3, v2

    goto :goto_11

    :cond_68
    :goto_68
    iget v0, p0, Ljp/co/evangelion/storagecounter/b;->a:I

    if-ge v4, v0, :cond_71

    aput-object v2, v7, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_68

    :cond_71
    return-object v7
.end method

.method private a()[[Ljava/lang/String;
    .registers 12

    const/4 v10, 0x1

    const/4 v2, 0x0

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/b;->c:Ljava/lang/String;

    invoke-direct {p0, v0, v10}, Ljp/co/evangelion/storagecounter/b;->a(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/b;->e:Ljava/lang/String;

    invoke-direct {p0, v0, v10}, Ljp/co/evangelion/storagecounter/b;->a(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/b;->d:Ljava/lang/String;

    invoke-direct {p0, v0, v2}, Ljp/co/evangelion/storagecounter/b;->a(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/b;->f:Ljava/lang/String;

    invoke-direct {p0, v0, v2}, Ljp/co/evangelion/storagecounter/b;->a(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object v6

    iget v0, p0, Ljp/co/evangelion/storagecounter/b;->a:I

    const/4 v1, 0x4

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-class v1, Ljava/lang/String;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    move v1, v2

    :goto_2a
    iget v7, p0, Ljp/co/evangelion/storagecounter/b;->a:I

    if-ge v1, v7, :cond_4b

    aget-object v7, v0, v1

    aget-object v8, v3, v1

    aput-object v8, v7, v2

    aget-object v7, v0, v1

    aget-object v8, v5, v1

    aput-object v8, v7, v10

    aget-object v7, v0, v1

    const/4 v8, 0x2

    aget-object v9, v4, v1

    aput-object v9, v7, v8

    aget-object v7, v0, v1

    const/4 v8, 0x3

    aget-object v9, v6, v1

    aput-object v9, v7, v8

    add-int/lit8 v1, v1, 0x1

    goto :goto_2a

    :cond_4b
    return-object v0
.end method

.method private b()I
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x4

    new-array v2, v1, [I

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/b;->c:Ljava/lang/String;

    invoke-static {v1}, Ljp/co/evangelion/storagecounter/b;->a(Ljava/lang/String;)I

    move-result v1

    aput v1, v2, v0

    const/4 v1, 0x1

    iget-object v3, p0, Ljp/co/evangelion/storagecounter/b;->e:Ljava/lang/String;

    invoke-static {v3}, Ljp/co/evangelion/storagecounter/b;->a(Ljava/lang/String;)I

    move-result v3

    aput v3, v2, v1

    const/4 v1, 0x2

    iget-object v3, p0, Ljp/co/evangelion/storagecounter/b;->d:Ljava/lang/String;

    invoke-static {v3}, Ljp/co/evangelion/storagecounter/b;->a(Ljava/lang/String;)I

    move-result v3

    aput v3, v2, v1

    const/4 v1, 0x3

    iget-object v3, p0, Ljp/co/evangelion/storagecounter/b;->f:Ljava/lang/String;

    invoke-static {v3}, Ljp/co/evangelion/storagecounter/b;->a(Ljava/lang/String;)I

    move-result v3

    aput v3, v2, v1

    move v1, v0

    :goto_28
    array-length v3, v2

    if-ge v0, v3, :cond_34

    aget v3, v2, v0

    if-le v3, v1, :cond_31

    aget v1, v2, v0

    :cond_31
    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    :cond_34
    return v1
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CountUpText [drawTimes="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Ljp/co/evangelion/storagecounter/b;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", texts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/b;->b:[[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->deepToString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", intAvail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/b;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", intTotal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/b;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", extAvail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/b;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", extTotal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/b;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
