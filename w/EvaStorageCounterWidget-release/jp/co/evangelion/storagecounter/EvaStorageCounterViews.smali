.class public Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;
.super Landroid/widget/RemoteViews;


# static fields
.field private static final c:I

.field private static final n:[I

.field private static final o:[I

.field private static final p:[I


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/graphics/Typeface;

.field private d:Landroid/graphics/Bitmap;

.field private e:Landroid/graphics/Bitmap;

.field private f:Landroid/graphics/Bitmap;

.field private g:Landroid/graphics/Bitmap;

.field private h:Landroid/graphics/Bitmap;

.field private i:Landroid/graphics/Bitmap;

.field private j:Landroid/graphics/Bitmap;

.field private k:Landroid/graphics/Bitmap;

.field private l:Landroid/graphics/Bitmap;

.field private m:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const/4 v4, 0x5

    const/16 v0, 0xff

    const/16 v1, 0x84

    const/16 v2, 0xd9

    const/4 v3, 0x4

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    sput v0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->c:I

    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_26

    sput-object v0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->n:[I

    new-array v0, v4, [I

    fill-array-data v0, :array_44

    sput-object v0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->o:[I

    new-array v0, v4, [I

    fill-array-data v0, :array_52

    sput-object v0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->p:[I

    return-void

    :array_26
    .array-data 4
        0x7f060001
        0x7f060002
        0x7f060003
        0x7f060004
        0x7f060005
        0x7f060006
        0x7f060007
        0x7f060008
        0x7f060009
        0x7f06000a
        0x7f06000b
        0x7f06000c
        0x7f06000d
    .end array-data

    :array_44
    .array-data 4
        0x7f060004
        0x7f060005
        0x7f060006
        0x7f060007
        0x7f060008
    .end array-data

    :array_52
    .array-data 4
        0x7f060009
        0x7f06000a
        0x7f06000b
        0x7f06000c
        0x7f06000d
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V
    .registers 5

    const/high16 v0, 0x7f030000

    invoke-direct {p0, p1, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    iput-object p2, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a:Landroid/content/Context;

    iput-object p3, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b:Landroid/graphics/Typeface;

    return-void
.end method

.method private a(ILandroid/graphics/Paint$Align;)Landroid/graphics/Paint;
    .registers 5

    const/4 v1, 0x1

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    int-to-float v1, p1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    sget v1, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->c:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-object v0
.end method

.method private static a(Landroid/graphics/Bitmap;)V
    .registers 1

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_5
    return-void
.end method

.method private static a(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Paint;I)V
    .registers 8

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-gt v0, v1, :cond_2e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    int-to-float v2, p3

    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {p0, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    add-int/lit8 p3, p3, -0x4

    :goto_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2b
    add-int/lit8 p3, p3, -0x8

    goto :goto_28

    :cond_2e
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 4

    const/16 v0, 0x35

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->d:Landroid/graphics/Bitmap;

    const v0, 0x7f060004

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->d:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->d:Landroid/graphics/Bitmap;

    return-void
.end method

.method private b(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 6

    const/16 v0, 0x10

    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(ILandroid/graphics/Paint$Align;)Landroid/graphics/Paint;

    move-result-object v0

    const/16 v1, 0xf

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-static {v2, p1, v0, p2}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Paint;I)V

    return-object v1
.end method

.method private b(Ljava/lang/String;)V
    .registers 4

    const/16 v0, 0x1e

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->g:Landroid/graphics/Bitmap;

    const v0, 0x7f060007

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->g:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->g:Landroid/graphics/Bitmap;

    return-void
.end method

.method private c(Ljava/lang/String;)V
    .registers 4

    const/16 v0, 0x35

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->i:Landroid/graphics/Bitmap;

    const v0, 0x7f060009

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->i:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->i:Landroid/graphics/Bitmap;

    return-void
.end method

.method private d(Ljava/lang/String;)V
    .registers 4

    const/16 v0, 0x1e

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->l:Landroid/graphics/Bitmap;

    const v0, 0x7f06000c

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->l:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->l:Landroid/graphics/Bitmap;

    return-void
.end method

.method private e(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 7

    const/16 v0, 0xd

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(ILandroid/graphics/Paint$Align;)Landroid/graphics/Paint;

    move-result-object v0

    const/16 v1, 0x14

    const/16 v2, 0xb

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, 0x0

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v2, p1, v3, v4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-object v1
.end method

.method private f(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 7

    const/16 v0, 0x10

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(ILandroid/graphics/Paint$Align;)Landroid/graphics/Paint;

    move-result-object v0

    const/16 v1, 0xa

    const/16 v2, 0xf

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 v3, 0x40a00000    # 5.0f

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v2, p1, v3, v4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-object v1
.end method


# virtual methods
.method public final a()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b:Landroid/graphics/Typeface;

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->d:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->e:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->f:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->g:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->h:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->i:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->j:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->k:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->l:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->m:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public final a(Ljava/lang/String;I)V
    .registers 6

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "appWidgetId"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a:Landroid/content/Context;

    const/high16 v2, 0x8000000

    invoke-static {v1, p2, v0, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const/high16 v1, 0x7f060000

    invoke-virtual {p0, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    const/4 v2, 0x0

    invoke-direct {p0, p1}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->e(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->e:Landroid/graphics/Bitmap;

    const v0, 0x7f060005

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->e:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    iput-object v2, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->e:Landroid/graphics/Bitmap;

    const-string v0, "/"

    invoke-direct {p0, v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->f(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->f:Landroid/graphics/Bitmap;

    const v0, 0x7f060006

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->f:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    iput-object v2, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->f:Landroid/graphics/Bitmap;

    invoke-direct {p0, p3}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b(Ljava/lang/String;)V

    invoke-direct {p0, p4}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->e(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->h:Landroid/graphics/Bitmap;

    const v0, 0x7f060008

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->h:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    iput-object v2, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->h:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final a([Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Ljava/lang/String;)V

    const/4 v0, 0x1

    aget-object v0, p1, v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b(Ljava/lang/String;)V

    const/4 v0, 0x2

    aget-object v0, p1, v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->c(Ljava/lang/String;)V

    const/4 v0, 0x3

    aget-object v0, p1, v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->d(Ljava/lang/String;)V

    return-void
.end method

.method public final b()V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    sget-object v1, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->n:[I

    array-length v1, v1

    if-ge v0, v1, :cond_14

    sget-object v1, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->n:[I

    aget v1, v1, v0

    const-string v2, "setAlpha"

    const/16 v3, 0xff

    invoke-virtual {p0, v1, v2, v3}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_14
    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    const/4 v2, 0x0

    invoke-direct {p0, p1}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->c(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->e(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->j:Landroid/graphics/Bitmap;

    const v0, 0x7f06000a

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->j:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    iput-object v2, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->j:Landroid/graphics/Bitmap;

    const-string v0, "/"

    invoke-direct {p0, v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->f(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->k:Landroid/graphics/Bitmap;

    const v0, 0x7f06000b

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->k:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    iput-object v2, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->k:Landroid/graphics/Bitmap;

    invoke-direct {p0, p3}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->d(Ljava/lang/String;)V

    invoke-direct {p0, p4}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->e(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->m:Landroid/graphics/Bitmap;

    const v0, 0x7f06000d

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->m:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    iput-object v2, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->m:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final c()V
    .registers 6

    const/16 v3, 0x3f

    const/4 v1, 0x0

    const/16 v4, 0x7f

    const v0, 0x7f060001

    const-string v2, "setAlpha"

    invoke-virtual {p0, v0, v2, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f060002

    const-string v2, "setAlpha"

    invoke-virtual {p0, v0, v2, v3}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f060003

    const-string v2, "setAlpha"

    invoke-virtual {p0, v0, v2, v3}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    move v0, v1

    :goto_1e
    sget-object v2, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->o:[I

    array-length v2, v2

    if-ge v0, v2, :cond_2f

    sget-object v2, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->o:[I

    aget v2, v2, v0

    const-string v3, "setAlpha"

    invoke-virtual {p0, v2, v3, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    :cond_2f
    :goto_2f
    sget-object v0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->p:[I

    array-length v0, v0

    if-ge v1, v0, :cond_40

    sget-object v0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->p:[I

    aget v0, v0, v1

    const-string v2, "setAlpha"

    invoke-virtual {p0, v0, v2, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    :cond_40
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EvaStorageCounterViews [rootContext="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", intAvailBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->d:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", intAvailUnitBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->e:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", intSeparatorBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", intTotalBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->g:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", intTotalUnitBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->h:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", extAvailBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->i:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", extAvailUnitBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->j:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", extSeparatorBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->k:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", extTotalBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->l:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", extTotalUnitBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->m:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
