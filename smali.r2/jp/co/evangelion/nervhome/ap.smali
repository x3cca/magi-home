.class final Ljp/co/evangelion/nervhome/ap;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:I

.field public c:I


# direct methods
.method private constructor <init>()V
    .registers 2

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Ljp/co/evangelion/nervhome/ap;->b:I

    iput v0, p0, Ljp/co/evangelion/nervhome/ap;->c:I

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/ap;-><init>()V

    return-void
.end method
