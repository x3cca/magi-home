.class final Ljp/co/evangelion/analogclock/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/analogclock/AnalogClockService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/analogclock/AnalogClockService;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/analogclock/d;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/analogclock/d;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->c(Ljp/co/evangelion/analogclock/AnalogClockService;)I

    iget-object v0, p0, Ljp/co/evangelion/analogclock/d;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->d(Ljp/co/evangelion/analogclock/AnalogClockService;)I

    iget-object v0, p0, Ljp/co/evangelion/analogclock/d;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->e(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    iget-object v0, p0, Ljp/co/evangelion/analogclock/d;->a:Ljp/co/evangelion/analogclock/AnalogClockService;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->f(Ljp/co/evangelion/analogclock/AnalogClockService;)Z

    const/4 v0, 0x0

    sput-boolean v0, Ljp/co/evangelion/analogclock/AnalogClockService;->b:Z

    return-void
.end method
