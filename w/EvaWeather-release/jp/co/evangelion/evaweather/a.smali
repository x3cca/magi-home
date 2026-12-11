.class final Ljp/co/evangelion/evaweather/a;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/evaweather/EvaWeatherService;

.field private final b:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljp/co/evangelion/evaweather/EvaWeatherService;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/evaweather/a;->a:Ljp/co/evangelion/evaweather/EvaWeatherService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const-string v0, "BroadcastReceiver"

    iput-object v0, p0, Ljp/co/evangelion/evaweather/a;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/evaweather/a;->a:Ljp/co/evangelion/evaweather/EvaWeatherService;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->a(Ljp/co/evangelion/evaweather/EvaWeatherService;)V

    :cond_11
    iget-object v0, p0, Ljp/co/evangelion/evaweather/a;->a:Ljp/co/evangelion/evaweather/EvaWeatherService;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->b(Ljp/co/evangelion/evaweather/EvaWeatherService;)Z

    move-result v0

    if-nez v0, :cond_44

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    const-string v0, "networkInfo"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkInfo;

    if-eqz v0, :cond_44

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Ljp/co/evangelion/evaweather/a;->a:Ljp/co/evangelion/evaweather/EvaWeatherService;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->c(Ljp/co/evangelion/evaweather/EvaWeatherService;)Z

    iget-object v0, p0, Ljp/co/evangelion/evaweather/a;->a:Ljp/co/evangelion/evaweather/EvaWeatherService;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->d(Ljp/co/evangelion/evaweather/EvaWeatherService;)I

    iget-object v0, p0, Ljp/co/evangelion/evaweather/a;->a:Ljp/co/evangelion/evaweather/EvaWeatherService;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->e(Ljp/co/evangelion/evaweather/EvaWeatherService;)V

    :cond_44
    return-void
.end method
