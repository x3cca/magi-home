.class public Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;
.super Landroid/app/Service;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;


# static fields
.field static a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

.field private static final d:[J


# instance fields
.field private A:Landroid/telephony/TelephonyManager;

.field private B:I

.field private C:Z

.field private D:Ljava/lang/Integer;

.field private E:Ljava/lang/Integer;

.field private F:Landroid/telephony/PhoneStateListener;

.field private final G:Landroid/content/BroadcastReceiver;

.field private final H:Landroid/content/BroadcastReceiver;

.field private final I:Ljava/lang/Runnable;

.field private J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

.field private K:I

.field private b:Ljava/lang/Integer;

.field private c:Landroid/os/Vibrator;

.field private e:Landroid/media/MediaPlayer;

.field private f:Landroid/media/AudioManager;

.field private g:Ljava/lang/String;

.field private h:I

.field private i:Ljp/co/evangelion/nervagentapps/f/a;

.field private j:Ljp/co/evangelion/nervagentapps/f/x;

.field private k:I

.field private l:Ljava/util/Date;

.field private m:I

.field private n:Landroid/os/Handler;

.field private o:Ljava/util/Timer;

.field private p:Landroid/os/Handler;

.field private q:I

.field private r:Landroid/os/PowerManager$WakeLock;

.field private s:Z

.field private t:Ljp/co/evangelion/nervagentapps/f/b;

.field private u:Ljp/co/evangelion/nervagentapps/f/f;

.field private v:I

.field private w:Ljp/co/evangelion/nervagentapps/g/a/a;

.field private x:Landroid/media/MediaPlayer;

.field private y:Landroid/media/MediaPlayer;

.field private z:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x2

    new-array v0, v0, [J

    fill-array-data v0, :array_c

    sput-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->d:[J

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    return-void

    :array_c
    .array-data 8
        0x1f4
        0x1f4
    .end array-data
.end method

.method public constructor <init>()V
    .registers 4

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->c:Landroid/os/Vibrator;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->e:Landroid/media/MediaPlayer;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->f:Landroid/media/AudioManager;

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h:I

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i:Ljp/co/evangelion/nervagentapps/f/a;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->j:Ljp/co/evangelion/nervagentapps/f/x;

    iput v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->k:I

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->l:Ljava/util/Date;

    const/16 v0, 0xa

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->m:I

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->n:Landroid/os/Handler;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o:Ljava/util/Timer;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->p:Landroid/os/Handler;

    const v0, 0x1b7740

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->q:I

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->r:Landroid/os/PowerManager$WakeLock;

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->s:Z

    iput v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->z:Landroid/content/Context;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->A:Landroid/telephony/TelephonyManager;

    iput v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->B:I

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->C:Z

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->D:Ljava/lang/Integer;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->E:Ljava/lang/Integer;

    new-instance v0, Ljp/co/evangelion/nervagentapps/alarmservice/b;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/alarmservice/b;-><init>(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->F:Landroid/telephony/PhoneStateListener;

    new-instance v0, Ljp/co/evangelion/nervagentapps/alarmservice/c;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/alarmservice/c;-><init>(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->G:Landroid/content/BroadcastReceiver;

    new-instance v0, Ljp/co/evangelion/nervagentapps/alarmservice/d;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/alarmservice/d;-><init>(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->H:Landroid/content/BroadcastReceiver;

    new-instance v0, Ljp/co/evangelion/nervagentapps/alarmservice/e;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/alarmservice/e;-><init>(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->I:Ljava/lang/Runnable;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    const/4 v0, 0x3

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->K:I

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->B:I

    return v0
.end method

.method private a(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-nez p1, :cond_6

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object p1

    :cond_6
    return-object p1
.end method

.method private a(I)V
    .registers 6

    iput p1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->K:I

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    if-nez v0, :cond_7

    :goto_6
    return-void

    :cond_7
    :try_start_7
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    invoke-interface {v0, p1}, Ljp/co/evangelion/nervagentapps/alarmservice/i;->a(I)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_c} :catch_d

    goto :goto_6

    :catch_d
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStartAnimation : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    goto :goto_6
.end method

.method private a(IZ)V
    .registers 8

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->k()V

    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "android.resource://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_2b
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    invoke-direct {p0, v1, v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Landroid/media/MediaPlayer;Ljava/lang/String;)V
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_30} :catch_55

    :goto_30
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    :try_start_40
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Landroid/media/MediaPlayer;)V
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_40 .. :try_end_45} :catch_6f

    :goto_45
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v4, v4}, Landroid/media/MediaPlayer;->setVolume(FF)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    return-void

    :catch_55
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startSE:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_30

    :catch_6f
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startSE prepare:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_45
.end method

.method private static a(Landroid/media/MediaPlayer;)V
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->prepare()V
    :try_end_4
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_4} :catch_c
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_4} :catch_2a

    :goto_4
    if-eqz v0, :cond_48

    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_c
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IllegalArgumentException:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :catch_2a
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IOException:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_48
    return-void
.end method

.method private a(Landroid/media/MediaPlayer;Ljava/lang/String;)V
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1, p0, v1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_8} :catch_10
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_8} :catch_2e
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_8} :catch_4c
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_8} :catch_6a

    :goto_8
    if-eqz v0, :cond_88

    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_10
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IllegalArgumentException:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :catch_2e
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SecurityException:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :catch_4c
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IllegalStateException:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :catch_6a
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IOException:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_88
    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;I)V
    .registers 2

    iput p1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->B:I

    return-void
