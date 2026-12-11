.class public Ljp/co/evangelion/nervhome/icons/DefaultIcons;
.super Landroid/app/Activity;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# static fields
.field public static final a:Landroid/graphics/ColorMatrixColorFilter;


# instance fields
.field private final b:Landroid/view/ViewGroup$LayoutParams;

.field private c:Landroid/widget/GridView;

.field private d:Z

.field private final e:Landroid/os/AsyncTask;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    const/16 v1, 0x19

    new-array v1, v1, [F

    fill-array-data v1, :array_10

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    sput-object v0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->a:Landroid/graphics/ColorMatrixColorFilter;

    return-void

    nop

    :array_10
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3e99999a    # 0.3f
        0x3f19999a    # 0.6f
        0x0
        0x0
        0x0
        0x3e4ccccd    # 0.2f
        0x3f000000    # 0.5f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>()V
    .registers 3

    const/16 v1, 0x90

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->b:Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->d:Z

    new-instance v0, Ljp/co/evangelion/nervhome/icons/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/icons/a;-><init>(Ljp/co/evangelion/nervhome/icons/DefaultIcons;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->e:Landroid/os/AsyncTask;

    return-void
.end method

.method static synthetic a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .registers 10

    const/4 v1, 0x0

    const/4 v8, 0x0

    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_32

    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    sget-object v6, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->a:Landroid/graphics/ColorMatrixColorFilter;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7, v8, v8, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v6, v2, v1, v7, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :goto_31
    return-object v0

    :cond_32
    move-object v0, v1

    goto :goto_31
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/icons/DefaultIcons;)Landroid/widget/GridView;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->c:Landroid/widget/GridView;

    return-object v0
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/icons/DefaultIcons;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->b:Landroid/view/ViewGroup$LayoutParams;

    return-object v0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    sget v0, Ljp/co/evangelion/nervhome/icons/f;->a:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    sget v0, Ljp/co/evangelion/nervhome/icons/e;->a:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->c:Landroid/widget/GridView;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->c:Landroid/widget/GridView;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setNumColumns(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->c:Landroid/widget/GridView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setGravity(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->c:Landroid/widget/GridView;

    invoke-virtual {v0, p0}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->e:Landroid/os/AsyncTask;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "jp.co.evangelion.nervhome.icons.ACTION_PICK_ICON"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->d:Z

    :cond_3f
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 11

    const/4 v4, 0x0

    const/4 v3, -0x1

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->d:Z

    if-eqz v0, :cond_17

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-nez p3, :cond_18

    const-string v0, "origin_customed"

    invoke-virtual {v2, v0, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0, v3, v2}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    :goto_14
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_17
    return-void

    :cond_18
    const-string v0, "origin_customed"

    const/4 v1, 0x1

    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/4 v1, 0x0

    :try_start_1f
    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    invoke-interface {v0, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_29} :catch_34

    :goto_29
    if-eqz v0, :cond_37

    const-string v1, "android.intent.extra.shortcut.ICON"

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {p0, v3, v2}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    goto :goto_14

    :catch_34
    move-exception v0

    move-object v0, v1

    goto :goto_29

    :cond_37
    invoke-virtual {p0, v4, v2}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    goto :goto_14
.end method
