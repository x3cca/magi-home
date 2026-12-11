.class public final Ljp/co/evangelion/nervagentapps/c/v;
.super Ljava/lang/Object;


# instance fields
.field private final a:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    div-int/lit8 v0, p1, 0x10

    iput v0, p0, Ljp/co/evangelion/nervagentapps/c/v;->a:I

    return-void
.end method


# virtual methods
.method public final a(II)I
    .registers 5

    sub-int v0, p2, p1

    iget v1, p0, Ljp/co/evangelion/nervagentapps/c/v;->a:I

    div-int/2addr v0, v1

    return v0
.end method
