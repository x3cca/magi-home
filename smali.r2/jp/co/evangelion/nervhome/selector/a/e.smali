.class public final enum Ljp/co/evangelion/nervhome/selector/a/e;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Ljp/co/evangelion/nervhome/selector/a/e;

.field public static final enum b:Ljp/co/evangelion/nervhome/selector/a/e;

.field private static final synthetic c:[Ljp/co/evangelion/nervhome/selector/a/e;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Ljp/co/evangelion/nervhome/selector/a/e;

    const-string v1, "HOME"

    invoke-direct {v0, v1, v2}, Ljp/co/evangelion/nervhome/selector/a/e;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    new-instance v0, Ljp/co/evangelion/nervhome/selector/a/e;

    const-string v1, "PREVIEW"

    invoke-direct {v0, v1, v3}, Ljp/co/evangelion/nervhome/selector/a/e;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    const/4 v0, 0x2

    new-array v0, v0, [Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    aput-object v1, v0, v2

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    aput-object v1, v0, v3

    sput-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->c:[Ljp/co/evangelion/nervhome/selector/a/e;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/co/evangelion/nervhome/selector/a/e;
    .registers 2

    const-class v0, Ljp/co/evangelion/nervhome/selector/a/e;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/e;

    return-object v0
.end method

.method public static values()[Ljp/co/evangelion/nervhome/selector/a/e;
    .registers 1

    sget-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->c:[Ljp/co/evangelion/nervhome/selector/a/e;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/co/evangelion/nervhome/selector/a/e;

    return-object v0
.end method
