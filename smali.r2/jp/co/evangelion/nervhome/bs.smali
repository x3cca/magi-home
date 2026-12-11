.class final Ljp/co/evangelion/nervhome/bs;
.super Landroid/widget/CursorAdapter;


# instance fields
.field private a:Z

.field private b:Landroid/view/LayoutInflater;

.field private final c:Ljava/util/HashMap;

.field private final d:Ljava/util/HashMap;

.field private final e:Ljp/co/evangelion/nervhome/Launcher;

.field private f:Landroid/graphics/Typeface;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/bu;Landroid/database/Cursor;)V
    .registers 7

    const/4 v0, 0x1

    invoke-direct {p0, p1, p3, v0}, Landroid/widget/CursorAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Z)V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/bs;->c:Ljava/util/HashMap;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/bs;->d:Ljava/util/HashMap;

    const/4 v1, 0x0

    iput-object v1, p0, Ljp/co/evangelion/nervhome/bs;->f:Landroid/graphics/Typeface;

    iget v1, p2, Ljp/co/evangelion/nervhome/bu;->e:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_34

    :goto_1a
    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bs;->a:Z

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/bs;->b:Landroid/view/LayoutInflater;

    iput-object p1, p0, Ljp/co/evangelion/nervhome/bs;->e:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bs;->e:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {p0}, Landroid/widget/CursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startManagingCursor(Landroid/database/Cursor;)V

    invoke-virtual {p1}, Ljp/co/evangelion/nervhome/Launcher;->n()Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/bs;->f:Landroid/graphics/Typeface;

    return-void

    :cond_34
    const/4 v0, 0x0

    goto :goto_1a
.end method

.method static a(Landroid/content/Context;Ljp/co/evangelion/nervhome/bu;)Landroid/database/Cursor;
    .registers 9

    const/4 v6, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p1, Ljp/co/evangelion/nervhome/bu;->d:Landroid/net/Uri;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, "name ASC"

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_f} :catch_11

    move-result-object v0

    :goto_10
    return-object v0

    :catch_11
    move-exception v0

    move-object v0, v6

    goto :goto_10
.end method

