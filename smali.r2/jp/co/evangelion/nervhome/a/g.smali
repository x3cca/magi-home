.class public final Ljp/co/evangelion/nervhome/a/g;
.super Ljava/lang/Object;


# instance fields
.field public a:F

.field public b:F

.field public c:F


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(FFF)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ljp/co/evangelion/nervhome/a/g;->a:F

    iput p2, p0, Ljp/co/evangelion/nervhome/a/g;->b:F

    iput p3, p0, Ljp/co/evangelion/nervhome/a/g;->c:F

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    check-cast p1, Ljp/co/evangelion/nervhome/a/g;

    iget v0, p0, Ljp/co/evangelion/nervhome/a/g;->a:F

    iget v1, p1, Ljp/co/evangelion/nervhome/a/g;->a:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1c

    iget v0, p0, Ljp/co/evangelion/nervhome/a/g;->b:F

    iget v1, p1, Ljp/co/evangelion/nervhome/a/g;->b:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1c

    iget v0, p0, Ljp/co/evangelion/nervhome/a/g;->c:F

    iget v1, p1, Ljp/co/evangelion/nervhome/a/g;->c:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1c

    const/4 v0, 0x1

    :goto_1b
    return v0

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1b
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    const-string v0, "%f %f %f"

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget v3, p0, Ljp/co/evangelion/nervhome/a/g;->a:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Ljp/co/evangelion/nervhome/a/g;->b:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    iget v3, p0, Ljp/co/evangelion/nervhome/a/g;->c:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
