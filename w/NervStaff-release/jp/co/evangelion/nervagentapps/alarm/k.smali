.class public final Ljp/co/evangelion/nervagentapps/alarm/k;
.super Ljp/co/evangelion/nervagentapps/f/a;


# instance fields
.field private f:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/f/a;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/k;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/k;->f:Ljava/lang/String;

    return-object v0
.end method

.method public final a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/k;->f:Ljava/lang/String;

    return-void
.end method
