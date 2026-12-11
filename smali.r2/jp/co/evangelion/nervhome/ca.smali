.class final Ljp/co/evangelion/nervhome/ca;
.super Ljp/co/evangelion/nervhome/ac;


# instance fields
.field c:Ljava/util/ArrayList;


# direct methods
.method constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/ac;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/ca;->c:Ljava/util/ArrayList;

    const/4 v0, 0x2

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->m:I

    return-void
.end method


# virtual methods
.method final a(Landroid/content/ContentValues;)V
    .registers 4

    invoke-super {p0, p1}, Ljp/co/evangelion/nervhome/ad;->a(Landroid/content/ContentValues;)V

    const-string v0, "title"

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ac;->b:Ljava/lang/CharSequence;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/e;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ca;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
