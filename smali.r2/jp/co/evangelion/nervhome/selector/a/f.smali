.class public Ljp/co/evangelion/nervhome/selector/a/f;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Ljp/co/evangelion/nervhome/selector/a/f;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/selector/a/f;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final a(Ljp/co/evangelion/nervhome/a/b;)I
    .registers 2

    const/4 v0, 0x4

    iput v0, p0, Ljp/co/evangelion/nervhome/a/b;->d:I

    const/16 v0, 0x84

    new-array v0, v0, [F

    fill-array-data v0, :array_22

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/b;->a:[F

    const/16 v0, 0xd8

    new-array v0, v0, [S

    fill-array-data v0, :array_12e

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/b;->b:[S

    const/16 v0, 0x58

    new-array v0, v0, [F

    fill-array-data v0, :array_20a

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/b;->c:[F

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/b;->b:[S

    array-length v0, v0

    return v0

    :array_22
    .array-data 4
        -0x41184231    # -0.45262f
        0x3f67bdcf    # 0.90524f
        -0x80000000
        0x0
        0x3f67bdcf    # 0.90524f
        0x3ee7bdcf    # 0.45262f
        0x0
        0x3f818c2a
        -0x80000000
        -0x40ea6959
        0x3f1596a7
        0x3f1596a7
        0x0
        0x3ee7bdcf    # 0.45262f
        0x3f67bdcf    # 0.90524f
        -0x40984231    # -0.90524f
        0x3ee7bdcf    # 0.45262f
        -0x80000000
        -0x41184231    # -0.45262f
        0x0
        0x3f67bdcf    # 0.90524f
        0x0
        0x0
        0x3f818c2a
        -0x40984231    # -0.90524f
        0x0
        0x3ee7bdcf    # 0.45262f
        -0x407e73d6
        0x0
        0x0
        0x3ee7bdcf    # 0.45262f
        0x3f67bdcf    # 0.90524f
        -0x80000000
        0x3f1596a7
        0x3f1596a7
        0x3f1596a7
        0x3f67bdcf    # 0.90524f
        0x3ee7bdcf    # 0.45262f
        -0x80000000
        0x3f67bdcf    # 0.90524f
        0x0
        0x3ee7bdcf    # 0.45262f
        0x3f818c2a
        0x0
        0x0
        0x3ee7bdcf    # 0.45262f
        0x0
        0x3f67bdcf    # 0.90524f
        0x0
        0x0
        0x3f818c2a
        0x0
        0x3f67bdcf    # 0.90524f
        -0x41184231    # -0.45262f
        0x3f1596a7
        0x3f1596a7
        -0x40ea6959
        0x0
        0x3ee7bdcf    # 0.45262f
        -0x40984231    # -0.90524f
        0x3ee7bdcf    # 0.45262f
        -0x80000000
        -0x40984231    # -0.90524f
        0x0
        -0x80000000
        -0x407e73d6
        0x3f67bdcf    # 0.90524f
        -0x80000000
        -0x41184231    # -0.45262f
        -0x40ea6959
        0x3f1596a7
        -0x40ea6959
        -0x40984231    # -0.90524f
        -0x80000000
        -0x41184231    # -0.45262f
        -0x41184231    # -0.45262f
        -0x80000000
        -0x40984231    # -0.90524f
        0x0
        -0x40984231    # -0.90524f
        0x3ee7bdcf    # 0.45262f
        -0x41184231    # -0.45262f
        -0x40984231    # -0.90524f
        0x0
        0x0
        -0x407e73d6
        0x0
        -0x40ea6959
        -0x40ea6959
        0x3f1596a7
        -0x40984231    # -0.90524f
        -0x41184231    # -0.45262f
        0x0
        0x0
        -0x41184231    # -0.45262f
        0x3f67bdcf    # 0.90524f
        0x3ee7bdcf    # 0.45262f
        -0x40984231    # -0.90524f
        0x0
        0x0
        -0x40984231    # -0.90524f
        0x3ee7bdcf    # 0.45262f
        0x0
        -0x407e73d6
        0x0
        0x3f1596a7
        -0x40ea6959
        0x3f1596a7
        0x0
        -0x41184231    # -0.45262f
        0x3f67bdcf    # 0.90524f
        0x3f67bdcf    # 0.90524f
        -0x41184231    # -0.45262f
        0x0
        0x0
        -0x40984231    # -0.90524f
        -0x41184231    # -0.45262f
        0x3f1596a7
        -0x40ea6959
        -0x40ea6959
        0x0
        -0x41184231    # -0.45262f
        -0x40984231    # -0.90524f
        0x0
        -0x40984231    # -0.90524f
        -0x41184231    # -0.45262f
        -0x40ea6959
        -0x40ea6959
        -0x40ea6959
        0x0
        -0x41184231    # -0.45262f
        -0x40984231    # -0.90524f
    .end array-data

    :array_12e
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x3s
        0x4s
        0x1s
        0x1s
        0x0s
        0x3s
        0x3s
        0x0s
        0x5s
        0x6s
        0x7s
        0x4s
        0x4s
        0x3s
        0x6s
        0x8s
        0x6s
        0x3s
        0x3s
        0x5s
        0x8s
        0x9s
        0x8s
        0x5s
        0x1s
        0xas
        0x2s
        0xbs
        0xcs
        0xas
        0xas
        0x1s
        0xbs
        0x4s
        0xbs
        0x1s
        0xds
        0xes
        0xcs
        0xcs
        0xbs
        0xds
        0xfs
        0xds
        0xbs
        0xbs
        0x4s
        0xfs
        0x10s
        0xfs
        0x4s
        0xas
        0x11s
        0x2s
        0x12s
        0x13s
        0x11s
        0x11s
        0xas
        0x12s
        0xcs
        0x12s
        0xas
        0x14s
        0x15s
        0x13s
        0x13s
        0x12s
        0x14s
        0x16s
        0x14s
        0x12s
        0x12s
        0xcs
        0x16s
        0xes
        0x16s
        0xcs
        0x11s
        0x0s
        0x2s
        0x5s
        0x0s
        0x17s
        0x0s
        0x11s
        0x17s
        0x13s
        0x17s
        0x11s
        0x18s
        0x9s
        0x5s
        0x5s
        0x17s
        0x18s
        0x19s
        0x18s
        0x17s
        0x17s
        0x13s
        0x19s
        0x15s
        0x19s
        0x13s
        0x1as
        0x1bs
        0x1cs
        0x1ds
        0x1es
        0x1bs
        0x1bs
        0x1as
        0x1ds
        0x1fs
        0x1ds
        0x1as
        0x8s
        0x9s
        0x1es
        0x1es
        0x1ds
        0x8s
        0x6s
        0x8s
        0x1ds
        0x1ds
        0x1fs
        0x6s
        0x7s
        0x6s
        0x1fs
        0x20s
        0x21s
        0x22s
        0x23s
        0x24s
        0x21s
        0x21s
        0x20s
        0x23s
        0x25s
        0x23s
        0x20s
        0xfs
        0x10s
        0x24s
        0x24s
        0x23s
        0xfs
        0xds
        0xfs
        0x23s
        0x23s
        0x25s
        0xds
        0xes
        0xds
        0x25s
        0x26s
        0x20s
        0x22s
        0x27s
        0x25s
        0x20s
        0x20s
        0x26s
        0x27s
        0x28s
        0x27s
        0x26s
        0x16s
        0xes
        0x25s
        0x25s
        0x27s
        0x16s
        0x14s
        0x16s
        0x27s
        0x27s
        0x28s
        0x14s
        0x15s
        0x14s
        0x28s
        0x1bs
        0x29s
        0x1cs
        0x2as
        0x2bs
        0x29s
        0x29s
        0x1bs
        0x2as
        0x1es
        0x2as
        0x1bs
        0x19s
        0x15s
        0x28s
        0x2bs
        0x2as
        0x19s
        0x18s
        0x19s
        0x2as
        0x2as
        0x1es
        0x18s
        0x9s
        0x18s
        0x1es
    .end array-data

    :array_20a
    .array-data 4
        0x3eb986fd
        0x3f132cf9
        0x3ed9a60d
        0x3f334c0a
        0x3ed9a60d
        0x3f132cf9
        0x3ea33c82
        0x3f3dd0ea
        0x3ed9a60d
        0x3f5fe0f0
        0x3e8cf206
        0x3f132cf9
        0x3e59a5ec
        0x3f5fe0f0
        0x3e1967cb    # 0.14981f
        0x3f800000    # 1.0f
        0x3e59a5ec
        0x3f334c0a
        0x3e59a5ec
        0x3f132cf9
        0x3ef9c51e
        0x3f132cf9
        0x3f0807bc
        0x3f3dd0ea
        0x3f132cf9
        0x3f132cf9
        0x3f233c82
        0x3f334c0a
        0x3f233c82
        0x3f132cf9
        0x3f233c82
        0x3f5fe0f0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3ed9a60d
        0x3ee61bd2
        0x3f0807bc
        0x3ed11234
        0x3ed9a60d
        0x3e8cf228
        0x3f233c82
        0x3e8cf228
        0x3f132cf9
        0x3e1967cb    # 0.14981f
        0x3f233c82
        0x3ee61bd2
        0x3ea33c82
        0x3ed11234
        0x3e59a5ec
        0x3ee61bd2
        0x3e59a5ec
        0x3e8cf206
        0x0
        0x3f334c0a
        0x3d807c42
        0x3f132cf9
        0x0
        0x3f132cf9
        0x3dd9a62f
        0x3f3dd0ea
        0x3e1967cb    # 0.14981f
        0x3f132cf9
        0x0
        0x3f5fe0f0
        0x3f499685
        0x3f132cf9
        0x3f59a60d
        0x3f334c0a
        0x3f59a60d
        0x3f132cf9
        0x3f3e7147
        0x3f3dd0ea
        0x3f59a60d
        0x3f5fe0f0
        0x3f334c0a
        0x3f132cf9
        0x3f59a60d
        0x3ee61bd2
        0x3f3e7147
        0x3ed11234
        0x3f59a60d
        0x3e8cf228
        0x0
        0x3ee61bd2
        0x3dd9a62f
        0x3ed11234
        0x0
        0x3e8cf228
    .end array-data
.end method

.method public static final a()Ljp/co/evangelion/nervhome/a/b;
    .registers 2

    new-instance v0, Ljp/co/evangelion/nervhome/a/b;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/a/b;-><init>()V

    invoke-static {v0}, Ljp/co/evangelion/nervhome/selector/a/f;->a(Ljp/co/evangelion/nervhome/a/b;)I

    move-result v1

    iput v1, v0, Ljp/co/evangelion/nervhome/a/b;->e:I

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/a/b;->a()V

    return-object v0
.end method

.method static b()Ljava/util/List;
    .registers 9

    new-instance v1, Ljp/co/evangelion/nervhome/a/b;

    invoke-direct {v1}, Ljp/co/evangelion/nervhome/a/b;-><init>()V

    invoke-static {v1}, Ljp/co/evangelion/nervhome/selector/a/f;->a(Ljp/co/evangelion/nervhome/a/b;)I

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x0

    :goto_13
    iget-object v4, v1, Ljp/co/evangelion/nervhome/a/b;->a:[F

    array-length v4, v4

    div-int/lit8 v4, v4, 0x3

    if-ge v0, v4, :cond_4c

    iget-object v4, v1, Ljp/co/evangelion/nervhome/a/b;->a:[F

    mul-int/lit8 v5, v0, 0x3

    add-int/lit8 v5, v5, 0x2

    aget v4, v4, v5

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-eqz v4, :cond_49

    new-instance v4, Ljp/co/evangelion/nervhome/a/g;

    iget-object v5, v1, Ljp/co/evangelion/nervhome/a/b;->a:[F

    mul-int/lit8 v6, v0, 0x3

    aget v5, v5, v6

    iget-object v6, v1, Ljp/co/evangelion/nervhome/a/b;->a:[F

    mul-int/lit8 v7, v0, 0x3

    add-int/lit8 v7, v7, 0x1

    aget v6, v6, v7

    iget-object v7, v1, Ljp/co/evangelion/nervhome/a/b;->a:[F

    mul-int/lit8 v8, v0, 0x3

    add-int/lit8 v8, v8, 0x2

    aget v7, v7, v8

    invoke-direct {v4, v5, v6, v7}, Ljp/co/evangelion/nervhome/a/g;-><init>(FFF)V

    invoke-virtual {v4}, Ljp/co/evangelion/nervhome/a/g;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_49
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_4c
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_54
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/a/g;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_54

    :cond_64
    new-instance v0, Ljp/co/evangelion/nervhome/selector/a/g;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/selector/a/g;-><init>()V

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v2
.end method
