.class public final Ljp/co/evangelion/nervagentapps/b/d;
.super Ljp/co/evangelion/nervagentapps/f/f;


# static fields
.field private static v:I

.field private static w:I

.field private static x:I

.field private static y:I


# instance fields
.field private A:I

.field private B:I

.field private C:Landroid/graphics/Bitmap;

.field private D:Ljava/lang/String;

.field private z:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/high16 v0, -0x1000000

    sput v0, Ljp/co/evangelion/nervagentapps/b/d;->v:I

    sput v0, Ljp/co/evangelion/nervagentapps/b/d;->w:I

    sput v0, Ljp/co/evangelion/nervagentapps/b/d;->x:I

    sput v0, Ljp/co/evangelion/nervagentapps/b/d;->y:I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    const/4 v1, 0x0

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/f/f;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->z:Z

    sget v0, Ljp/co/evangelion/nervagentapps/b/d;->w:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->A:I

    sget v0, Ljp/co/evangelion/nervagentapps/b/d;->y:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->B:I

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/b/d;->C:Landroid/graphics/Bitmap;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/b/d;->D:Ljava/lang/String;

    return-void
.end method

.method static a(IIII)V
    .registers 4

    sput p0, Ljp/co/evangelion/nervagentapps/b/d;->v:I

    sput p1, Ljp/co/evangelion/nervagentapps/b/d;->w:I

    sput p2, Ljp/co/evangelion/nervagentapps/b/d;->x:I

    sput p3, Ljp/co/evangelion/nervagentapps/b/d;->y:I

    return-void
.end method


# virtual methods
.method public final a()Landroid/graphics/Bitmap;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->C:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final a(Landroid/graphics/Bitmap;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/b/d;->C:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/b/d;->D:Ljava/lang/String;

    return-void
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->z:Z

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->z:Z

    if-eqz v0, :cond_10

    sget v0, Ljp/co/evangelion/nervagentapps/b/d;->v:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->A:I

    sget v0, Ljp/co/evangelion/nervagentapps/b/d;->x:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->B:I

    :goto_f
    return-void

    :cond_10
    sget v0, Ljp/co/evangelion/nervagentapps/b/d;->w:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->A:I

    sget v0, Ljp/co/evangelion/nervagentapps/b/d;->y:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->B:I

    goto :goto_f
.end method

.method public final c()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->z:Z

    return v0
.end method

.method public final d()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->B:I

    return v0
.end method

.method public final e()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->A:I

    return v0
.end method

.method public final f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/b/d;->D:Ljava/lang/String;

    return-object v0
.end method
