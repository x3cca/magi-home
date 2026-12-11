.class public final Ljp/co/evangelion/nervhome/y;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Interpolator;


# instance fields
.field private final a:F


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/y;->a:F

    return-void
.end method


# virtual methods
.method public final getInterpolation(F)F
    .registers 6

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v0, p1, v3

    mul-float v1, v0, v0

    mul-float/2addr v1, v0

    mul-float/2addr v1, v0

    iget v2, p0, Ljp/co/evangelion/nervhome/y;->a:F

    add-float/2addr v2, v3

    mul-float/2addr v0, v2

    iget v2, p0, Ljp/co/evangelion/nervhome/y;->a:F

    add-float/2addr v0, v2

    mul-float/2addr v0, v1

    add-float/2addr v0, v3

    return v0
.end method
