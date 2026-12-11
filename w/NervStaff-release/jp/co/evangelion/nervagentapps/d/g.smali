.class public final Ljp/co/evangelion/nervagentapps/d/g;
.super Ljp/co/evangelion/nervagentapps/f/f;


# static fields
.field private static v:I

.field private static w:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/high16 v0, -0x1000000

    sput v0, Ljp/co/evangelion/nervagentapps/d/g;->v:I

    sput v0, Ljp/co/evangelion/nervagentapps/d/g;->w:I

    return-void
.end method

.method static a(II)V
    .registers 2

    sput p1, Ljp/co/evangelion/nervagentapps/d/g;->v:I

    sput p0, Ljp/co/evangelion/nervagentapps/d/g;->w:I

    return-void
.end method
