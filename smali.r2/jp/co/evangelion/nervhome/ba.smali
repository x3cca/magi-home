.class public final Ljp/co/evangelion/nervhome/ba;
.super Landroid/appwidget/AppWidgetHost;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/16 v0, 0x400

    invoke-direct {p0, p1, v0}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method protected final onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;
    .registers 5

    new-instance v0, Ljp/co/evangelion/nervhome/bb;

    invoke-direct {v0, p1}, Ljp/co/evangelion/nervhome/bb;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
