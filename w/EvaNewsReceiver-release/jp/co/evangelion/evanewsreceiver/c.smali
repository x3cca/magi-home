.class public final Ljp/co/evangelion/evanewsreceiver/c;
.super Ljava/lang/Object;


# instance fields
.field private a:Ljava/lang/CharSequence;

.field private b:Ljava/util/Date;

.field private c:Ljava/lang/CharSequence;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Ljp/co/evangelion/evanewsreceiver/c;->a:Ljava/lang/CharSequence;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/evanewsreceiver/c;->b:Ljava/util/Date;

    const-string v0, ""

    iput-object v0, p0, Ljp/co/evangelion/evanewsreceiver/c;->c:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/Date;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/c;->b:Ljava/util/Date;

    return-object v0
.end method

.method public final a(Ljava/lang/CharSequence;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/evanewsreceiver/c;->a:Ljava/lang/CharSequence;

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/evanewsreceiver/c;->d:Ljava/lang/String;

    return-void
.end method

.method public final a(Ljava/util/Date;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/evanewsreceiver/c;->b:Ljava/util/Date;

    return-void
.end method

.method public final b()J
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/c;->b:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public final b(Ljava/lang/CharSequence;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/evanewsreceiver/c;->c:Ljava/lang/CharSequence;

    return-void
.end method

.method public final c()Ljava/lang/CharSequence;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/c;->a:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public final d()Ljava/lang/CharSequence;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/c;->c:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/c;->d:Ljava/lang/String;

    return-object v0
.end method
