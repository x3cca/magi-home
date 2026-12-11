.class public final Ljp/co/evangelion/nervagentapps/a/e;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljp/co/evangelion/nervagentapps/a/e;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/e;->a:Ljp/co/evangelion/nervagentapps/a/e;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Ljp/co/evangelion/nervagentapps/a/e;
    .registers 2

    const-string v1, "TimeManager"

    monitor-enter v1

    :try_start_3
    sget-object v0, Ljp/co/evangelion/nervagentapps/a/e;->a:Ljp/co/evangelion/nervagentapps/a/e;

    if-nez v0, :cond_e

    new-instance v0, Ljp/co/evangelion/nervagentapps/a/e;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/a/e;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/e;->a:Ljp/co/evangelion/nervagentapps/a/e;

    :cond_e
    monitor-exit v1
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_12

    sget-object v0, Ljp/co/evangelion/nervagentapps/a/e;->a:Ljp/co/evangelion/nervagentapps/a/e;

    return-object v0

    :catchall_12
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static b()Landroid/text/format/Time;
    .registers 2

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    new-instance v1, Landroid/text/format/Time;

    invoke-virtual {v0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/text/format/Time;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/text/format/Time;->setToNow()V

    return-object v1
.end method
