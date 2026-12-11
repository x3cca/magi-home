.class final Ljp/co/evangelion/nervhome/bf;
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
    .registers 6

    check-cast p1, Ljp/co/evangelion/nervhome/e;

    check-cast p2, Ljp/co/evangelion/nervhome/e;

    iget v0, p1, Ljp/co/evangelion/nervhome/e;->j:I

    iget v1, p2, Ljp/co/evangelion/nervhome/e;->j:I

    if-ge v0, v1, :cond_c

    const/4 v0, -0x1

    :goto_b
    return v0

    :cond_c
    iget v0, p2, Ljp/co/evangelion/nervhome/e;->j:I

    iget v1, p1, Ljp/co/evangelion/nervhome/e;->j:I

    if-ge v0, v1, :cond_14

    const/4 v0, 0x1

    goto :goto_b

    :cond_14
    invoke-static {}, Ljp/co/evangelion/nervhome/be;->f()Ljava/text/Collator;

    move-result-object v0

    iget-object v1, p1, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p2, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    goto :goto_b
.end method