.method private a(Landroid/content/Context;Landroid/database/Cursor;Ljp/co/evangelion/nervhome/bt;)Landroid/graphics/drawable/Drawable;
    .registers 9

    const/4 v3, -0x1

    const/4 v1, 0x0

    iget v0, p3, Ljp/co/evangelion/nervhome/bt;->k:I

    if-eq v0, v3, :cond_8b

    iget v0, p3, Ljp/co/evangelion/nervhome/bt;->k:I

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v0

    move-object v2, v0

    :goto_d
    if-eqz v2, :cond_49

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bs;->d:Ljava/util/HashMap;

    iget-wide v3, p3, Ljp/co/evangelion/nervhome/bt;->e:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/SoftReference;

    if-eqz v0, :cond_89

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    :goto_25
    if-nez v0, :cond_48

    const/4 v0, 0x0

    array-length v1, v2

    invoke-static {v2, v0, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v0, Ljp/co/evangelion/nervhome/z;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/bs;->e:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v1, v2}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervhome/z;-><init>(Landroid/graphics/Bitmap;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/bs;->d:Ljava/util/HashMap;

    iget-wide v2, p3, Ljp/co/evangelion/nervhome/bt;->e:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-instance v3, Ljava/lang/ref/SoftReference;

    invoke-direct {v3, v0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_48
    :goto_48
    return-object v0

    :cond_49
    iget v0, p3, Ljp/co/evangelion/nervhome/bt;->l:I

    if-eq v0, v3, :cond_87

    iget v0, p3, Ljp/co/evangelion/nervhome/bt;->m:I

    if-eq v0, v3, :cond_87

    iget v0, p3, Ljp/co/evangelion/nervhome/bt;->l:I

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bs;->c:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_48

    :try_start_61
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget v3, p3, Ljp/co/evangelion/nervhome/bt;->m:I

    invoke-interface {p2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/nervhome/bs;->e:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v2, v3}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v2, p0, Ljp/co/evangelion/nervhome/bs;->c:Ljava/util/HashMap;

    invoke-virtual {v2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_61 .. :try_end_84} :catch_85

    goto :goto_48

    :catch_85
    move-exception v1

    goto :goto_48

    :cond_87
    move-object v0, v1

    goto :goto_48

    :cond_89
    move-object v0, v1

    goto :goto_25

    :cond_8b
    move-object v2, v1

    goto :goto_d
.end method


# virtual methods
.method final a()V
    .registers 4

    const/4 v2, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bs;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    goto :goto_b

    :cond_1b
    iget-object v0, p0, Ljp/co/evangelion/nervhome/bs;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bs;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2a
    :goto_2a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/SoftReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2a

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    goto :goto_2a

    :cond_42
    iget-object v0, p0, Ljp/co/evangelion/nervhome/bs;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    invoke-virtual {p0}, Landroid/widget/CursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_55

    :try_start_4d
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_56

    iget-object v1, p0, Ljp/co/evangelion/nervhome/bs;->e:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->stopManagingCursor(Landroid/database/Cursor;)V

    :cond_55
    return-void

    :catchall_56
    move-exception v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/bs;->e:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v2, v0}, Landroid/app/Activity;->stopManagingCursor(Landroid/database/Cursor;)V

    throw v1
.end method

.method public final bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 14

    const/4 v2, 0x1

    const/4 v9, -0x1

    const/4 v8, 0x0

    const/16 v5, 0x8

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/bt;

    iget v1, v0, Ljp/co/evangelion/nervhome/bt;->g:I

    invoke-interface {p3, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    iput-wide v6, v0, Ljp/co/evangelion/nervhome/bt;->e:J

    invoke-direct {p0, p2, p3, v0}, Ljp/co/evangelion/nervhome/bs;->a(Landroid/content/Context;Landroid/database/Cursor;Ljp/co/evangelion/nervhome/bt;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    iget-object v1, v0, Ljp/co/evangelion/nervhome/bt;->a:Landroid/widget/TextView;

    iget v4, v0, Ljp/co/evangelion/nervhome/bt;->h:I

    invoke-interface {p3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/bs;->a:Z

    if-nez v1, :cond_3e

    iget-object v1, v0, Ljp/co/evangelion/nervhome/bt;->a:Landroid/widget/TextView;

    invoke-virtual {v1, v8, v6, v8, v8}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :goto_2c
    iget v1, v0, Ljp/co/evangelion/nervhome/bt;->j:I

    if-eq v1, v9, :cond_77

    :try_start_30
    iget v1, v0, Ljp/co/evangelion/nervhome/bt;->j:I

    invoke-interface {p3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervhome/bt;->d:Landroid/content/Intent;
    :try_end_3d
    .catch Ljava/net/URISyntaxException; {:try_start_30 .. :try_end_3d} :catch_7a

    :goto_3d
    return-void

    :cond_3e
    if-eqz v6, :cond_67

    move v1, v2

    :goto_41
    iget-object v7, v0, Ljp/co/evangelion/nervhome/bt;->c:Landroid/widget/ImageView;

    if-eqz v1, :cond_69

    move v4, v3

    :goto_46
    invoke-virtual {v7, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eqz v1, :cond_50

    iget-object v1, v0, Ljp/co/evangelion/nervhome/bt;->c:Landroid/widget/ImageView;

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_50
    iget v1, v0, Ljp/co/evangelion/nervhome/bt;->i:I

    if-eq v1, v9, :cond_71

    iget v1, v0, Ljp/co/evangelion/nervhome/bt;->i:I

    invoke-interface {p3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6b

    iget-object v4, v0, Ljp/co/evangelion/nervhome/bt;->b:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Ljp/co/evangelion/nervhome/bt;->b:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2c

    :cond_67
    move v1, v3

    goto :goto_41

    :cond_69
    move v4, v5

    goto :goto_46

    :cond_6b
    iget-object v1, v0, Ljp/co/evangelion/nervhome/bt;->b:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2c

    :cond_71
    iget-object v1, v0, Ljp/co/evangelion/nervhome/bt;->b:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2c

    :cond_77
    iput-boolean v2, v0, Ljp/co/evangelion/nervhome/bt;->f:Z

    goto :goto_3d

    :catch_7a
    move-exception v0

    goto :goto_3d
.end method

.method public final newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 8

    const/4 v3, 0x0

    new-instance v2, Ljp/co/evangelion/nervhome/bt;

    invoke-direct {v2}, Ljp/co/evangelion/nervhome/bt;-><init>()V

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/bs;->a:Z

    if-nez v0, :cond_66

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bs;->b:Landroid/view/LayoutInflater;

    const v1, 0x7f030005

    invoke-virtual {v0, v1, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    :goto_14
    const v0, 0x7f090010

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v2, Ljp/co/evangelion/nervhome/bt;->a:Landroid/widget/TextView;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bs;->f:Landroid/graphics/Typeface;

    if-eqz v0, :cond_2a

    iget-object v0, v2, Ljp/co/evangelion/nervhome/bt;->a:Landroid/widget/TextView;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/bs;->f:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_2a
    const-string v0, "_id"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    iput v0, v2, Ljp/co/evangelion/nervhome/bt;->g:I

    const-string v0, "name"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    iput v0, v2, Ljp/co/evangelion/nervhome/bt;->h:I

    const-string v0, "description"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, v2, Ljp/co/evangelion/nervhome/bt;->i:I

    const-string v0, "intent"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, v2, Ljp/co/evangelion/nervhome/bt;->j:I

    const-string v0, "icon_bitmap"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, v2, Ljp/co/evangelion/nervhome/bt;->k:I

    const-string v0, "icon_resource"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, v2, Ljp/co/evangelion/nervhome/bt;->l:I

    const-string v0, "icon_package"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, v2, Ljp/co/evangelion/nervhome/bt;->m:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object v1

    :cond_66
    iget-object v0, p0, Ljp/co/evangelion/nervhome/bs;->b:Landroid/view/LayoutInflater;

    const v1, 0x7f030006

    invoke-virtual {v0, v1, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    const v0, 0x7f090012

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v2, Ljp/co/evangelion/nervhome/bt;->b:Landroid/widget/TextView;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bs;->f:Landroid/graphics/Typeface;

    if-eqz v0, :cond_85

    iget-object v0, v2, Ljp/co/evangelion/nervhome/bt;->b:Landroid/widget/TextView;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/bs;->f:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_85
    const v0, 0x7f090011

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v2, Ljp/co/evangelion/nervhome/bt;->c:Landroid/widget/ImageView;

    goto :goto_14
.end method
