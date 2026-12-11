.class public final Ljp/co/evangelion/nervhome/a/d;
.super Ljava/lang/Object;


# direct methods
.method public static final a(FF)Ljp/co/evangelion/nervhome/a/b;
    .registers 11

    const/16 v8, 0x8

    const/4 v7, 0x5

    const/4 v6, 0x4

    const/4 v5, 0x0

    const/high16 v4, 0x40000000    # 2.0f

    new-instance v0, Ljp/co/evangelion/nervhome/a/b;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/a/b;-><init>()V

    iput v7, v0, Ljp/co/evangelion/nervhome/a/b;->d:I

    const/16 v1, 0xc

    new-array v1, v1, [F

    const/4 v2, 0x0

    neg-float v3, p0

    div-float/2addr v3, v4

    aput v3, v1, v2

    const/4 v2, 0x1

    aput v5, v1, v2

    const/4 v2, 0x2

    neg-float v3, p1

    div-float/2addr v3, v4

    aput v3, v1, v2

    const/4 v2, 0x3

    div-float v3, p0, v4

    aput v3, v1, v2

    aput v5, v1, v6

    neg-float v2, p1

    div-float/2addr v2, v4

    aput v2, v1, v7

    const/4 v2, 0x6

    div-float v3, p0, v4

    aput v3, v1, v2

    const/4 v2, 0x7

    aput v5, v1, v2

    div-float v2, p1, v4

    aput v2, v1, v8

    const/16 v2, 0x9

    neg-float v3, p0

    div-float/2addr v3, v4

    aput v3, v1, v2

    const/16 v2, 0xa

    aput v5, v1, v2

    const/16 v2, 0xb

    div-float v3, p1, v4

    aput v3, v1, v2

    iput-object v1, v0, Ljp/co/evangelion/nervhome/a/b;->a:[F

    new-array v1, v6, [S

    fill-array-data v1, :array_60

    iput-object v1, v0, Ljp/co/evangelion/nervhome/a/b;->b:[S

    new-array v1, v8, [F

    fill-array-data v1, :array_68

    iput-object v1, v0, Ljp/co/evangelion/nervhome/a/b;->c:[F

    iget-object v1, v0, Ljp/co/evangelion/nervhome/a/b;->b:[S

    array-length v1, v1

    iput v1, v0, Ljp/co/evangelion/nervhome/a/b;->e:I

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/a/b;->a()V

    return-object v0

    nop

    :array_60
    .array-data 2
        0x0s
        0x1s
        0x3s
        0x2s
    .end array-data

    :array_68
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data
.end method
