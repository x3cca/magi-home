.class final Ljp/co/evangelion/nervhome/bd;
.super Ljp/co/evangelion/nervhome/ad;


# instance fields
.field a:I

.field b:Landroid/appwidget/AppWidgetHostView;


# direct methods
.method constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/ad;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/bd;->b:Landroid/appwidget/AppWidgetHostView;

    const/4 v0, 0x4

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->m:I

    iput p1, p0, Ljp/co/evangelion/nervhome/bd;->a:I

    return-void
.end method


# virtual methods
.method final a(Landroid/content/ContentValues;)V
    .registers 4

    invoke-super {p0, p1}, Ljp/co/evangelion/nervhome/ad;->a(Landroid/content/ContentValues;)V

    const-string v0, "appWidgetId"

    iget v1, p0, Ljp/co/evangelion/nervhome/bd;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/bd;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
