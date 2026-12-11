.class final Ljp/co/evangelion/nervhome/selector/a/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    check-cast p1, Ljp/co/evangelion/nervhome/a/g;

    check-cast p2, Ljp/co/evangelion/nervhome/a/g;

    iget v0, p1, Ljp/co/evangelion/nervhome/a/g;->c:F

    iget v1, p2, Ljp/co/evangelion/nervhome/a/g;->c:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    neg-float v0, v0

    float-to-int v0, v0

    return v0
.end method
