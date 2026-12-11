.class final Ljp/co/evangelion/nervhome/al;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/extended/c;

.field final synthetic b:Ljp/co/evangelion/nervhome/ak;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/ak;Ljp/co/evangelion/nervhome/extended/c;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/al;->b:Ljp/co/evangelion/nervhome/ak;

    iput-object p2, p0, Ljp/co/evangelion/nervhome/al;->a:Ljp/co/evangelion/nervhome/extended/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    iget-object v0, p0, Ljp/co/evangelion/nervhome/al;->a:Ljp/co/evangelion/nervhome/extended/c;

    invoke-virtual {v0, p2}, Ljp/co/evangelion/nervhome/extended/c;->a(I)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/al;->b:Ljp/co/evangelion/nervhome/ak;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/Launcher;->g(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/ba;

    move-result-object v1

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v1

    const-string v2, "appWidgetId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/al;->b:Ljp/co/evangelion/nervhome/ak;

    iget-object v2, v2, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v2}, Ljp/co/evangelion/nervhome/Launcher;->f(Ljp/co/evangelion/nervhome/Launcher;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    iget-object v1, p0, Ljp/co/evangelion/nervhome/al;->b:Ljp/co/evangelion/nervhome/ak;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/content/Intent;)V

    return-void
.end method
