.class final Ljp/co/evangelion/nervhome/icons/b;
.super Landroid/widget/BaseAdapter;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

.field private final b:Landroid/content/Context;

.field private final c:Ljava/util/ArrayList;

.field private d:Landroid/graphics/drawable/Drawable;

.field private e:Landroid/graphics/Bitmap;

.field private f:I


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervhome/icons/DefaultIcons;Landroid/content/Context;)V
    .registers 7

    iput-object p1, p0, Ljp/co/evangelion/nervhome/icons/b;->a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/icons/b;->f:I

    iput-object p2, p0, Ljp/co/evangelion/nervhome/icons/b;->b:Landroid/content/Context;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->c:Ljava/util/ArrayList;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v0, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    if-eqz v0, :cond_43

    const-string v2, "jp.co.evangelion.nervhome.action.launcheraction"

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_75

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "launcher_action_icon_id"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->d:Landroid/graphics/drawable/Drawable;

    :cond_43
    :goto_43
    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_5f

    iget v0, p0, Ljp/co/evangelion/nervhome/icons/b;->f:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervhome/icons/b;->f:I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->d:Landroid/graphics/drawable/Drawable;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->e:Landroid/graphics/Bitmap;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->e:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5f

    iget v0, p0, Ljp/co/evangelion/nervhome/icons/b;->f:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervhome/icons/b;->f:I

    :cond_5f
    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/icons/b;->a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v1

    sget v2, Ljp/co/evangelion/nervhome/icons/d;->a:I

    invoke-direct {p0, v0, v1, v2}, Ljp/co/evangelion/nervhome/icons/b;->a(Landroid/content/res/Resources;Ljava/lang/String;I)V

    return-void

    :cond_75
    iget-object v1, p0, Ljp/co/evangelion/nervhome/icons/b;->a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    :try_start_7b
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getActivityIcon(Landroid/content/Intent;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->d:Landroid/graphics/drawable/Drawable;
    :try_end_81
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7b .. :try_end_81} :catch_82

    goto :goto_43

    :catch_82
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_43
.end method

.method private a(Landroid/content/res/Resources;Ljava/lang/String;I)V
    .registers 9

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v0, 0x0

    :goto_6
    if-ge v0, v2, :cond_26

    aget-object v3, v1, v0

    const-string v4, "drawable"

    invoke-virtual {p1, v3, v4, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_23

    const-string v4, "drawable"

    invoke-virtual {p1, v3, v4, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_23

    iget-object v4, p0, Ljp/co/evangelion/nervhome/icons/b;->c:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_26
    return-void
.end method


# virtual methods
.method public final getCount()I
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v1, p0, Ljp/co/evangelion/nervhome/icons/b;->f:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final getItem(I)Ljava/lang/Object;
    .registers 6

    if-nez p1, :cond_17

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_17

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->d:Landroid/graphics/drawable/Drawable;

    instance-of v0, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_15

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->d:Landroid/graphics/drawable/Drawable;

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_14
    return-object v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14

    :cond_17
    const/4 v0, 0x1

    if-ne p1, v0, :cond_21

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->e:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_21

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->e:Landroid/graphics/Bitmap;

    goto :goto_14

    :cond_21
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v0, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->c:Ljava/util/ArrayList;

    iget v3, p0, Ljp/co/evangelion/nervhome/icons/b;->f:I

    sub-int v3, p1, v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v2, v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_14
.end method

.method public final getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    const/16 v1, 0x18

    if-nez p2, :cond_23

    new-instance p2, Landroid/widget/ImageView;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->b:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->b(Ljp/co/evangelion/nervhome/icons/DefaultIcons;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p2, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    :goto_17
    if-nez p1, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->d:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_22
    return-object p2

    :cond_23
    check-cast p2, Landroid/widget/ImageView;

    goto :goto_17

    :cond_26
    const/4 v0, 0x1

    if-ne p1, v0, :cond_33

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->e:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_33

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->e:Landroid/graphics/Bitmap;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_22

    :cond_33
    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/b;->c:Ljava/util/ArrayList;

    iget v1, p0, Ljp/co/evangelion/nervhome/icons/b;->f:I

    sub-int v1, p1, v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_22
.end method
