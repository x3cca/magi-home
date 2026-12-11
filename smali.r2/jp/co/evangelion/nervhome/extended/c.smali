.class public final Ljp/co/evangelion/nervhome/extended/c;
.super Landroid/widget/BaseAdapter;


# static fields
.field private static a:[Ljava/lang/String;


# instance fields
.field private final b:Landroid/view/LayoutInflater;

.field private final c:Landroid/content/pm/PackageManager;

.field private final d:Ljava/util/List;

.field private final e:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervhome/extended/c;->a:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;)V
    .registers 6

    const/16 v2, 0x60

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/c;->e:Landroid/graphics/Rect;

    sget-object v0, Ljp/co/evangelion/nervhome/extended/c;->a:[Ljava/lang/String;

    if-nez v0, :cond_1e

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07000f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/extended/c;->a:[Ljava/lang/String;

    :cond_1e
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/c;->b:Landroid/view/LayoutInflater;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/c;->c:Landroid/content/pm/PackageManager;

    invoke-static {p2}, Ljp/co/evangelion/nervhome/extended/c;->a(Landroid/appwidget/AppWidgetManager;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/c;->d:Ljava/util/List;

    return-void
.end method

.method private static a(Landroid/appwidget/AppWidgetManager;)Ljava/util/List;
    .registers 9

    const/4 v1, 0x0

    invoke-virtual {p0}, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    move v2, v1

    :goto_a
    if-ge v2, v3, :cond_40

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v0, v0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljp/co/evangelion/nervhome/extended/c;->a:[Ljava/lang/String;

    if-eqz v6, :cond_1e

    if-nez v5, :cond_2d

    :cond_1e
    move v0, v1

    :goto_1f
    if-nez v0, :cond_49

    invoke-interface {v4, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v0, v2, -0x1

    add-int/lit8 v2, v3, -0x1

    :goto_28
    add-int/lit8 v0, v0, 0x1

    move v3, v2

    move v2, v0

    goto :goto_a

    :cond_2d
    move v0, v1

    :goto_2e
    array-length v7, v6

    if-ge v0, v7, :cond_3e

    aget-object v7, v6, v0

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3b

    const/4 v0, 0x1

    goto :goto_1f

    :cond_3b
    add-int/lit8 v0, v0, 0x1

    goto :goto_2e

    :cond_3e
    move v0, v1

    goto :goto_1f

    :cond_40
    new-instance v0, Ljp/co/evangelion/nervhome/extended/d;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervhome/extended/d;-><init>(B)V

    invoke-static {v4, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v4

    :cond_49
    move v0, v2

    move v2, v3

    goto :goto_28
.end method


# virtual methods
.method public final a(I)Landroid/content/Intent;
    .registers 4

    new-instance v1, Landroid/content/Intent;

    const-string v0, "android.appwidget.action.APPWIDGET_PICK"

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/c;->d:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v0, v0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    return-object v1
.end method

.method public final getCount()I
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/c;->d:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/c;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_5
.end method

.method public final getItem(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/c;->d:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return-object v0

    :cond_6
    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/c;->d:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_5
.end method

.method public final getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 10

    const/4 v5, 0x0

    if-nez p2, :cond_37

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/c;->b:Landroid/view/LayoutInflater;

    const v1, 0x7f030015

    invoke-virtual {v0, v1, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    :goto_c
    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/c;->d:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;

    move-object v1, v2

    check-cast v1, Landroid/widget/TextView;

    iget-object v3, v0, Landroid/appwidget/AppWidgetProviderInfo;->label:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v0, Landroid/appwidget/AppWidgetProviderInfo;->icon:I

    if-eqz v3, :cond_36

    iget-object v3, p0, Ljp/co/evangelion/nervhome/extended/c;->c:Landroid/content/pm/PackageManager;

    iget-object v4, v0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget v0, v0, Landroid/appwidget/AppWidgetProviderInfo;->icon:I

    invoke-virtual {v3, v4, v0, v5}, Landroid/content/pm/PackageManager;->getDrawable(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v3, p0, Ljp/co/evangelion/nervhome/extended/c;->e:Landroid/graphics/Rect;

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    invoke-virtual {v1, v0, v5, v5, v5}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :cond_36
    return-object v2

    :cond_37
    move-object v2, p2

    goto :goto_c
.end method
