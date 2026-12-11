.class public final Ljp/co/evangelion/nervhome/e;
.super Ljp/co/evangelion/nervhome/ad;


# static fields
.field static a:[Ljava/lang/String;

.field private static u:I


# instance fields
.field public b:I

.field public c:I

.field public d:Ljava/lang/CharSequence;

.field public e:Landroid/content/Intent;

.field public f:Landroid/graphics/drawable/Drawable;

.field g:Z

.field h:Z

.field i:I

.field j:I

.field k:Landroid/content/Intent$ShortcutIconResource;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "jp.co.evangelion.evaplayer/jp.co.evangelion.evaplayer.StartupActivity"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "jp.co.evangelion.nervagentapps/jp.co.evangelion.nervagentapps.NervStaffActivity"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "jp.co.evangelion.attack_of_8th_angel/com.unity3d.player.UnityPlayerProxyActivity"

    aput-object v2, v0, v1

    sput-object v0, Ljp/co/evangelion/nervhome/e;->a:[Ljava/lang/String;

    array-length v0, v0

    sput v0, Ljp/co/evangelion/nervhome/e;->u:I

    return-void
.end method

.method constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/ad;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/e;->i:I

    const v0, 0x7fffffff

    iput v0, p0, Ljp/co/evangelion/nervhome/e;->j:I

    const/4 v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->m:I

    return-void
.end method

.method public constructor <init>(Ljp/co/evangelion/nervhome/e;)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/ad;-><init>(Ljp/co/evangelion/nervhome/ad;)V

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/e;->i:I

    const v0, 0x7fffffff

    iput v0, p0, Ljp/co/evangelion/nervhome/e;->j:I

    invoke-virtual {p0, p1}, Ljp/co/evangelion/nervhome/e;->a(Ljp/co/evangelion/nervhome/ad;)V

    return-void
.end method

.method public static a(Ljava/lang/String;)I
    .registers 3

    if-eqz p0, :cond_15

    const/4 v0, 0x0

    :goto_3
    sget v1, Ljp/co/evangelion/nervhome/e;->u:I

    if-ge v0, v1, :cond_15

    sget-object v1, Ljp/co/evangelion/nervhome/e;->a:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    :goto_11
    return v0

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_15
    const v0, 0x7fffffff

    goto :goto_11
.end method


# virtual methods
.method final a(Landroid/content/ComponentName;)V
    .registers 4

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    const/high16 v1, 0x10200000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->m:I

    return-void
.end method

.method final a(Landroid/content/ContentValues;)V
    .registers 6

    const/4 v3, 0x0

    const/4 v1, 0x0

    invoke-super {p0, p1}, Ljp/co/evangelion/nervhome/ad;->a(Landroid/content/ContentValues;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    if-eqz v0, :cond_68

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_f
    const-string v2, "title"

    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    if-eqz v0, :cond_6a

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v0, v3}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v0

    :goto_1e
    const-string v2, "intent"

    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/e;->h:Z

    if-eqz v0, :cond_84

    const-string v0, "iconType"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    instance-of v0, v0, Ljp/co/evangelion/nervhome/z;

    if-eqz v0, :cond_6c

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    check-cast v0, Ljp/co/evangelion/nervhome/z;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/z;->a()Landroid/graphics/Bitmap;

    move-result-object v1

    :cond_3f
    :goto_3f
    if-eqz v1, :cond_67

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    mul-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x4

    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    :try_start_51
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {v1, v0, v3, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V

    const-string v0, "icon"

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V
    :try_end_67
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_67} :catch_7b

    :cond_67
    :goto_67
    return-void

    :cond_68
    move-object v0, v1

    goto :goto_f

    :cond_6a
    move-object v0, v1

    goto :goto_1e

    :cond_6c
    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    instance-of v0, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_3f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_3f

    :catch_7b
    move-exception v0

    const-string v0, "Favorite"

    const-string v1, "Could not write icon"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_67

    :cond_84
    const-string v0, "iconType"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    if-eqz v0, :cond_67

    const-string v0, "iconPackage"

    iget-object v1, p0, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    iget-object v1, v1, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "iconResource"

    iget-object v1, p0, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    iget-object v1, v1, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_67
.end method

.method final a(Ljp/co/evangelion/nervhome/ad;)V
    .registers 4

    instance-of v0, p1, Ljp/co/evangelion/nervhome/e;

    if-eqz v0, :cond_46

    check-cast p1, Ljp/co/evangelion/nervhome/e;

    iget-object v0, p1, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p1, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    iget-object v0, p1, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    if-eqz v0, :cond_32

    new-instance v0, Landroid/content/Intent$ShortcutIconResource;

    invoke-direct {v0}, Landroid/content/Intent$ShortcutIconResource;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    iget-object v1, p1, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    iget-object v1, v1, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    iget-object v1, p1, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    iget-object v1, v1, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    :cond_32
    iget-object v0, p1, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    iget-boolean v0, p1, Ljp/co/evangelion/nervhome/e;->g:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/e;->g:Z

    iget-boolean v0, p1, Ljp/co/evangelion/nervhome/e;->h:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/e;->h:Z

    iget v0, p1, Ljp/co/evangelion/nervhome/e;->b:I

    iput v0, p0, Ljp/co/evangelion/nervhome/e;->b:I

    iget v0, p1, Ljp/co/evangelion/nervhome/e;->c:I

    iput v0, p0, Ljp/co/evangelion/nervhome/e;->c:I

    :cond_46
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
