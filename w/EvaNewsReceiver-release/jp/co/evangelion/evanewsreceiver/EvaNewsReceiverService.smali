.class public Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;
.super Landroid/app/Service;


# static fields
.field private static a:I

.field private static b:I

.field private static e:Landroid/graphics/Typeface;


# instance fields
.field private c:Z

.field private d:Z

.field private f:Ljp/co/evangelion/evanewsreceiver/b;

.field private g:I

.field private h:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const v0, 0xa4cb80

    sput v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a:I

    const/4 v0, 0x0

    sput v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->e:Landroid/graphics/Typeface;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    iput-boolean v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->c:Z

    iput-boolean v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->d:Z

    const/16 v0, 0x64

    iput v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->g:I

    new-instance v0, Ljp/co/evangelion/evanewsreceiver/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/evanewsreceiver/a;-><init>(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)V

    iput-object v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->h:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic a(I)I
    .registers 1

    sput p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    return p0
.end method

.method static synthetic a(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;I)I
    .registers 2

    iput p1, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->g:I

    return p1
.end method

.method static synthetic a(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)Ljp/co/evangelion/evanewsreceiver/b;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    return-object v0
.end method

.method static synthetic a(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;Ljp/co/evangelion/evanewsreceiver/b;)Ljp/co/evangelion/evanewsreceiver/b;
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    return-object p1
.end method

.method private a()V
    .registers 2

    sget v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    if-nez v0, :cond_12

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    invoke-static {}, Ljp/co/evangelion/evanewsreceiver/b;->a()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_c
    sput v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b()V

    return-void

    :cond_12
    sget v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    goto :goto_c
.end method

.method private a(J)V
    .registers 8

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f()Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    const/4 v2, 0x3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    add-long/2addr v3, p1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    return-void
.end method

