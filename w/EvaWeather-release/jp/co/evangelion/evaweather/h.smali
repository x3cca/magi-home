.class public final Ljp/co/evangelion/evaweather/h;
.super Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .registers 8

    const/16 v6, 0x1e

    const/16 v5, 0x16

    const/16 v4, 0xe

    const/4 v3, 0x0

    const/16 v0, 0xc

    invoke-direct {p0, v0}, Ljava/util/HashMap;-><init>(I)V

    const-string v0, "2"

    new-instance v1, Ljp/co/evangelion/evaweather/i;

    const/16 v2, 0x2d

    invoke-direct {v1, v2, v5, v3}, Ljp/co/evangelion/evaweather/i;-><init>(III)V

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "4"

    new-instance v1, Ljp/co/evangelion/evaweather/i;

    const/16 v2, 0x5a

    invoke-direct {v1, v2, v6, v4}, Ljp/co/evangelion/evaweather/i;-><init>(III)V

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "6"

    new-instance v1, Ljp/co/evangelion/evaweather/i;

    const/16 v2, 0x87

    invoke-direct {v1, v2, v5, v5}, Ljp/co/evangelion/evaweather/i;-><init>(III)V

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "8"

    new-instance v1, Ljp/co/evangelion/evaweather/i;

    const/16 v2, 0xb4

    invoke-direct {v1, v2, v4, v6}, Ljp/co/evangelion/evaweather/i;-><init>(III)V

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "10"

    new-instance v1, Ljp/co/evangelion/evaweather/i;

    const/16 v2, 0xe1

    invoke-direct {v1, v2, v3, v5}, Ljp/co/evangelion/evaweather/i;-><init>(III)V

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "12"

    new-instance v1, Ljp/co/evangelion/evaweather/i;

    const/16 v2, 0x10e

    invoke-direct {v1, v2, v3, v4}, Ljp/co/evangelion/evaweather/i;-><init>(III)V

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "14"

    new-instance v1, Ljp/co/evangelion/evaweather/i;

    const/16 v2, 0x13b

    invoke-direct {v1, v2, v3, v3}, Ljp/co/evangelion/evaweather/i;-><init>(III)V

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "16"

    new-instance v1, Ljp/co/evangelion/evaweather/i;

    invoke-direct {v1, v3, v4, v3}, Ljp/co/evangelion/evaweather/i;-><init>(III)V

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
