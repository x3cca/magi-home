.class public Ljp/co/evangelion/nervhome/CustomShirtcutActivity;
.super Landroid/app/Activity;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field a:Landroid/content/pm/PackageManager;

.field private b:Landroid/widget/Button;

.field private c:Landroid/widget/ImageButton;

.field private d:Landroid/widget/Button;

.field private e:Landroid/widget/EditText;

.field private f:Landroid/graphics/Bitmap;

.field private g:Landroid/content/Intent;

.field private h:Landroid/content/Intent$ShortcutIconResource;

.field private i:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/CustomShirtcutActivity;)I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->i:I

    return v0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 12

    const v4, 0x7f08001a

    const/4 v7, 0x1

    const/4 v2, 0x0

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_e

    packed-switch p1, :pswitch_data_222

    :cond_e
    :goto_e
    return-void

    :pswitch_f
    const-string v0, "data"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->i:I

    if-le v0, v1, :cond_2f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-static {v0, p0}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    :cond_2f
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_e

    :pswitch_37
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    :try_start_3b
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iget v3, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->i:I

    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-float v1, v1

    int-to-float v3, v3

    div-float/2addr v1, v3

    float-to-int v1, v1

    iput v1, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->i:I

    if-le v0, v1, :cond_7e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-static {v0, p0}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    :cond_7e
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_85
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_85} :catch_86

    goto :goto_e

    :catch_86
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_e

    :pswitch_8b
    const-string v0, "icon"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->i:I

    if-le v0, v1, :cond_ab

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-static {v0, p0}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    :cond_ab
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_e

    :pswitch_b4
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080018

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "android.intent.extra.shortcut.NAME"

    invoke-virtual {p3, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v0, :cond_f3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f3

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.PICK_ACTIVITY"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.extra.INTENT"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v0, 0x4

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_e

    :cond_f3
    if-eqz v1, :cond_120

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_120

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljp/co/evangelion/nervhome/aw;->a()Ljp/co/evangelion/nervhome/aw;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/aw;->b()Landroid/widget/ListAdapter;

    move-result-object v1

    new-instance v2, Ljp/co/evangelion/nervhome/m;

    invoke-direct {v2, p0, v1}, Ljp/co/evangelion/nervhome/m;-><init>(Ljp/co/evangelion/nervhome/CustomShirtcutActivity;Landroid/widget/ListAdapter;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto/16 :goto_e

    :cond_120
    const/4 v0, 0x3

    invoke-virtual {p0, p3, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_e

    :pswitch_126
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_131

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iput-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    :cond_131
    invoke-virtual {p3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    :try_start_135
    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->a:Landroid/content/pm/PackageManager;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    :try_end_13b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_135 .. :try_end_13b} :catch_193

    move-result-object v0

    move-object v1, v0

    :goto_13d
    if-eqz v1, :cond_e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->a:Landroid/content/pm/PackageManager;

    invoke-virtual {v1, v0}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_14d

    iget-object v0, v1, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    :cond_14d
    new-instance v3, Landroid/content/Intent$ShortcutIconResource;

    invoke-direct {v3}, Landroid/content/Intent$ShortcutIconResource;-><init>()V

    iput-object v3, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v4, v1, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iput-object v4, v3, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    :try_start_15a
    iget-object v3, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->a:Landroid/content/pm/PackageManager;

    iget-object v4, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v4, v4, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v3

    iget-object v4, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    invoke-virtual {v1}, Landroid/content/pm/ComponentInfo;->getIconResource()I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;
    :try_end_170
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_15a .. :try_end_170} :catch_196
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_15a .. :try_end_170} :catch_19a

    :goto_170
    iput-object p3, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->g:Landroid/content/Intent;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->b:Landroid/widget/Button;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->a:Landroid/content/pm/PackageManager;

    invoke-virtual {v1, v3}, Landroid/content/pm/PackageItemInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {v1, v7}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->d:Landroid/widget/Button;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->e:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_e

    :catch_193
    move-exception v0

    move-object v1, v2

    goto :goto_13d

    :catch_196
    move-exception v3

    iput-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    goto :goto_170

    :catch_19a
    move-exception v3

    iput-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    goto :goto_170

    :pswitch_19e
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1a9

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iput-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    :cond_1a9
    const-string v0, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    const-string v1, "android.intent.extra.shortcut.NAME"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v1, "android.intent.extra.shortcut.ICON"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    iput-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    if-eqz v1, :cond_1f6

    new-instance v2, Ljp/co/evangelion/nervhome/z;

    invoke-static {v1, p0}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-direct {v2, v4}, Ljp/co/evangelion/nervhome/z;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    move-object v1, v2

    :goto_1cf
    if-nez v1, :cond_1d9

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_1d9
    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->g:Landroid/content/Intent;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->b:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {v0, v7}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->d:Landroid/widget/Button;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->e:Landroid/widget/EditText;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_e

    :cond_1f6
    const-string v1, "android.intent.extra.shortcut.ICON_RESOURCE"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    if-eqz v1, :cond_220

    instance-of v4, v1, Landroid/content/Intent$ShortcutIconResource;

    if-eqz v4, :cond_220

    :try_start_202
    check-cast v1, Landroid/content/Intent$ShortcutIconResource;

    iput-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->a:Landroid/content/pm/PackageManager;

    iget-object v4, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v4, v4, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v1

    iget-object v4, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v4, v4, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v1, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    :try_end_21d
    .catch Ljava/lang/Exception; {:try_start_202 .. :try_end_21d} :catch_21f

    move-result-object v1

    goto :goto_1cf

    :catch_21f
    move-exception v1

    :cond_220
    move-object v1, v2

    goto :goto_1cf

    :pswitch_data_222
    .packed-switch 0x1
        :pswitch_37
        :pswitch_b4
        :pswitch_19e
        :pswitch_126
        :pswitch_f
        :pswitch_8b
    .end packed-switch
.end method

.method public onClick(Landroid/view/View;)V
    .registers 7

    const v3, 0x7f020067

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->b:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_75

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const v2, 0x7f080018

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v2, 0x7f0800e0

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v2, 0x7f08001a

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v2, "android.intent.extra.shortcut.NAME"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const v2, 0x7f020040

    invoke-static {p0, v2}, Landroid/content/Intent$ShortcutIconResource;->fromContext(Landroid/content/Context;I)Landroid/content/Intent$ShortcutIconResource;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v3}, Landroid/content/Intent$ShortcutIconResource;->fromContext(Landroid/content/Context;I)Landroid/content/Intent$ShortcutIconResource;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v3}, Landroid/content/Intent$ShortcutIconResource;->fromContext(Landroid/content/Context;I)Landroid/content/Intent$ShortcutIconResource;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v2, "android.intent.extra.shortcut.ICON_RESOURCE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.PICK_ACTIVITY"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.extra.INTENT"

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.CREATE_SHORTCUT"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {v1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/4 v0, 0x2

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_74
    :goto_74
    return-void

    :cond_75
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_82

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Activity;->showDialog(I)V

    goto :goto_74

    :cond_82
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->d:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.extra.shortcut.INTENT"

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->g:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.shortcut.NAME"

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->e:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_d2

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_d2

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.intent.action.EDIT"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d2

    const-string v2, "EXTRA_APPLICATIONINFO"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d2

    const-string v2, "EXTRA_APPLICATIONINFO"

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    const-string v3, "EXTRA_APPLICATIONINFO"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    :cond_d2
    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    if-nez v1, :cond_e9

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    if-eqz v1, :cond_e1

    const-string v1, "android.intent.extra.shortcut.ICON_RESOURCE"

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    :cond_e1
    :goto_e1
    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_74

    :cond_e9
    const-string v1, "android.intent.extra.shortcut.ICON"

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    goto :goto_e1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v2, 0x0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_28

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v3, "jp.co.evangelion.nervhome.action.launcheraction"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-static {}, Ljp/co/evangelion/nervhome/aw;->a()Ljp/co/evangelion/nervhome/aw;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/aw;->a(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_28
    const v0, 0x7f030008

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    const v0, 0x7f090015

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->b:Landroid/widget/Button;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->b:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090014

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Landroid/view/View;->setEnabled(Z)V

    const v0, 0x7f090017

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->d:Landroid/widget/Button;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->d:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->d:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090016

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->e:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->a:Landroid/content/pm/PackageManager;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x1050000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->i:I

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_137

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_137

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v3, "android.intent.action.EDIT"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_137

    const-string v1, "EXTRA_APPLICATIONINFO"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_137

    const-string v1, "EXTRA_APPLICATIONINFO"

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v1, v3, v4}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;J)Ljp/co/evangelion/nervhome/e;

    move-result-object v0

    :goto_b2
    if-eqz v0, :cond_136

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->e:Landroid/widget/EditText;

    iget-object v3, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    iput-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->g:Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    iget-object v3, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {v1, v5}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->d:Landroid/widget/Button;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->g:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_145

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-class v3, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f6

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->g:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v3, "jp.co.evangelion.nervhome.action.launcheraction"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_136

    :cond_f6
    :try_start_f6
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->a:Landroid/content/pm/PackageManager;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    :try_end_fc
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_f6 .. :try_end_fc} :catch_13a

    move-result-object v0

    move-object v1, v0

    :goto_fe
    if-eqz v1, :cond_136

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->a:Landroid/content/pm/PackageManager;

    invoke-virtual {v1, v0}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_10e

    iget-object v0, v1, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    :cond_10e
    iget-object v3, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->b:Landroid/widget/Button;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Landroid/content/Intent$ShortcutIconResource;

    invoke-direct {v0}, Landroid/content/Intent$ShortcutIconResource;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v3, v1, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iput-object v3, v0, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    :try_start_120
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->a:Landroid/content/pm/PackageManager;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v3, v3, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    iget-object v3, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    invoke-virtual {v1}, Landroid/content/pm/ComponentInfo;->getIconResource()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;
    :try_end_136
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_120 .. :try_end_136} :catch_13d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_120 .. :try_end_136} :catch_141

    :cond_136
    :goto_136
    return-void

    :cond_137
    move-object v0, v2

    goto/16 :goto_b2

    :catch_13a
    move-exception v0

    move-object v1, v2

    goto :goto_fe

    :catch_13d
    move-exception v0

    iput-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    goto :goto_136

    :catch_141
    move-exception v0

    iput-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    goto :goto_136

    :cond_145
    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->b:Landroid/widget/Button;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_136
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .registers 3

    packed-switch p1, :pswitch_data_12

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object v0

    :goto_7
    return-object v0

    :pswitch_8
    new-instance v0, Ljp/co/evangelion/nervhome/n;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/n;-><init>(Ljp/co/evangelion/nervhome/CustomShirtcutActivity;)V

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/n;->a()Landroid/app/Dialog;

    move-result-object v0

    goto :goto_7

    :pswitch_data_12
    .packed-switch 0x1
        :pswitch_8
    .end packed-switch
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .registers 6

    if-eqz p1, :cond_5b

    invoke-virtual {p1}, Landroid/os/Bundle;->size()I

    move-result v0

    const/4 v1, 0x7

    if-lt v0, v1, :cond_5b

    const-string v0, "mBitmap"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    const-string v0, "mIntent"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->g:Landroid/content/Intent;

    const-string v0, "mIconResource"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent$ShortcutIconResource;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    const-string v0, "mIconResource"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->i:I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_3a
    :goto_3a
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->b:Landroid/widget/Button;

    const-string v1, "btPickActivity_text"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    const-string v1, "btPickIcon_enabled"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->d:Landroid/widget/Button;

    const-string v1, "btOk_enabled"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_5b
    invoke-super {p0, p1}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void

    :cond_5f
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    if-eqz v0, :cond_3a

    :try_start_63
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->a:Landroid/content/pm/PackageManager;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v1, v1, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v1, v1, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_80
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_63 .. :try_end_80} :catch_81

    goto :goto_3a

    :catch_81
    move-exception v0

    goto :goto_3a
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "mBitmap"

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->f:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v0, "mIntent"

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->g:Landroid/content/Intent;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v0, "mIconResource"

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->h:Landroid/content/Intent$ShortcutIconResource;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v0, "mIconSize"

    iget v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->i:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "btOk_enabled"

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->d:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/view/View;->isEnabled()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "btPickIcon_enabled"

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {v1}, Landroid/view/View;->isEnabled()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "btPickActivity_text"

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->b:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    return-void
.end method
