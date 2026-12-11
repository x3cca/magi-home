.class public Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;
.super Landroid/app/Service;


# instance fields
.field private a:Landroid/widget/RemoteViews;

.field private b:Ljava/lang/String;

.field private c:I

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:J


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x7

    iput v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->c:I

    const-string v0, "6669658384"

    iput-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->d:Ljava/lang/String;

    const-string v0, "D904"

    iput-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->e:Ljava/lang/String;

    iget-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->e:Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->f:Ljava/lang/String;

    const-string v0, "4004"

    iput-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->g:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->h:J

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    const/4 v0, 0x0

    return-object v0
.end method

.method public onStart(Landroid/content/Intent;I)V
    .registers 12

    :try_start_0
    new-instance v1, Landroid/content/ComponentName;

    const-class v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;

    invoke-direct {v1, p0, v0}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    new-instance v0, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f030001

    invoke-direct {v0, v3, v4}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->a:Landroid/widget/RemoteViews;

    iget-object v3, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->a:Landroid/widget/RemoteViews;

    const v4, 0x7f060001

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v5, "android_id"
    invoke-static {v0, v5}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const/4 v5, 0x4
    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    const/16 v5, 0x10
    invoke-static {v0, v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J
    move-result-wide v5
    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->b:Ljava/lang/String;

    iget-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v5, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->b:Ljava/lang/String;

    iget v6, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->c:I

    sub-int/2addr v0, v6

    invoke-virtual {v5, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->d:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x0

    const/4 v6, 0x4

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v6, 0x4

    const/4 v7, 0x7

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v6, 0x7

    const/16 v7, 0xa

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    const/16 v7, 0xe

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const-string v0, "jp.co.evangelion.uniquenumber.ACTION_CLICKED"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_132

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->h:J

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-eqz v0, :cond_e7

    iget-wide v5, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->h:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x1388

    cmp-long v0, v5, v7

    if-lez v0, :cond_ef

    :cond_e7
    const/16 v0, 0x84

    sput v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->a:I

    iget-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->e:Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->f:Ljava/lang/String;

    :cond_ef
    sget v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->a:I

    if-ltz v0, :cond_16f

    sget v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->a:I

    const/16 v5, 0xff

    if-ge v0, v5, :cond_16f

    sget v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->a:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->a:I

    :cond_ff
    :goto_ff
    sget v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->a:I

    const/16 v5, 0xf0

    if-lt v0, v5, :cond_109

    iget-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->g:Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->f:Ljava/lang/String;

    :cond_109
    iput-wide v3, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->h:J
    :try_end_10b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10b} :catch_17e

    :try_start_10b
    iget-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->a:Landroid/widget/RemoteViews;

    const v3, 0x7f060001

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "#"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v5, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->a:I

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->f:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/RemoteViews;->setTextColor(II)V
    :try_end_132
    .catch Ljava/lang/Exception; {:try_start_10b .. :try_end_132} :catch_180

    :cond_132
    :goto_132
    :try_start_132
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v3, "jp.co.evangelion.uniquenumber.ACTION_CLICKED"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {p0, v3, v0, v4}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iget-object v3, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->a:Landroid/widget/RemoteViews;

    const/high16 v4, 0x7f060000

    invoke-virtual {v3, v4, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    iget-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->a:Landroid/widget/RemoteViews;

    invoke-virtual {v2, v1, v0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    sget v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->a:I

    const/16 v1, 0xb4

    if-ne v0, v1, :cond_190

    sget-object v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->b:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_190

    new-instance v0, Ljp/co/evangelion/uniquenumber/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/uniquenumber/a;-><init>(Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;)V

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ljp/co/evangelion/uniquenumber/b;

    invoke-direct {v2, p0, v0}, Ljp/co/evangelion/uniquenumber/b;-><init>(Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;Landroid/os/Handler;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_16e
    :goto_16e
    return-void

    :cond_16f
    sget v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->a:I

    const/16 v5, 0xff

    if-lt v0, v5, :cond_ff

    const/16 v0, 0x84

    sput v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->a:I

    iget-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->e:Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->f:Ljava/lang/String;

    goto :goto_ff

    :catch_17e
    move-exception v0

    goto :goto_16e

    :catch_180
    move-exception v0

    iget-object v0, p0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;->a:Landroid/widget/RemoteViews;

    const v3, 0x7f060001

    const-string v4, "#84D904"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/RemoteViews;->setTextColor(II)V

    goto :goto_132

    :cond_190
    sget v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->a:I

    const/16 v1, 0xb4

    if-lt v0, v1, :cond_16e

    sget-object v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->b:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_16e

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->b:Ljava/lang/Boolean;
    :try_end_1a5
    .catch Ljava/lang/Exception; {:try_start_132 .. :try_end_1a5} :catch_17e

    goto :goto_16e
.end method
