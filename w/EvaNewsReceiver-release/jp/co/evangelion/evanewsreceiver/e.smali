.class final Ljp/co/evangelion/evanewsreceiver/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 7

    check-cast p1, Ljp/co/evangelion/evanewsreceiver/c;

    check-cast p2, Ljp/co/evangelion/evanewsreceiver/c;

    invoke-virtual {p1}, Ljp/co/evangelion/evanewsreceiver/c;->b()J

    move-result-wide v0

    invoke-virtual {p2}, Ljp/co/evangelion/evanewsreceiver/c;->b()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    invoke-virtual {p1}, Ljp/co/evangelion/evanewsreceiver/c;->b()J

    move-result-wide v0

    invoke-virtual {p2}, Ljp/co/evangelion/evanewsreceiver/c;->b()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_20

    const/4 v0, -0x1

    goto :goto_11

    :cond_20
    const/4 v0, 0x0

    goto :goto_11
.end method
