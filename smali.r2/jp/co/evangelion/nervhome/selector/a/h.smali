.class public Ljp/co/evangelion/nervhome/selector/a/h;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Ljp/co/evangelion/nervhome/selector/a/h;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/selector/a/h;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a(FF)Ljp/co/evangelion/nervhome/a/b;
    .registers 4

    const v1, 0x3f51eb85    # 0.82f

    div-float v0, p0, p1

    mul-float/2addr v0, v1

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/a/d;->a(FF)Ljp/co/evangelion/nervhome/a/b;

    move-result-object v0

    return-object v0
.end method
