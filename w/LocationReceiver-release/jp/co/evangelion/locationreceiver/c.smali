.class public final Ljp/co/evangelion/locationreceiver/c;
.super Ljava/lang/Object;


# instance fields
.field public a:D

.field public b:D

.field public c:D

.field public d:D

.field public e:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    const-wide/16 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide v0, p0, Ljp/co/evangelion/locationreceiver/c;->a:D

    iput-wide v0, p0, Ljp/co/evangelion/locationreceiver/c;->b:D

    iput-wide v0, p0, Ljp/co/evangelion/locationreceiver/c;->c:D

    iput-wide v0, p0, Ljp/co/evangelion/locationreceiver/c;->d:D

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/locationreceiver/c;->e:Z

    return-void
.end method
