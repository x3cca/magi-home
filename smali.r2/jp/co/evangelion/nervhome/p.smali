.class final Ljp/co/evangelion/nervhome/p;
.super Landroid/view/animation/TranslateAnimation;


# direct methods
.method public constructor <init>()V
    .registers 10

    const/4 v5, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v8, -0x40800000    # -1.0f

    move-object v0, p0

    move v3, v1

    move v4, v2

    move v6, v2

    move v7, v5

    invoke-direct/range {v0 .. v8}, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V

    return-void
.end method


# virtual methods
.method public final willChangeBounds()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final willChangeTransformationMatrix()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
