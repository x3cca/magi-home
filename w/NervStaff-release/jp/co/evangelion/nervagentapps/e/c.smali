.class public final Ljp/co/evangelion/nervagentapps/e/c;
.super Ljp/co/evangelion/nervagentapps/f/f;


# instance fields
.field private v:Landroid/graphics/Bitmap;

.field private w:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/f/f;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/e/c;->v:Landroid/graphics/Bitmap;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/e/c;->w:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Landroid/graphics/Bitmap;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/e/c;->v:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final a(Landroid/graphics/Bitmap;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/e/c;->v:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/e/c;->w:Ljava/lang/String;

    return-void
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/e/c;->w:Ljava/lang/String;

    return-object v0
.end method
