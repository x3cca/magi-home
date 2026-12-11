.class public Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;
.super Landroid/app/Service;


# static fields
.field private static final f:[I

.field private static final g:[I

.field private static final i:Landroid/content/IntentFilter;

.field private static final j:Landroid/content/BroadcastReceiver;


# instance fields
.field private a:Ljava/util/Map;

.field private b:Landroid/telephony/TelephonyManager;

.field private c:I

.field private d:I

.field private e:[I

.field private h:I

.field private k:Landroid/telephony/PhoneStateListener;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x5

    new-array v0, v0, [I

    fill-array-data v0, :array_24

    sput-object v0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->f:[I

    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_32

    sput-object v0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->g:[I

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    sput-object v0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->i:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v0, Ljp/co/evangelion/antennareceiver/a;

    invoke-direct {v0}, Ljp/co/evangelion/antennareceiver/a;-><init>()V

    sput-object v0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->j:Landroid/content/BroadcastReceiver;

    return-void

    :array_24
    .array-data 4
        0x7f060005
        0x7f060004
        0x7f060003
        0x7f060002
        0x7f060001
    .end array-data

    :array_32
    .array-data 4
        0x7f06000d
        0x7f06000c
        0x7f06000b
        0x7f06000a
        0x7f060009
        0x7f060008
    .end array-data
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->a:Ljava/util/Map;

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->b:Landroid/telephony/TelephonyManager;

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->c:I

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->d:I

    const/16 v0, 0x15

    new-array v0, v0, [I

    fill-array-data v0, :array_28

    iput-object v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->e:[I

    const/16 v0, 0x96

    iput v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->h:I

    new-instance v0, Ljp/co/evangelion/antennareceiver/b;

    invoke-direct {v0, p0}, Ljp/co/evangelion/antennareceiver/b;-><init>(Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;)V

    iput-object v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->k:Landroid/telephony/PhoneStateListener;

    return-void

    :array_28
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method static synthetic a(Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;I)I
    .registers 2

    iput p1, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->d:I

    return p1
.end method

.method private a()Landroid/graphics/Bitmap;
    .registers 16

    const/4 v14, 0x0

    const v8, 0x41a5999a    # 20.7f

    const/high16 v7, 0x43360000    # 182.0f

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020003

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/16 v1, 0xff

    const/16 v2, 0x84

    const/16 v3, 0xd9

    const/4 v4, 0x4

    invoke-virtual {v5, v1, v2, v3, v4}, Landroid/graphics/Paint;->setARGB(IIII)V

    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {v11, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v1, 0x0

    move v6, v1

    move v2, v7

    move v1, v8

    :goto_43
    iget-object v3, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->e:[I

    array-length v3, v3

    if-ge v6, v3, :cond_77

    add-int/lit8 v3, v6, 0x1

    int-to-float v3, v3

    mul-float/2addr v3, v8

    const/high16 v4, 0x41480000    # 12.5f

    iget-object v12, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->e:[I

    aget v12, v12, v6

    int-to-float v12, v12

    mul-float/2addr v4, v12

    sub-float v4, v7, v4

    if-eqz v6, :cond_63

    iget-object v12, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->e:[I

    array-length v12, v12

    iget v13, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->c:I

    sub-int/2addr v12, v13

    if-le v6, v12, :cond_63

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_63
    iget-object v1, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->e:[I

    array-length v1, v1

    iget v2, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->c:I

    sub-int/2addr v1, v2

    if-ne v6, v1, :cond_6e

    invoke-virtual {v11, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    :cond_6e
    invoke-virtual {v11, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v1, v6, 0x1

    move v6, v1

    move v2, v4

    move v1, v3

    goto :goto_43

    :cond_77
    invoke-virtual {v11, v1, v7}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Landroid/graphics/Region$Op;->INTERSECT:Landroid/graphics/Region$Op;

    invoke-virtual {v0, v11, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    const/4 v1, 0x0

    invoke-virtual {v0, v9, v14, v14, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object v10
.end method

.method private a(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 10

    const/16 v5, 0xff

    const/4 v4, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->a:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_f

    :goto_e
    return-object v0

    :cond_f
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    :try_start_14
    const-string v0, "jp.co.evangelion.nervhome"

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3}, Landroid/content/ContextWrapper;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "HelveticaNeueLTPro-BdCn.otf"

    invoke-static {v0, v3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    :try_end_28
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_14 .. :try_end_28} :catch_5c

    :goto_28
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/16 v0, 0x78

    invoke-virtual {v2, v5, v5, v0, v1}, Landroid/graphics/Paint;->setARGB(IIII)V

    const/high16 v0, 0x42280000    # 42.0f

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    iget v0, v3, Landroid/graphics/Paint$FontMetrics;->bottom:F

    iget v4, v3, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr v0, v4

    float-to-int v4, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-array v5, v0, [F

    invoke-virtual {v2, p1, v5}, Landroid/graphics/Paint;->getTextWidths(Ljava/lang/String;[F)I

    move-result v6

    move v0, v1

    :goto_52
    if-ge v0, v6, :cond_67

    int-to-float v1, v1

    aget v7, v5, v0

    add-float/2addr v1, v7

    float-to-int v1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_52

    :catch_5c
    move-exception v0

    const-string v3, "EvaAntenna"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_28

    :cond_67
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v4, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v4, 0x0

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->ascent:F

    neg-float v3, v3

    invoke-virtual {v1, p1, v4, v3, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v1, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->a:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e
.end method

.method private a(Landroid/content/Context;)V
    .registers 11

    const/16 v8, 0x3c

    const/16 v6, 0x1e

    const v7, 0x7f060007

    const/4 v1, 0x4

    const/4 v2, 0x0

    new-instance v4, Landroid/widget/RemoteViews;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x7f030000

    invoke-direct {v4, v0, v3}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    iget v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->d:I

    if-lez v0, :cond_1e

    iget v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->d:I

    const/16 v3, 0x63

    if-ne v0, v3, :cond_3a

    :cond_1e
    move v0, v2

    :goto_1f
    iget-object v3, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->b:Landroid/telephony/TelephonyManager;

    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v3

    if-nez v3, :cond_28

    move v0, v2

    :cond_28
    move v3, v2

    :goto_29
    sget-object v5, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->f:[I

    array-length v5, v5

    if-ge v3, v5, :cond_60

    if-ge v3, v0, :cond_58

    sget-object v5, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->f:[I

    aget v5, v5, v3

    invoke-virtual {v4, v5, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    :goto_37
    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    :cond_3a
    iget v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->d:I

    const/16 v3, 0x10

    if-lt v0, v3, :cond_42

    move v0, v1

    goto :goto_1f

    :cond_42
    iget v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->d:I

    const/16 v3, 0x8

    if-lt v0, v3, :cond_4a

    const/4 v0, 0x3

    goto :goto_1f

    :cond_4a
    iget v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->d:I

    if-lt v0, v1, :cond_50

    const/4 v0, 0x2

    goto :goto_1f

    :cond_50
    iget v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->d:I

    if-lez v0, :cond_56

    const/4 v0, 0x1

    goto :goto_1f

    :cond_56
    move v0, v2

    goto :goto_1f

    :cond_58
    sget-object v5, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->f:[I

    aget v5, v5, v3

    invoke-virtual {v4, v5, v1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    goto :goto_37

    :cond_60
    move v3, v2

    :goto_61
    sget-object v5, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->g:[I

    array-length v5, v5

    if-ge v3, v5, :cond_90

    iget v5, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->c:I

    if-ge v5, v6, :cond_7e

    if-ne v3, v0, :cond_76

    sget-object v5, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->g:[I

    aget v5, v5, v3

    invoke-virtual {v4, v5, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    :goto_73
    add-int/lit8 v3, v3, 0x1

    goto :goto_61

    :cond_76
    sget-object v5, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->g:[I

    aget v5, v5, v3

    invoke-virtual {v4, v5, v1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    goto :goto_73

    :cond_7e
    if-nez v3, :cond_88

    sget-object v5, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->g:[I

    aget v5, v5, v3

    invoke-virtual {v4, v5, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    goto :goto_73

    :cond_88
    sget-object v5, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->g:[I

    aget v5, v5, v3

    invoke-virtual {v4, v5, v1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    goto :goto_73

    :cond_90
    if-nez v0, :cond_b7

    const v3, 0x7f060006

    const-string v5, "-"

    invoke-direct {p0, v5}, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->a(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    :goto_9e
    iget v3, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->c:I

    if-ge v3, v6, :cond_104

    move v1, v2

    :goto_a3
    iget-object v3, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->e:[I

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_c6

    iget-object v3, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->e:[I

    iget-object v5, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->e:[I

    add-int/lit8 v6, v1, 0x1

    aget v5, v5, v6

    aput v5, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a3

    :cond_b7
    const v3, 0x7f060006

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->a(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    goto :goto_9e

    :cond_c6
    iget-object v1, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->e:[I

    iget-object v3, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->e:[I

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    aput v0, v1, v3

    invoke-virtual {v4, v7, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    invoke-direct {p0}, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->a()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v4, v7, v0}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    :goto_d9
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.WIRELESS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v2, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const/high16 v1, 0x7f060000

    invoke-virtual {v4, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelWidgetProvider;

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {v1, v0, v4}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    iget v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->c:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->c:I

    iget v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->c:I

    if-le v0, v8, :cond_103

    iput v8, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->c:I

    :cond_103
    return-void

    :cond_104
    invoke-virtual {v4, v7, v1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    goto :goto_d9
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .registers 4

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->j:Landroid/content/BroadcastReceiver;

    sget-object v2, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->i:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    return-void
.end method

.method public onDestroy()V
    .registers 5

    const/4 v3, 0x0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->j:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->b:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->k:Landroid/telephony/PhoneStateListener;

    invoke-virtual {v0, v1, v3}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "jp.co.evangelion.antenna.EvaAntennaLevelService.MY_DRAW_ACTION"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {v0, v3, v1, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    iget-object v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->a:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->a:Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->gc()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 12

    const/4 v7, 0x0

    :try_start_1
    const-string v0, "EvaAntenna"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Service#onStartCommand["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->j:Landroid/content/BroadcastReceiver;

    sget-object v2, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->i:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->b:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_43

    const-string v0, "phone"

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->b:Landroid/telephony/TelephonyManager;

    iget-object v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->b:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->k:Landroid/telephony/PhoneStateListener;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->c:I

    :cond_43
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    invoke-direct {p0, v0}, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->a(Landroid/content/Context;)V

    iget v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->h:I

    if-lez v0, :cond_8b

    iget v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->h:I

    add-int/lit8 v0, v0, -0x5

    iput v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->h:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "jp.co.evangelion.antenna.EvaAntennaLevelService.MY_DRAW_ACTION"

    new-instance v2, Landroid/content/Intent;

    const-class v3, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;

    invoke-direct {v2, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v3, v2, v4}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    const-string v3, "alarm"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v2}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    const-string v3, "jp.co.evangelion.antenna.EvaAntennaLevelService.MY_DRAW_ACTION"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8b

    const/4 v1, 0x3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/16 v5, 0x1388

    add-long/2addr v3, v5

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_8b} :catch_8c

    :cond_8b
    :goto_8b
    return v7

    :catch_8c
    move-exception v0

    goto :goto_8b
.end method
