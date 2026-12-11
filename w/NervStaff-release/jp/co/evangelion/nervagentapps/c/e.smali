.class final Ljp/co/evangelion/nervagentapps/c/e;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field final synthetic d:Ljp/co/evangelion/nervagentapps/c/a;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/c/a;)V
    .registers 4

    const v1, 0xffff

    const/4 v0, -0x1

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/e;->d:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Ljp/co/evangelion/nervagentapps/c/e;->a:I

    iput v1, p0, Ljp/co/evangelion/nervagentapps/c/e;->b:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/c/e;->c:I

    iput v1, p0, Ljp/co/evangelion/nervagentapps/c/e;->b:I

    return-void
.end method

.method public constructor <init>(Ljp/co/evangelion/nervagentapps/c/a;I)V
    .registers 5

    const/4 v1, -0x1

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/e;->d:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v1, p0, Ljp/co/evangelion/nervagentapps/c/e;->a:I

    const v0, 0xffff

    iput v0, p0, Ljp/co/evangelion/nervagentapps/c/e;->b:I

    iput v1, p0, Ljp/co/evangelion/nervagentapps/c/e;->c:I

    iput p2, p0, Ljp/co/evangelion/nervagentapps/c/e;->a:I

    const v0, 0xfffe

    iput v0, p0, Ljp/co/evangelion/nervagentapps/c/e;->b:I

    return-void
.end method

.method public constructor <init>(Ljp/co/evangelion/nervagentapps/c/a;II)V
    .registers 6

    const/4 v1, -0x1

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/e;->d:Ljp/co/evangelion/nervagentapps/c/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v1, p0, Ljp/co/evangelion/nervagentapps/c/e;->a:I

    const v0, 0xffff

    iput v0, p0, Ljp/co/evangelion/nervagentapps/c/e;->b:I

    iput v1, p0, Ljp/co/evangelion/nervagentapps/c/e;->c:I

    iput p2, p0, Ljp/co/evangelion/nervagentapps/c/e;->a:I

    const/4 v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/c/e;->b:I

    iput p3, p0, Ljp/co/evangelion/nervagentapps/c/e;->c:I

    return-void
.end method
