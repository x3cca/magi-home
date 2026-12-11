.class final Ljp/co/evangelion/analogclock/e;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/analogclock/AnalogClockService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/analogclock/AnalogClockService;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/analogclock/e;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    const-string v1, "jp.co.evangelion.analogclock.EVA_CLOCK_TICK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    sget-boolean v0, Ljp/co/evangelion/analogclock/AnalogClockService;->a:Z

    if-eqz v0, :cond_20

    iget-object v0, p0, Ljp/co/evangelion/analogclock/e;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->e(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    sget-boolean v0, Ljp/co/evangelion/analogclock/AnalogClockService;->b:Z

    if-eqz v0, :cond_20

    iget-object v0, p0, Ljp/co/evangelion/analogclock/e;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->b(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    :cond_20
    :goto_20
    return-void

    :cond_21
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Ljp/co/evangelion/analogclock/e;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->g(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    goto :goto_20

    :cond_36
    sget-boolean v0, Ljp/co/evangelion/analogclock/AnalogClockService;->a:Z

    if-eqz v0, :cond_20

    invoke-static {}, Ljava/lang/System;->gc()V

    iget-object v0, p0, Ljp/co/evangelion/analogclock/e;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->e(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    goto :goto_20
.end method
