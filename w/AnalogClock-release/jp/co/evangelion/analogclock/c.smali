.class final Ljp/co/evangelion/analogclock/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/analogclock/AnalogClockService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/analogclock/AnalogClockService;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/analogclock/c;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    const/16 v4, 0xff

    iget-object v0, p0, Ljp/co/evangelion/analogclock/c;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/analogclock/AnalogClockViews;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljp/co/evangelion/analogclock/AnalogClockService;->a()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-direct {v1, v2, v0, v3}, Ljp/co/evangelion/analogclock/AnalogClockViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    const v2, 0x7f070006

    const-string v3, "setAlpha"

    invoke-virtual {v1, v2, v3, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v2, 0x7f070005

    const-string v3, "setAlpha"

    invoke-virtual {v1, v2, v3, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v2, 0x7f070004

    const-string v3, "setAlpha"

    invoke-virtual {v1, v2, v3, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    new-instance v3, Landroid/content/ComponentName;

    const-class v4, Ljp/co/evangelion/analogclock/AnalogClockProvider;

    invoke-direct {v3, v0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v3, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    invoke-virtual {v1}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a()V

    iget-object v0, p0, Ljp/co/evangelion/analogclock/c;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->a(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    iget-object v0, p0, Ljp/co/evangelion/analogclock/c;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->b(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    return-void
.end method
