.class public final Ljp/co/evangelion/nervagentapps/h/a;
.super Ljp/co/evangelion/nervagentapps/a;

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static b:I

.field private static c:I


# instance fields
.field private d:Ljp/co/evangelion/nervagentapps/h/g;

.field private final e:Ljp/co/evangelion/nervagentapps/f/x;

.field private f:Ljp/co/evangelion/nervagentapps/c/m;

.field private g:Ljp/co/evangelion/nervagentapps/c/w;

.field private h:Ljp/co/evangelion/nervagentapps/c/r;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->d:Ljp/co/evangelion/nervagentapps/h/g;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->c()Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070136

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->a()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_2e

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->a()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_2e
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070138

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07013c

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070140

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070154

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070157

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07015d

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/c/m;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    return-object v0
.end method

.method static synthetic b(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/f/x;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    return-object v0
.end method

.method static synthetic c(Ljp/co/evangelion/nervagentapps/h/a;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/h/a;->p()V

    return-void
.end method

.method static synthetic d(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/c/w;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    return-object v0
.end method

.method static synthetic e(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/c/r;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    return-object v0
.end method

.method static synthetic f(Ljp/co/evangelion/nervagentapps/h/a;)Ljp/co/evangelion/nervagentapps/b;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    return-object v0
.end method

.method private p()V
    .registers 6

    const v4, 0x7f070141

    const v1, 0x7f07013d

    const v3, 0x7f060008

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_70

    :cond_17
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080052

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_3c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->b()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8f

    :cond_4a
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0, v4}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080053

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_6f
    return-void

    :cond_70
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3c

    :cond_8f
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0, v4}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_6f
.end method


# virtual methods
.method protected final a(SILandroid/content/Intent;)V
    .registers 9

    if-nez p1, :cond_128

    const/4 v0, -0x1

    if-ne p2, v0, :cond_128

    :try_start_5
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    iget v0, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    sget v2, Ljp/co/evangelion/nervagentapps/h/a;->b:I

    div-int/2addr v0, v2

    int-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v0, v2

    iget v2, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    sget v3, Ljp/co/evangelion/nervagentapps/h/a;->c:I

    div-int/2addr v2, v3

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    iget v0, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    if-gtz v0, :cond_45

    const/4 v0, 0x1

    iput v0, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    :cond_45
    const/4 v0, 0x0

    iput-boolean v0, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    const/4 v0, 0x0

    iput-boolean v0, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    sget v0, Ljp/co/evangelion/nervagentapps/h/a;->b:I

    sget v2, Ljp/co/evangelion/nervagentapps/h/a;->c:I

    const/4 v3, 0x1

    invoke-static {v1, v0, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/x;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_81} :catch_c5

    move-result-object v1

    :try_start_82
    const-string v2, "icon.png"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;
    :try_end_88
    .catch Ljava/io/FileNotFoundException; {:try_start_82 .. :try_end_88} :catch_ab
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_88} :catch_c5

    move-result-object v1

    :try_start_89
    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->a()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_df

    const-string v0, "SettingDataStorage"

    const-string v1, "Failed Bitmap not registered"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_96
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070136

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->a()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_aa
    return-void

    :catch_ab
    move-exception v0

    const-string v1, "SettingDataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed open : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c4
    .catch Ljava/lang/Exception; {:try_start_89 .. :try_end_c4} :catch_c5

    goto :goto_96

    :catch_c5
    move-exception v0

    const-string v1, "SettingsScreen"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed change profile icon : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_aa

    :cond_df
    :try_start_df
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_e6
    .catch Ljava/lang/Exception; {:try_start_df .. :try_end_e6} :catch_c5

    :try_start_e6
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_f0
    .catch Ljava/io/IOException; {:try_start_e6 .. :try_end_f0} :catch_10e
    .catch Ljava/lang/Exception; {:try_start_e6 .. :try_end_f0} :catch_c5

    :goto_f0
    :try_start_f0
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_f3
    .catch Ljava/io/IOException; {:try_start_f0 .. :try_end_f3} :catch_f4
    .catch Ljava/lang/Exception; {:try_start_f0 .. :try_end_f3} :catch_c5

    goto :goto_96

    :catch_f4
    move-exception v0

    :try_start_f5
    const-string v1, "SettingDataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed save Image close: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_96

    :catch_10e
    move-exception v0

    const-string v2, "SettingDataStorage"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed save Image sync: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_127
    .catch Ljava/lang/Exception; {:try_start_f5 .. :try_end_127} :catch_c5

    goto :goto_f0

    :cond_128
    const-string v0, "SettingsScreen"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onActivityResult bad response:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_aa
.end method

.method public final a(I)Z
    .registers 4

    const/4 v0, 0x4

    if-eq p1, v0, :cond_5

    const/4 v0, 0x0

    :goto_4
    return v0

    :cond_5
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->d:Ljp/co/evangelion/nervagentapps/h/g;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->d:Ljp/co/evangelion/nervagentapps/h/g;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/h/g;->a()Ljp/co/evangelion/nervagentapps/h/h;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervagentapps/h/h;->a:Ljp/co/evangelion/nervagentapps/h/h;

    if-ne v0, v1, :cond_1c

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->h:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    :goto_1a
    const/4 v0, 0x1

    goto :goto_4

    :cond_1c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->a:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    goto :goto_1a
.end method

.method public final k()V
    .registers 3

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/h/g;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->d:Ljp/co/evangelion/nervagentapps/h/g;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/a;->a(Ljava/lang/Object;)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/h/a;->p()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070154

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->d()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070160

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->f()Ljp/co/evangelion/nervagentapps/f/a/b;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a/b;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700a9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public final l()V
    .registers 3

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/h/a;->n()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700a9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->c()V

    return-void
.end method

.method public final n()V
    .registers 3

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    if-eqz v0, :cond_14

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_12
    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    :cond_14
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    if-eqz v0, :cond_27

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_25
    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    :cond_27
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_38
    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    :cond_3a
    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->d:Ljp/co/evangelion/nervagentapps/h/g;

    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .registers 5

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_100

    :goto_8
    return-void

    :sswitch_9
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070136

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    sput v1, Ljp/co/evangelion/nervagentapps/h/a;->b:I

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    sput v0, Ljp/co/evangelion/nervagentapps/h/a;->c:I

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1, v0, p0}, Ljp/co/evangelion/nervagentapps/b;->a(Landroid/content/Intent;Ljp/co/evangelion/nervagentapps/a;)Z

    goto :goto_8

    :sswitch_35
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    if-eqz v1, :cond_48

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_46

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    :cond_46
    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    :cond_48
    new-instance v1, Ljp/co/evangelion/nervagentapps/c/m;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-direct {v1, v2}, Ljp/co/evangelion/nervagentapps/c/m;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    new-instance v2, Ljp/co/evangelion/nervagentapps/h/b;

    invoke-direct {v2, p0}, Ljp/co/evangelion/nervagentapps/h/b;-><init>(Ljp/co/evangelion/nervagentapps/h/a;)V

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/c/m;->a(Ljp/co/evangelion/nervagentapps/c/q;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->f:Ljp/co/evangelion/nervagentapps/c/m;

    const v2, 0x7f070140

    if-ne v0, v2, :cond_68

    sget-object v0, Ljp/co/evangelion/nervagentapps/c/p;->a:Ljp/co/evangelion/nervagentapps/c/p;

    :goto_64
    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/c/m;->b(Ljp/co/evangelion/nervagentapps/c/p;)V

    goto :goto_8

    :cond_68
    sget-object v0, Ljp/co/evangelion/nervagentapps/c/p;->b:Ljp/co/evangelion/nervagentapps/c/p;

    goto :goto_64

    :sswitch_6b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    check-cast p1, Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/x;->a(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->g()I

    goto :goto_8

    :sswitch_7c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    if-eqz v0, :cond_8f

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_8d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_8d
    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    :cond_8f
    new-instance v0, Ljp/co/evangelion/nervagentapps/c/w;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/c/w;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    new-instance v1, Ljp/co/evangelion/nervagentapps/h/c;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/h/c;-><init>(Ljp/co/evangelion/nervagentapps/h/a;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    new-instance v1, Ljp/co/evangelion/nervagentapps/h/d;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/h/d;-><init>(Ljp/co/evangelion/nervagentapps/h/a;)V

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/c/w;->a(Ljp/co/evangelion/nervagentapps/c/q;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->g:Ljp/co/evangelion/nervagentapps/c/w;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->e()Ljp/co/evangelion/nervagentapps/f/a/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/c/w;->a(Ljp/co/evangelion/nervagentapps/f/a/d;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->g()I

    goto/16 :goto_8

    :sswitch_be
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    if-eqz v0, :cond_d1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_cf

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_cf
    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    :cond_d1
    new-instance v0, Ljp/co/evangelion/nervagentapps/c/r;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/c/r;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    new-instance v1, Ljp/co/evangelion/nervagentapps/h/e;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/h/e;-><init>(Ljp/co/evangelion/nervagentapps/h/a;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    new-instance v1, Ljp/co/evangelion/nervagentapps/h/f;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/h/f;-><init>(Ljp/co/evangelion/nervagentapps/h/a;)V

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/c/r;->a(Ljp/co/evangelion/nervagentapps/c/q;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->h:Ljp/co/evangelion/nervagentapps/c/r;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/x;->f()Ljp/co/evangelion/nervagentapps/f/a/b;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/c/r;->a(Ljp/co/evangelion/nervagentapps/f/a/b;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/h/a;->e:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->g()I

    goto/16 :goto_8

    :sswitch_data_100
    .sparse-switch
        0x7f070136 -> :sswitch_9
        0x7f070138 -> :sswitch_9
        0x7f07013c -> :sswitch_35
        0x7f070140 -> :sswitch_35
        0x7f070154 -> :sswitch_6b
        0x7f070157 -> :sswitch_7c
        0x7f07015d -> :sswitch_be
    .end sparse-switch
.end method