.end method

.method private a(Z)V
    .registers 6

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    if-nez v0, :cond_5

    :goto_4
    return-void

    :cond_5
    :try_start_5
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->D:Ljava/lang/Integer;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->E:Ljava/lang/Integer;

    invoke-interface {v0, v1, v2, v3, p1}, Ljp/co/evangelion/nervagentapps/alarmservice/i;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_10} :catch_11

    goto :goto_4

    :catch_11
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStartAnimation : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    goto :goto_4
.end method

.method static a()Z
    .registers 1

    sget-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x1

    goto :goto_5
.end method

.method static synthetic a(Landroid/content/Context;)Z
    .registers 3

    const-string v0, "phone"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    const/4 v1, 0x0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result v0

    packed-switch v0, :pswitch_data_16

    move v0, v1

    :goto_11
    return v0

    :pswitch_12
    move v0, v1

    goto :goto_11

    :pswitch_14
    const/4 v0, 0x1

    goto :goto_11

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_12
        :pswitch_14
        :pswitch_14
    .end packed-switch
.end method

.method static a(Ljp/co/evangelion/nervagentapps/alarmservice/i;)Z
    .registers 6

    const/4 v1, 0x0

    const/4 v0, 0x1

    const-string v2, "AlarmService"

    monitor-enter v2

    :try_start_5
    sget-object v3, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    if-eqz v3, :cond_33

    sget-object v3, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    iput-object p0, v3, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->d()I

    move-result v3

    if-ne v0, v3, :cond_23

    sget-object v3, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    iget-boolean v4, v3, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->C:Z

    if-eqz v4, :cond_1e

    iget-object v4, v3, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    if-eqz v4, :cond_1e

    move v1, v0

    :cond_1e
    invoke-direct {v3, v1}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Z)V

    :cond_21
    :goto_21
    monitor-exit v2

    :goto_22
    return v0

    :cond_23
    const/4 v1, 0x2

    invoke-static {}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->d()I

    move-result v3

    if-ne v1, v3, :cond_21

    sget-object v1, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-direct {v1}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->q()V
    :try_end_2f
    .catchall {:try_start_5 .. :try_end_2f} :catchall_30

    goto :goto_21

    :catchall_30
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_33
    monitor-exit v2

    move v0, v1

    goto :goto_22
.end method