.method static synthetic b(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->g:I

    return v0
.end method

.method private b()V
    .registers 5

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->e:Landroid/graphics/Typeface;

    invoke-direct {v2, v0, v1, v3}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    :try_start_f
    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    sget v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    invoke-static {v0}, Ljp/co/evangelion/evanewsreceiver/b;->a(I)Ljp/co/evangelion/evanewsreceiver/c;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->a(Ljp/co/evangelion/evanewsreceiver/c;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1a} :catch_44

    :goto_1a
    const-string v0, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_CLICK"

    const v3, 0x7f090002

    invoke-virtual {v2, v0, v3}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->a(Ljava/lang/String;I)V

    const-string v0, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_LEFT"

    const v3, 0x7f090003

    invoke-virtual {v2, v0, v3}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->a(Ljava/lang/String;I)V

    const-string v0, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_RIGHT"

    const v3, 0x7f090004

    invoke-virtual {v2, v0, v3}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->a(Ljava/lang/String;I)V

    new-instance v0, Landroid/content/ComponentName;

    const-class v3, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverProvider;

    invoke-direct {v0, v1, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {v1, v0, v2}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    invoke-static {}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->a()V

    return-void

    :catch_44
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1a
.end method

.method private c()V
    .registers 8

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_NEXT"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x0

    const/high16 v3, 0x8000000

    invoke-static {v0, v2, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string v4, "alarm"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    const/4 v4, 0x1

    const-wide/16 v5, 0x2710

    add-long/2addr v2, v5

    invoke-virtual {v0, v4, v2, v3, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    return-void
.end method

.method static synthetic c(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a()V

    return-void
.end method

.method private d()V
    .registers 5

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_NEXT"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x0

    const/high16 v3, 0x8000000

    invoke-static {v0, v2, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method

.method static synthetic d(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->c()V

    return-void
.end method

.method private e()V
    .registers 4

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f()Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method

.method static synthetic e(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->d()V

    return-void
.end method

.method private f()Landroid/app/PendingIntent;
    .registers 5

    const/4 v3, 0x0

    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_ALARM_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v3, v0, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method static synthetic f(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->e()V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .registers 4

    new-instance v0, Landroid/os/StrictMode$ThreadPolicy$Builder;

    invoke-direct {v0}, Landroid/os/StrictMode$ThreadPolicy$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/os/StrictMode$ThreadPolicy$Builder;->permitNetwork()Landroid/os/StrictMode$ThreadPolicy$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/StrictMode$ThreadPolicy$Builder;->build()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v0

    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    const/16 v0, 0x64

    iput v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->g:I

    sget-object v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->e:Landroid/graphics/Typeface;

    if-nez v0, :cond_2f

    :try_start_18
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "jp.co.evangelion.nervhome"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "HelveticaNeueLTPro-Cn.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->e:Landroid/graphics/Typeface;
    :try_end_2f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_18 .. :try_end_2f} :catch_30

    :cond_2f
    :goto_2f
    return-void

    :catch_30
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_2f
.end method

.method public onDestroy()V
    .registers 3

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->d()V

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->e()V

    :try_start_6
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->h:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_f} :catch_13

    :goto_f
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void

    :catch_13
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_f
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 8

    const/4 v1, 0x0

    :try_start_1
    invoke-super {p0, p1, p3}, Landroid/app/Service;->onStart(Landroid/content/Intent;I)V

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    if-eqz v2, :cond_1b

    const-string v2, "Eva News Receiver"

    iget-object v3, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    invoke-static {}, Ljp/co/evangelion/evanewsreceiver/b;->b()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    iget-object v2, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    if-eqz v2, :cond_27

    iget-object v2, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    invoke-static {}, Ljp/co/evangelion/evanewsreceiver/b;->b()Z

    move-result v2

    if-nez v2, :cond_3c

    :cond_27
    new-instance v2, Ljp/co/evangelion/evanewsreceiver/b;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Ljp/co/evangelion/evanewsreceiver/b;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    iget-object v2, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    invoke-static {}, Ljp/co/evangelion/evanewsreceiver/b;->a()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    sput v2, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    :cond_3c
    const-string v2, "Eva News Receiver"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_77

    const-string v2, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_CLICK"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_77

    iget-boolean v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->c:Z

    if-nez v0, :cond_76

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    sget v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    invoke-static {v0}, Ljp/co/evangelion/evanewsreceiver/b;->a(I)Ljp/co/evangelion/evanewsreceiver/c;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/evanewsreceiver/c;->d()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v0, 0x10000000

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v2}, Landroid/content/ContextWrapper;->startActivity(Landroid/content/Intent;)V

    :cond_76
    :goto_76
    return v1

    :cond_77
    if-eqz v0, :cond_8a

    const-string v2, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_RIGHT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8a

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a()V

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->d()V

    goto :goto_76

    :catch_88
    move-exception v0

    goto :goto_76

    :cond_8a
    if-eqz v0, :cond_b1

    const-string v2, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_LEFT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b1

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    invoke-static {}, Ljp/co/evangelion/evanewsreceiver/b;->a()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sget v2, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    if-ne v0, v2, :cond_aa

    move v0, v1

    :goto_a1
    sput v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b()V

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->d()V

    goto :goto_76

    :cond_aa
    sget v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    goto :goto_a1

    :cond_b1
    if-eqz v0, :cond_e0

    const-string v2, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_ALARM_ACTION"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e0

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    new-instance v0, Ljp/co/evangelion/evanewsreceiver/b;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Ljp/co/evangelion/evanewsreceiver/b;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    invoke-static {}, Ljp/co/evangelion/evanewsreceiver/b;->a()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sput v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b:I

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b()V

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->e()V

    sget v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a:I

    int-to-long v2, v0

    invoke-direct {p0, v2, v3}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a(J)V

    goto :goto_76

    :cond_e0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_NEXT"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->h:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    if-eqz v0, :cond_76

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f:Ljp/co/evangelion/evanewsreceiver/b;

    invoke-static {}, Ljp/co/evangelion/evanewsreceiver/b;->b()Z

    move-result v0

    if-eqz v0, :cond_76

    iget v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->g:I

    if-lez v0, :cond_76

    iget v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->g:I

    add-int/lit8 v0, v0, -0xa

    iput v0, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->g:I

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->c()V

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b()V

    invoke-direct {p0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->e()V

    sget v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a:I

    int-to-long v2, v0

    invoke-direct {p0, v2, v3}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a(J)V
    :try_end_122
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_122} :catch_88

    goto/16 :goto_76
.end method
