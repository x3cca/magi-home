.class public final Ljp/co/evangelion/evaweather/i;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:I

.field public c:I


# direct methods
.method public constructor <init>(III)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ljp/co/evangelion/evaweather/i;->a:I

    iput p2, p0, Ljp/co/evangelion/evaweather/i;->b:I

    iput p3, p0, Ljp/co/evangelion/evaweather/i;->c:I

    return-void
.end method


# virtual methods
.method public final hashCode()I
    .registers 2

    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method
