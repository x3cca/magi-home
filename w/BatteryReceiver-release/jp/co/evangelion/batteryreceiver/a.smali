.class public final Ljp/co/evangelion/batteryreceiver/a;
.super Ljava/lang/Object;


# direct methods
.method public static a(I)I
    .registers 5

    int-to-double v0, p0

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    return v0
.end method

.method public static b(I)I
    .registers 5

    const/high16 v1, 0x41a00000    # 20.0f

    const/16 v0, 0x14

    if-eq p0, v0, :cond_16

    const/16 v0, 0x28

    if-eq p0, v0, :cond_16

    const/16 v0, 0x3c

    if-eq p0, v0, :cond_16

    const/16 v0, 0x50

    if-eq p0, v0, :cond_16

    const/16 v0, 0x64

    if-ne p0, v0, :cond_23

    :cond_16
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    :goto_18
    const-wide v2, 0x405d800000000000L    # 118.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    if-gtz v0, :cond_22

    const/4 v0, 0x1

    :cond_22
    return v0

    :cond_23
    int-to-float v0, p0

    rem-float/2addr v0, v1

    div-float/2addr v0, v1

    float-to-double v0, v0

    goto :goto_18
.end method
