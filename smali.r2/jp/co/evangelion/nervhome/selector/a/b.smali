.class public Ljp/co/evangelion/nervhome/selector/a/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Ljp/co/evangelion/nervhome/selector/a/b;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/selector/a/b;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a()Ljp/co/evangelion/nervhome/a/b;
    .registers 2

    const v0, 0x3e19999a    # 0.15f

    const v1, 0x3e99999a    # 0.3f

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/a/d;->a(FF)Ljp/co/evangelion/nervhome/a/b;

    move-result-object v0

    return-object v0
.end method
