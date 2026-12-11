.class public abstract Ljp/co/evangelion/nervagentapps/g/a;
.super Ljava/lang/Object;


# instance fields
.field protected a:I

.field protected b:I


# direct methods
.method public constructor <init>(II)V
    .registers 4

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/a;->a:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/a;->b:I

    iput p1, p0, Ljp/co/evangelion/nervagentapps/g/a;->a:I

    iput p2, p0, Ljp/co/evangelion/nervagentapps/g/a;->b:I

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/g/a;->a:I

    return v0
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/g/a;->b:I

    return v0
.end method

.method public abstract c()Z
.end method

.method public d()V
    .registers 2

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/a;->a:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/a;->b:I

    return-void
.end method
