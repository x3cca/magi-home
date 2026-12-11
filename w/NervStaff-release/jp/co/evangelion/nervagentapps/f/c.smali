.class final Ljp/co/evangelion/nervagentapps/f/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/f/b;

.field private b:I


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/f/b;)V
    .registers 3

    const/4 v0, 0x1

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/c;->a:Ljp/co/evangelion/nervagentapps/f/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/c;->b:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/c;->b:I

    return-void
.end method


# virtual methods
.method public final synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 8

    const/4 v1, 0x1

    const/4 v0, -0x1

    check-cast p1, Ljp/co/evangelion/nervagentapps/f/a;

    check-cast p2, Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->h()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v2

    if-nez v2, :cond_11

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/c;->b:I

    mul-int/lit8 v0, v0, -0x1

    :goto_10
    return v0

    :cond_11
    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/a;->h()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v2

    if-nez v2, :cond_1c

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/c;->b:I

    mul-int/lit8 v0, v0, 0x0

    goto :goto_10

    :cond_1c
    const/4 v2, 0x0

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->h()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v3

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/a/c;->a()S

    move-result v3

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/a;->h()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v4

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/a/c;->a()S

    move-result v4

    if-ge v3, v4, :cond_48

    move v2, v0

    :cond_30
    :goto_30
    if-nez v2, :cond_50

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->h()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v3

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/a/c;->b()S

    move-result v3

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/a;->h()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v4

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/a/c;->b()S

    move-result v4

    if-ge v3, v4, :cond_4c

    :goto_44
    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/c;->b:I

    mul-int/2addr v0, v1

    goto :goto_10

    :cond_48
    if-le v3, v4, :cond_30

    move v2, v1

    goto :goto_30

    :cond_4c
    if-le v3, v4, :cond_50

    move v0, v1

    goto :goto_44

    :cond_50
    move v0, v2

    goto :goto_44
.end method
