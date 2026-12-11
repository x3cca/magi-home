.class final Ljp/co/evangelion/nervhome/j;
.super Ljava/lang/Object;


# static fields
.field private static final e:Ljava/lang/Object;

.field private static f:I

.field private static g:Ljp/co/evangelion/nervhome/j;


# instance fields
.field a:I

.field b:I

.field c:I

.field d:I

.field private h:Ljp/co/evangelion/nervhome/j;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervhome/j;->e:Ljava/lang/Object;

    const/4 v0, 0x0

    sput v0, Ljp/co/evangelion/nervhome/j;->f:I

    return-void
.end method

.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a()Ljp/co/evangelion/nervhome/j;
    .registers 3

    sget-object v1, Ljp/co/evangelion/nervhome/j;->e:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    sget-object v0, Ljp/co/evangelion/nervhome/j;->g:Ljp/co/evangelion/nervhome/j;

    if-nez v0, :cond_e

    new-instance v0, Ljp/co/evangelion/nervhome/j;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/j;-><init>()V

    monitor-exit v1

    :goto_d
    return-object v0

    :cond_e
    sget-object v0, Ljp/co/evangelion/nervhome/j;->g:Ljp/co/evangelion/nervhome/j;

    iget-object v2, v0, Ljp/co/evangelion/nervhome/j;->h:Ljp/co/evangelion/nervhome/j;

    sput-object v2, Ljp/co/evangelion/nervhome/j;->g:Ljp/co/evangelion/nervhome/j;

    sget v2, Ljp/co/evangelion/nervhome/j;->f:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Ljp/co/evangelion/nervhome/j;->f:I

    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1c

    goto :goto_d

    :catchall_1c
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method final b()V
    .registers 4

    sget-object v1, Ljp/co/evangelion/nervhome/j;->e:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    sget v0, Ljp/co/evangelion/nervhome/j;->f:I

    const/16 v2, 0x64

    if-ge v0, v2, :cond_15

    sget v0, Ljp/co/evangelion/nervhome/j;->f:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ljp/co/evangelion/nervhome/j;->f:I

    sget-object v0, Ljp/co/evangelion/nervhome/j;->g:Ljp/co/evangelion/nervhome/j;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/j;->h:Ljp/co/evangelion/nervhome/j;

    sput-object p0, Ljp/co/evangelion/nervhome/j;->g:Ljp/co/evangelion/nervhome/j;

    :cond_15
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_17

    return-void

    :catchall_17
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VacantCell[x="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Ljp/co/evangelion/nervhome/j;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervhome/j;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", spanX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervhome/j;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", spanY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervhome/j;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
