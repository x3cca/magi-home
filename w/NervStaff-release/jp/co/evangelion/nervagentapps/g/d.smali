.class public final Ljp/co/evangelion/nervagentapps/g/d;
.super Ljava/util/ArrayList;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/g/a;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/g/a;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/g/d;->a:Ljp/co/evangelion/nervagentapps/g/a;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-void
.end method


# virtual methods
.method public final a([Ljava/lang/String;)V
    .registers 7

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v1, -0x2

    const-string v0, "*"

    aget-object v2, p1, v3

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    move v0, v1

    :goto_e
    const-string v2, "*"

    aget-object v3, p1, v4

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    :goto_18
    new-instance v2, Ljp/co/evangelion/nervagentapps/g/b;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/g/d;->a:Ljp/co/evangelion/nervagentapps/g/a;

    invoke-direct {v2, v3, v0, v1}, Ljp/co/evangelion/nervagentapps/g/b;-><init>(Ljp/co/evangelion/nervagentapps/g/a;II)V

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_23
    aget-object v0, p1, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_e

    :cond_2e
    aget-object v1, p1, v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_18
.end method
