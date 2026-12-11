.class public final Ljp/co/evangelion/nervhome/a/a;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljp/co/evangelion/nervhome/a/g;

.field public b:Ljp/co/evangelion/nervhome/a/g;

.field public c:[F

.field public d:[F


# direct methods
.method public constructor <init>()V
    .registers 3

    const/16 v1, 0x10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljp/co/evangelion/nervhome/a/g;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/a/g;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/a;->a:Ljp/co/evangelion/nervhome/a/g;

    new-instance v0, Ljp/co/evangelion/nervhome/a/g;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/a/g;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/a;->b:Ljp/co/evangelion/nervhome/a/g;

    new-array v0, v1, [F

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/a;->c:[F

    new-array v0, v1, [F

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/a;->d:[F

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 12

    const/4 v8, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/a;->d:[F

    const/4 v1, 0x0

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/a;->a:Ljp/co/evangelion/nervhome/a/g;

    iget v2, v2, Ljp/co/evangelion/nervhome/a/g;->a:F

    iget-object v3, p0, Ljp/co/evangelion/nervhome/a/a;->a:Ljp/co/evangelion/nervhome/a/g;

    iget v3, v3, Ljp/co/evangelion/nervhome/a/g;->b:F

    iget-object v4, p0, Ljp/co/evangelion/nervhome/a/a;->a:Ljp/co/evangelion/nervhome/a/g;

    iget v4, v4, Ljp/co/evangelion/nervhome/a/g;->c:F

    iget-object v5, p0, Ljp/co/evangelion/nervhome/a/a;->b:Ljp/co/evangelion/nervhome/a/g;

    iget v5, v5, Ljp/co/evangelion/nervhome/a/g;->a:F

    iget-object v6, p0, Ljp/co/evangelion/nervhome/a/a;->b:Ljp/co/evangelion/nervhome/a/g;

    iget v6, v6, Ljp/co/evangelion/nervhome/a/g;->b:F

    iget-object v7, p0, Ljp/co/evangelion/nervhome/a/a;->b:Ljp/co/evangelion/nervhome/a/g;

    iget v7, v7, Ljp/co/evangelion/nervhome/a/g;->c:F

    const/high16 v10, 0x3f800000    # 1.0f

    move v9, v8

    invoke-static/range {v0 .. v10}, Landroid/opengl/Matrix;->setLookAtM([FIFFFFFFFFF)V

    return-void
.end method

.method public final a(FFFFFF)V
    .registers 15

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/a;->c:[F

    const/4 v1, 0x0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-static/range {v0 .. v7}, Landroid/opengl/Matrix;->frustumM([FIFFFFFF)V

    return-void
.end method