.method static synthetic b(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->f()V

    return-void
.end method

.method static b()Z
    .registers 3

    const-string v1, "AlarmService"

    monitor-enter v1

    :try_start_3
    sget-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    if-eqz v0, :cond_f

    sget-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->f()V

    monitor-exit v1

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const-string v0, "AlarmService"

    const-string v2, "already alarm service finished."

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v1
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_19

    const/4 v0, 0x0

    goto :goto_e

    :catchall_19
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private b(Ljava/lang/String;)Z
    .registers 7

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    if-nez v2, :cond_7

    :goto_6
    return v0

    :cond_7
    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    :goto_9
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    iget v3, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/g/a/a;->a(I)[Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_38

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Label not found :"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", sessNo:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :cond_38
    aget-object v3, v2, v0

    const-string v4, "[[LABEL]]"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4f

    array-length v3, v2

    if-le v3, v1, :cond_4f

    aget-object v2, v2, v1

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    move v0, v1

    goto :goto_6

    :cond_4f
    iget v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    goto :goto_9
.end method

.method static b(Ljp/co/evangelion/nervagentapps/alarmservice/i;)Z
    .registers 4

    const-string v1, "AlarmService"

    monitor-enter v1

    :try_start_3
    sget-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    if-eqz v0, :cond_15

    sget-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    if-ne v0, p0, :cond_15

    sget-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    const/4 v2, 0x0

    iput-object v2, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    monitor-exit v1
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_18

    const/4 v0, 0x1

    :goto_14
    return v0

    :cond_15
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_14

    :catchall_18
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static synthetic c(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o()V

    return-void
.end method

.method static c()Z
    .registers 5

    const/4 v4, 0x2

    const/4 v0, 0x0

    const-string v1, "AlarmService"

    monitor-enter v1

    :try_start_5
    sget-object v2, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    if-eqz v2, :cond_82

    sget-object v2, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->k:I

    const/16 v3, 0xa

    if-ge v2, v3, :cond_7b

    sget-object v2, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->K:I

    if-ne v4, v2, :cond_25

    const-string v2, "AlarmService"

    const-string v3, "already SNOOZE status."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v2, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-direct {v2}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->q()V

    monitor-exit v1

    :goto_24
    return v0

    :cond_25
    sget-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    iget-object v2, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o:Ljava/util/Timer;

    if-eqz v2, :cond_33

    iget-object v2, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o:Ljava/util/Timer;

    invoke-virtual {v2}, Ljava/util/Timer;->cancel()V

    const/4 v2, 0x0

    iput-object v2, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o:Ljava/util/Timer;

    :cond_33
    iget-object v2, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->n:Landroid/os/Handler;

    iget-object v3, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->I:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->l()V

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->k()V

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h()V

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->n()V

    iget v2, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->k:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->k:I

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    iput-object v2, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->l:Ljava/util/Date;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->e()Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v2

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/x;->f()Ljp/co/evangelion/nervagentapps/f/a/b;

    move-result-object v2

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/a/b;->a()I

    move-result v2

    mul-int/lit8 v2, v2, 0x3c

    iput v2, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->m:I

    iget v2, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->m:I

    add-int/lit8 v2, v2, 0x1

    new-instance v3, Landroid/content/Intent;

    const-string v4, "jp.co.evangelion.nervagentapps.receiver change alarm mode"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v3, v2}, Ljp/co/evangelion/nervagentapps/alarmservice/a;->a(Landroid/content/Context;Landroid/content/Intent;I)Z

    const/4 v2, 0x2

    invoke-direct {v0, v2}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(I)V

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->q()V

    :goto_78
    monitor-exit v1

    const/4 v0, 0x1

    goto :goto_24

    :cond_7b
    invoke-static {}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->b()Z
    :try_end_7e
    .catchall {:try_start_5 .. :try_end_7e} :catchall_7f

    goto :goto_78

    :catchall_7f
    move-exception v0

    monitor-exit v1

    throw v0

    :cond_82
    :try_start_82
    const-string v2, "AlarmService"

    const-string v3, "alarmSnooze : mMe null!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v1
    :try_end_8a
    .catchall {:try_start_82 .. :try_end_8a} :catchall_7f

    goto :goto_24
.end method

.method static d()I
    .registers 2

    const-string v1, "AlarmService"

    monitor-enter v1

    :try_start_3
    sget-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    if-eqz v0, :cond_d

    sget-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    iget v0, v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->K:I

    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_10

    :goto_c
    return v0

    :cond_d
    monitor-exit v1

    const/4 v0, 0x3

    goto :goto_c

    :catchall_10
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static synthetic d(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h:I

    return v0
.end method

.method static synthetic e(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->k:I

    return v0
.end method

.method private e()Ljp/co/evangelion/nervagentapps/f/x;
    .registers 2

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->a()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->j:Ljp/co/evangelion/nervagentapps/f/x;

    if-nez v0, :cond_16

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/x;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/x;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->j:Ljp/co/evangelion/nervagentapps/f/x;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->j:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervagentapps/f/x;->a(Landroid/content/Context;)V

    :cond_16
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->j:Ljp/co/evangelion/nervagentapps/f/x;

    :goto_18
    return-object v0

    :cond_19
    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->c()Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    goto :goto_18
.end method

.method static synthetic f(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    return-object v0
.end method

.method private f()V
    .registers 2

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->b:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Service;->stopSelf(I)V

    return-void
.end method

.method private g()V
    .registers 6

    const/4 v2, 0x0

    const/4 v1, -0x1

    const/4 v4, 0x0

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->s:Z

    if-eqz v0, :cond_8

    :cond_7
    :goto_7
    return-void

    :cond_8
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(I)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->m()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o:Ljava/util/Timer;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    iput-object v4, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o:Ljava/util/Timer;

    :cond_1a
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->n()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->G:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->H:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h:I

    if-eq v0, v1, :cond_37

    iput v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h:I

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->A:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->F:Landroid/telephony/PhoneStateListener;

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    :cond_37
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->n:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->I:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->l()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->k()V

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->C:Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    if-eqz v0, :cond_51

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/a/a;->d()V

    iput-object v4, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    :cond_51
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->s:Z

    invoke-static {p0}, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->b(Landroid/content/Context;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    if-eqz v0, :cond_7

    :try_start_5b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/i;->b()V
    :try_end_60
    .catch Ljava/lang/Throwable; {:try_start_5b .. :try_end_60} :catch_61

    goto :goto_7

    :catch_61
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStartAnimation : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iput-object v4, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    goto :goto_7
.end method

.method static synthetic g(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i()V

    return-void
.end method

.method private h()V
    .registers 3

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->c:Landroid/os/Vibrator;

    if-eqz v0, :cond_c

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->c:Landroid/os/Vibrator;

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->c:Landroid/os/Vibrator;

    :cond_c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->e:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->e:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->e:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->e:Landroid/media/MediaPlayer;

    :cond_1c
    return-void
.end method

.method static synthetic h(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->j()V

    return-void
.end method

.method static synthetic i(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)Landroid/os/Handler;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->p:Landroid/os/Handler;

    return-object v0
.end method

.method private i()V
    .registers 7

    const/4 v5, 0x4

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h:I

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    invoke-static {p0, v0, v3}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a(Landroid/content/Context;ILjava/lang/String;)V

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(I)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f080003

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->a(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->n:Landroid/os/Handler;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->I:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->m()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->r:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_41

    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const v3, 0x3000000a

    const-string v4, "AlarmService"

    invoke-virtual {v0, v3, v4}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->r:Landroid/os/PowerManager$WakeLock;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->r:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    :cond_41
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->k()Z

    move-result v0

    if-eqz v0, :cond_5a

    const-string v0, "vibrator"

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->c:Landroid/os/Vibrator;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->c:Landroid/os/Vibrator;

    sget-object v3, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->d:[J

    invoke-virtual {v0, v3, v1}, Landroid/os/Vibrator;->vibrate([JI)V

    :cond_5a
    iput v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->f:Landroid/media/AudioManager;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->f:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0

    packed-switch v0, :pswitch_data_c4

    move v0, v1

    :goto_70
    if-eqz v0, :cond_7c

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->e()Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->d()Z

    move-result v0

    if-eqz v0, :cond_c1

    :cond_7c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->f:Landroid/media/AudioManager;

    invoke-virtual {v0, v5}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->e()Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v2

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/x;->e()Ljp/co/evangelion/nervagentapps/f/a/d;

    move-result-object v2

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/a/d;->a()I

    move-result v2

    mul-int/2addr v0, v2

    sget-object v2, Ljp/co/evangelion/nervagentapps/f/a/d;->a:Ljp/co/evangelion/nervagentapps/f/a/d;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/a/d;->a()I

    move-result v2

    div-int/2addr v0, v2

    :goto_96
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->f:Landroid/media/AudioManager;

    invoke-virtual {v2, v5, v0, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->k()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->j()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o:Ljava/util/Timer;

    if-eqz v0, :cond_aa

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    :cond_aa
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o:Ljava/util/Timer;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o:Ljava/util/Timer;

    new-instance v1, Ljp/co/evangelion/nervagentapps/alarmservice/f;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/alarmservice/f;-><init>(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V

    iget v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->q:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void

    :pswitch_bf
    move v0, v2

    goto :goto_70

    :cond_c1
    move v0, v1

    goto :goto_96

    nop

    :pswitch_data_c4
    .packed-switch 0x0
        :pswitch_bf
        :pswitch_bf
    .end packed-switch
.end method

.method private j()V
    .registers 9

    const/4 v4, 0x0

    const/4 v7, 0x2

    const/4 v2, 0x0

    const/4 v1, 0x1

    monitor-enter p0

    :try_start_5
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    if-nez v0, :cond_81

    iput-object p0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->z:Landroid/content/Context;

    const v0, 0x7f050018

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(IZ)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Z)V

    monitor-exit p0

    :goto_17
    return-void

    :cond_18
    const-string v5, "[[PLAY]]"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->l()V

    array-length v0, v3

    if-le v0, v1, :cond_ea

    const/4 v0, 0x1

    aget-object v0, v3, v0

    if-eqz v0, :cond_ea

    const/4 v0, 0x1

    aget-object v0, v3, v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_ea

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    const/4 v5, 0x1

    aget-object v5, v3, v5

    invoke-static {p0, v0, v5}, Ljp/co/evangelion/nervagentapps/a/f;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->D:Ljava/lang/Integer;

    :goto_43
    array-length v0, v3

    if-le v0, v7, :cond_ef

    const/4 v0, 0x2

    aget-object v0, v3, v0

    if-eqz v0, :cond_ef

    const/4 v0, 0x2

    aget-object v0, v3, v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_ef

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->D:Ljava/lang/Integer;

    if-eqz v0, :cond_ef

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->C:Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    const/4 v5, 0x2

    aget-object v5, v3, v5

    invoke-static {p0, v0, v5}, Ljp/co/evangelion/nervagentapps/a/f;->c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->E:Ljava/lang/Integer;

    :goto_6a
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x3

    :goto_70
    array-length v6, v3

    if-lt v0, v6, :cond_f7

    invoke-static {v5}, Ljp/co/evangelion/nervagentapps/a/f;->a(Ljava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_10c

    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    :cond_81
    :goto_81
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    if-nez v0, :cond_a4

    move-object v3, v4

    :goto_86
    if-nez v3, :cond_ba

    const-string v0, "AlarmService"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Finish main script session no: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit p0
    :try_end_9f
    .catchall {:try_start_5 .. :try_end_9f} :catchall_a1

    goto/16 :goto_17

    :catchall_a1
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_a4
    :goto_a4
    :try_start_a4
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    iget v3, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    invoke-virtual {v0, v3}, Ljp/co/evangelion/nervagentapps/g/a/a;->a(I)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b8

    array-length v3, v0

    if-nez v3, :cond_b8

    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    goto :goto_a4

    :cond_b8
    move-object v3, v0

    goto :goto_86

    :cond_ba
    const/4 v0, 0x0

    aget-object v0, v3, v0

    const-string v5, "[[SE]]"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_18

    const/4 v0, 0x1

    aget-object v0, v3, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_e8

    move v0, v1

    :goto_d3
    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->z:Landroid/content/Context;

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    const/4 v6, 0x2

    aget-object v3, v3, v6

    invoke-static {p0, v5, v3}, Ljp/co/evangelion/nervagentapps/a/f;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-direct {p0, v3, v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(IZ)V

    :cond_e1
    :goto_e1
    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    goto :goto_81

    :cond_e8
    move v0, v2

    goto :goto_d3

    :cond_ea
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->D:Ljava/lang/Integer;

    goto/16 :goto_43

    :cond_ef
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->C:Z

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->E:Ljava/lang/Integer;

    goto/16 :goto_6a

    :cond_f7
    aget-object v6, v3, v0

    if-eqz v6, :cond_108

    aget-object v6, v3, v0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_108

    aget-object v6, v3, v0

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_108
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_70

    :cond_10c
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->z:Landroid/content/Context;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    invoke-static {p0, v1, v0}, Ljp/co/evangelion/nervagentapps/a/f;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->l()V

    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "android.resource://"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_13c
    .catchall {:try_start_a4 .. :try_end_13c} :catchall_a1

    move-result-object v0

    :try_start_13d
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    invoke-direct {p0, v1, v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Landroid/media/MediaPlayer;Ljava/lang/String;)V
    :try_end_142
    .catch Ljava/lang/Throwable; {:try_start_13d .. :try_end_142} :catch_17d
    .catchall {:try_start_13d .. :try_end_142} :catchall_a1

    :goto_142
    :try_start_142
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V
    :try_end_152
    .catchall {:try_start_142 .. :try_end_152} :catchall_a1

    :try_start_152
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Landroid/media/MediaPlayer;)V
    :try_end_157
    .catch Ljava/lang/Throwable; {:try_start_152 .. :try_end_157} :catch_197
    .catchall {:try_start_152 .. :try_end_157} :catchall_a1

    :goto_157
    :try_start_157
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->C:Z

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_174

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    :cond_174
    :goto_174
    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->v:I

    monitor-exit p0

    goto/16 :goto_17

    :catch_17d
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setSpeakMedia:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_142

    :catch_197
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setSpeakMedia prepare:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_157

    :cond_1b1
    const-string v5, "[[WAIT]]"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1d4

    const/4 v0, 0x1

    aget-object v0, v3, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->n:Landroid/os/Handler;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->I:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->n:Landroid/os/Handler;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->I:Ljava/lang/Runnable;

    int-to-long v3, v0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_174

    :cond_1d4
    const-string v5, "[[LABEL]]"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e1

    const-string v5, "[[GOTO]]"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1ec

    const/4 v0, 0x1

    aget-object v0, v3, v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->b(Ljava/lang/String;)Z

    goto/16 :goto_e1

    :cond_1ec
    const-string v3, "AlarmService"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Unknown command Tag :"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_200
    .catchall {:try_start_157 .. :try_end_200} :catchall_a1

    goto/16 :goto_e1
.end method

.method private k()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    :cond_11
    return-void
.end method

.method private l()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->x:Landroid/media/MediaPlayer;

    :cond_11
    return-void
.end method

.method private m()V
    .registers 3

    new-instance v0, Landroid/content/Intent;

    const-string v1, "jp.co.evangelion.nervagentapps.receiver change alarm mode"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Ljp/co/evangelion/nervagentapps/alarmservice/a;->a(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method private n()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->r:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_5

    :goto_4
    return-void

    :cond_5
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->r:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->r:Landroid/os/PowerManager$WakeLock;

    goto :goto_4
.end method

.method private o()V
    .registers 9

    const/4 v7, 0x0

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->e()Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->f()Ljp/co/evangelion/nervagentapps/f/a/b;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/b;->a()I

    move-result v0

    if-nez v0, :cond_13

    const/16 v0, 0xa

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->k:I

    :cond_13
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->j()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v0

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/f/a/a;->b(Ljp/co/evangelion/nervagentapps/f/a/a;)Z

    move-result v1

    if-eqz v1, :cond_27

    iput-object p0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->z:Landroid/content/Context;

    iput-object v7, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    :goto_23
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i()V

    return-void

    :cond_27
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    if-nez v1, :cond_37

    const-string v0, "AlarmService"

    const-string v1, "no set apk, set default sound "

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->z:Landroid/content/Context;

    iput-object v7, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    goto :goto_23

    :cond_37
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    invoke-static {p0, v1}, Ljp/co/evangelion/nervagentapps/a/f;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->z:Landroid/content/Context;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->z:Landroid/content/Context;

    if-nez v1, :cond_5e

    iput-object p0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->z:Landroid/content/Context;

    iput-object v7, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    const-string v0, "AlarmService"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getTargetContext failed! : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    :cond_5e
    new-instance v1, Ljp/co/evangelion/nervagentapps/g/a/b;

    iget v2, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    invoke-direct {v1, v2}, Ljp/co/evangelion/nervagentapps/g/a/b;-><init>(I)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->z:Landroid/content/Context;

    const-string v3, "contents.ini"

    const-string v4, "SESSION"

    const-string v5, "ALARM_FILE"

    const-string v6, ""

    invoke-static {v2, v3, v4, v5, v6}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljp/co/evangelion/nervagentapps/g/a/b;->b(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/f/a/a;->a(Ljp/co/evangelion/nervagentapps/f/a/a;)Z

    move-result v2

    if-eqz v2, :cond_e8

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->j()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v0

    iget v0, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->u:Ljp/co/evangelion/nervagentapps/f/f;

    if-eqz v2, :cond_90

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->u:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v2

    if-eq v2, v0, :cond_c9

    :cond_90
    const/4 v2, -0x1

    if-eq v0, v2, :cond_a9

    new-instance v2, Ljp/co/evangelion/nervagentapps/f/h;

    invoke-direct {v2}, Ljp/co/evangelion/nervagentapps/f/h;-><init>()V

    new-instance v3, Ljp/co/evangelion/nervagentapps/f/f;

    invoke-direct {v3}, Ljp/co/evangelion/nervagentapps/f/f;-><init>()V

    invoke-virtual {v3, v0}, Ljp/co/evangelion/nervagentapps/f/f;->a(I)V

    invoke-virtual {v2, p0, v3}, Ljp/co/evangelion/nervagentapps/f/h;->a(Landroid/content/Context;Ljp/co/evangelion/nervagentapps/f/f;)Z

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->u:Ljp/co/evangelion/nervagentapps/f/f;

    :cond_a9
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->u:Ljp/co/evangelion/nervagentapps/f/f;

    if-nez v0, :cond_c9

    iput-object p0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->z:Landroid/content/Context;

    iput-object v7, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    const-string v0, "AlarmService"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getTargetContext failed! : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_23

    :cond_c9
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->u:Ljp/co/evangelion/nervagentapps/f/f;

    sget-object v2, Ljp/co/evangelion/nervagentapps/f/g;->c:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/g;)Z

    move-result v2

    if-eqz v2, :cond_e2

    sget-object v2, Ljp/co/evangelion/nervagentapps/f/g;->d:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/g;)Z

    move-result v0

    if-eqz v0, :cond_e6

    const/4 v0, 0x0

    :goto_dc
    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/g/a/b;->a(Z)Ljp/co/evangelion/nervagentapps/g/a/a;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    :cond_e2
    :goto_e2
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    goto/16 :goto_23

    :cond_e6
    const/4 v0, 0x1

    goto :goto_dc

    :cond_e8
    iget v0, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/g/a/b;->c(I)Ljp/co/evangelion/nervagentapps/g/a/a;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->w:Ljp/co/evangelion/nervagentapps/g/a/a;

    goto :goto_e2
.end method

.method private p()V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    if-nez v0, :cond_5

    :goto_4
    return-void

    :cond_5
    :try_start_5
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/i;->a()V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_4

    :catch_b
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStartAnimation : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    goto :goto_4
.end method

.method private q()V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    if-nez v0, :cond_5

    :goto_4
    return-void

    :cond_5
    :try_start_5
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->l:Ljava/util/Date;

    iget v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->m:I

    invoke-interface {v0, v1, v2}, Ljp/co/evangelion/nervagentapps/alarmservice/i;->a(Ljava/util/Date;I)V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_e} :catch_f

    goto :goto_4

    :catch_f
    move-exception v0

    const-string v1, "AlarmService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStartAnimation : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->J:Ljp/co/evangelion/nervagentapps/alarmservice/i;

    goto :goto_4
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 5

    const-string v0, "AlarmService"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onBind called : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->y:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_5

    :cond_4
    :goto_4
    return-void

    :cond_5
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->l()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->p()V

    const/4 v0, 0x1

    invoke-static {}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->d()I

    move-result v1

    if-ne v0, v1, :cond_4

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->j()V

    goto :goto_4
.end method

.method public onCreate()V
    .registers 4

    sput-object p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->G:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "jp.co.evangelion.nervagentapps.receiver.main_resume"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->H:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "jp.co.evangelion.nervagentapps.receiver change alarm mode"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/b;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/b;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->t:Ljp/co/evangelion/nervagentapps/f/b;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->t:Ljp/co/evangelion/nervagentapps/f/b;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervagentapps/f/b;->a(Landroid/content/Context;)V

    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->f:Landroid/media/AudioManager;

    return-void
.end method

.method public onDestroy()V
    .registers 2

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g()V

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
    .registers 7

    const-string v0, "AlarmService"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onError:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", extra:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->p()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->b:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Service;->stopSelf(I)V

    const/4 v0, 0x0

    return v0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 8

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v1, -0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->b:Ljava/lang/Integer;

    const-string v0, "PACKAGE_NAME"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    const-string v0, "ID"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h:I

    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h:I

    if-ne v0, v1, :cond_21

    invoke-virtual {p0, p3}, Landroid/app/Service;->stopSelf(I)V

    :goto_20
    :pswitch_20
    return v3

    :cond_21
    const-string v0, "SNOOZE"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->k:I

    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h:I

    if-eq v0, v1, :cond_95

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->t:Ljp/co/evangelion/nervagentapps/f/b;

    iget v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h:I

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/b;->a(I)Ljp/co/evangelion/nervagentapps/f/a;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i:Ljp/co/evangelion/nervagentapps/f/a;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->i()Ljp/co/evangelion/nervagentapps/f/a/g;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/g;->b()Z

    move-result v0

    if-eqz v0, :cond_65

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/a;->a(Z)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->a()Z

    move-result v0

    if-nez v0, :cond_90

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->t:Ljp/co/evangelion/nervagentapps/f/b;

    if-nez v0, :cond_5e

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/b;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/b;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->t:Ljp/co/evangelion/nervagentapps/f/b;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->t:Ljp/co/evangelion/nervagentapps/f/b;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervagentapps/f/b;->a(Landroid/content/Context;)V

    :cond_5e
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->t:Ljp/co/evangelion/nervagentapps/f/b;

    :goto_60
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i:Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/b;->b(Ljp/co/evangelion/nervagentapps/f/a;)Z

    :cond_65
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i:Ljp/co/evangelion/nervagentapps/f/a;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Ljp/co/evangelion/nervagentapps/alarmservice/a;->a(Landroid/content/Context;Ljp/co/evangelion/nervagentapps/f/a;Ljava/lang/String;)Z

    const-string v0, "phone"

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->A:Landroid/telephony/TelephonyManager;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->A:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->B:I

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->A:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->F:Landroid/telephony/PhoneStateListener;

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    iget v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->B:I

    packed-switch v0, :pswitch_data_aa

    :pswitch_8c
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->o()V

    goto :goto_20

    :cond_90
    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->e()Ljp/co/evangelion/nervagentapps/f/b;

    move-result-object v0

    goto :goto_60

    :cond_95
    invoke-virtual {p0, p3}, Landroid/app/Service;->stopSelf(I)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ID Error! id = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto/16 :goto_20

    :pswitch_data_aa
    .packed-switch 0x0
        :pswitch_8c
        :pswitch_20
        :pswitch_20
    .end packed-switch
.end method
