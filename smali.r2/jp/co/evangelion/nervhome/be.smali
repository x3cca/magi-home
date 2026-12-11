.class public Ljp/co/evangelion/nervhome/be;
.super Ljava/lang/Object;


# static fields
.field public static a:Ljava/util/ArrayList;

.field public static b:Ljp/co/evangelion/nervhome/f;

.field private static final c:Ljava/text/Collator;

.field private static final n:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final o:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private d:Z

.field private e:Z

.field private f:Ljava/util/ArrayList;

.field private g:Ljava/util/ArrayList;

.field private h:Ljava/util/HashMap;

.field private i:Ljp/co/evangelion/nervhome/bg;

.field private j:Ljp/co/evangelion/nervhome/bi;

.field private k:Ljava/lang/Thread;

.field private l:Ljava/lang/Thread;

.field private final m:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v1, 0x1

    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/be;->c:Ljava/text/Collator;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Ljp/co/evangelion/nervhome/be;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Ljp/co/evangelion/nervhome/be;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/be;->m:Ljava/util/HashMap;

    return-void
.end method

.method static a(Landroid/content/pm/PackageManager;Landroid/content/Context;Landroid/content/pm/ActivityInfo;)Landroid/graphics/drawable/Drawable;
    .registers 4

    invoke-virtual {p2, p0}, Landroid/content/pm/PackageItemInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0, p1}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Landroid/content/pm/PackageManager;Landroid/content/pm/ActivityInfo;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p1, p0}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_18

    iget-object v0, p1, Landroid/content/pm/ComponentInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_18

    iget-object v0, p1, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    :cond_18
    return-object v0
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/be;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/be;)Ljava/util/HashMap;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->m:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/be;Ljava/util/HashMap;)Ljava/util/HashMap;
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/be;->h:Ljava/util/HashMap;

    return-object p1
.end method

.method private static a(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/util/List;
    .registers 8

    const/4 v0, 0x0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz v2, :cond_37

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    move v1, v0

    :goto_1e
    if-ge v1, v4, :cond_37

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v5, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_33

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_33
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1e

    :cond_37
    return-object v3
.end method

.method static synthetic a(Ljava/util/HashMap;J)Ljp/co/evangelion/nervhome/ca;
    .registers 4

    invoke-static {p0, p1, p2}, Ljp/co/evangelion/nervhome/be;->c(Ljava/util/HashMap;J)Ljp/co/evangelion/nervhome/ca;

    move-result-object v0

    return-object v0
.end method

.method static a(Landroid/content/Context;J)Ljp/co/evangelion/nervhome/e;
    .registers 21

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    sget-object v3, Ljp/co/evangelion/nervhome/bo;->a:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-nez v2, :cond_16

    const/4 v2, 0x0

    :goto_15
    return-object v2

    :cond_16
    :try_start_16
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_19
    invoke-interface {v2}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v3

    if-nez v3, :cond_e7

    const-string v3, "_id"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    cmp-long v3, v9, p1

    if-nez v3, :cond_dd

    const-string v3, "intent"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    const-string v4, "title"

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    const-string v4, "iconType"

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const-string v5, "icon"

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    const-string v5, "iconPackage"

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    const-string v6, "iconResource"

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    const-string v12, "container"

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    const-string v13, "itemType"

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v13

    const-string v14, "screen"

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v14

    const-string v15, "cellX"

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v15

    const-string v16, "cellY"

    move-object/from16 v0, v16

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v16

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v13

    if-eqz v13, :cond_7d

    const/16 v17, 0x1

    move/from16 v0, v17

    if-ne v13, v0, :cond_dd

    :cond_7d
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_80
    .catchall {:try_start_16 .. :try_end_80} :catchall_e2

    move-result-object v3

    const/16 v17, 0x0

    :try_start_83
    move/from16 v0, v17

    invoke-static {v3, v0}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;
    :try_end_88
    .catch Ljava/net/URISyntaxException; {:try_start_83 .. :try_end_88} :catch_cf
    .catchall {:try_start_83 .. :try_end_88} :catchall_e2

    move-result-object v17

    if-nez v13, :cond_d6

    :try_start_8b
    move-object/from16 v0, v17

    move-object/from16 v1, p0

    invoke-static {v8, v0, v1}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/pm/PackageManager;Landroid/content/Intent;Landroid/content/Context;)Ljp/co/evangelion/nervhome/e;

    move-result-object v3

    :goto_93
    if-nez v3, :cond_a0

    new-instance v3, Ljp/co/evangelion/nervhome/e;

    invoke-direct {v3}, Ljp/co/evangelion/nervhome/e;-><init>()V

    invoke-virtual {v8}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iput-object v4, v3, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    :cond_a0
    if-eqz v3, :cond_c9

    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    move-object/from16 v0, v17

    iput-object v0, v3, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    iput-wide v9, v3, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    int-to-long v4, v4

    iput-wide v4, v3, Ljp/co/evangelion/nervhome/ad;->n:J

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    iput v4, v3, Ljp/co/evangelion/nervhome/ad;->o:I

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    iput v4, v3, Ljp/co/evangelion/nervhome/ad;->p:I

    move/from16 v0, v16

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    iput v4, v3, Ljp/co/evangelion/nervhome/ad;->q:I
    :try_end_c9
    .catchall {:try_start_8b .. :try_end_c9} :catchall_e2

    :cond_c9
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    move-object v2, v3

    goto/16 :goto_15

    :catch_cf
    move-exception v3

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    const/4 v2, 0x0

    goto/16 :goto_15

    :cond_d6
    move-object/from16 v3, p0

    :try_start_d8
    invoke-static/range {v2 .. v7}, Ljp/co/evangelion/nervhome/be;->b(Landroid/database/Cursor;Landroid/content/Context;IIII)Ljp/co/evangelion/nervhome/e;

    move-result-object v3

    goto :goto_93

    :cond_dd
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_e0
    .catchall {:try_start_d8 .. :try_end_e0} :catchall_e2

    goto/16 :goto_19

    :catchall_e2
    move-exception v3

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    throw v3

    :cond_e7
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    const/4 v2, 0x0

    goto/16 :goto_15
.end method

.method static synthetic a(Landroid/content/pm/PackageManager;Landroid/content/Intent;Landroid/content/Context;)Ljp/co/evangelion/nervhome/e;
    .registers 4

    invoke-static {p0, p1, p2}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/pm/PackageManager;Landroid/content/Intent;Landroid/content/Context;)Ljp/co/evangelion/nervhome/e;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Landroid/content/pm/PackageManager;Ljava/util/HashMap;Landroid/content/pm/ResolveInfo;Landroid/content/Context;)Ljp/co/evangelion/nervhome/e;
    .registers 5

    invoke-static {p0, p1, p2, p3}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/pm/PackageManager;Ljava/util/HashMap;Landroid/content/pm/ResolveInfo;Landroid/content/Context;)Ljp/co/evangelion/nervhome/e;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Landroid/database/Cursor;Landroid/content/Context;IIII)Ljp/co/evangelion/nervhome/e;
    .registers 7

    invoke-static/range {p0 .. p5}, Ljp/co/evangelion/nervhome/be;->b(Landroid/database/Cursor;Landroid/content/Context;IIII)Ljp/co/evangelion/nervhome/e;

    move-result-object v0

    return-object v0
.end method

.method private static a(Ljp/co/evangelion/nervhome/f;Ljava/lang/String;Ljava/lang/String;)Ljp/co/evangelion/nervhome/e;
    .registers 8

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v2

    const/4 v0, 0x0

    move v1, v0

    :goto_6
    if-ge v1, v2, :cond_2d

    invoke-virtual {p0, v1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v3, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    invoke-virtual {v3}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_29

    :goto_28
    return-object v0

    :cond_29
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_6

    :cond_2d
    const/4 v0, 0x0

    goto :goto_28
.end method

.method static a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;)V
    .registers 7

    const/4 v4, 0x0

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {p1, v0}, Ljp/co/evangelion/nervhome/ad;->a(Landroid/content/ContentValues;)V

    iget-wide v2, p1, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-static {v2, v3}, Ljp/co/evangelion/nervhome/bo;->a(J)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v0, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method static a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIII)V
    .registers 15

    iget-wide v0, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_13

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-static/range {v0 .. v7}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIIIZ)V

    :goto_12
    return-void

    :cond_13
    invoke-static/range {p0 .. p6}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIII)V

    goto :goto_12
.end method

.method static a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIIIZ)V
    .registers 11

    iput-wide p2, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    iput p4, p1, Ljp/co/evangelion/nervhome/ad;->o:I

    iput p5, p1, Ljp/co/evangelion/nervhome/ad;->p:I

    iput p6, p1, Ljp/co/evangelion/nervhome/ad;->q:I

    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {p1, v1}, Ljp/co/evangelion/nervhome/ad;->a(Landroid/content/ContentValues;)V

    if-eqz p7, :cond_31

    sget-object v0, Ljp/co/evangelion/nervhome/bo;->a:Landroid/net/Uri;

    :goto_18
    invoke-virtual {v2, v0, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p1, Ljp/co/evangelion/nervhome/ad;->l:J

    :cond_30
    return-void

    :cond_31
    sget-object v0, Ljp/co/evangelion/nervhome/bo;->b:Landroid/net/Uri;

    goto :goto_18
.end method

.method static a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ca;)V
    .registers 8

    const/4 v5, 0x0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-wide v1, p1, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-static {v1, v2}, Ljp/co/evangelion/nervhome/bo;->a(J)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1, v5, v5}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    sget-object v1, Ljp/co/evangelion/nervhome/bo;->b:Landroid/net/Uri;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "container="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p1, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v5}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method private a(Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;Ljp/co/evangelion/nervhome/e;Landroid/content/Context;)V
    .registers 8

    invoke-static {p1, p2, p3, p4}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;Ljp/co/evangelion/nervhome/e;Landroid/content/Context;)V

    new-instance v0, Landroid/content/ComponentName;

    iget-object v1, p2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ComponentInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iget-object v2, p2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/be;->m:Ljava/util/HashMap;

    invoke-virtual {v1, v0, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/Launcher;Landroid/database/Cursor;IIILjp/co/evangelion/nervhome/bu;)V
    .registers 12

    const v5, 0x7f020042

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    packed-switch v0, :pswitch_data_4e

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p5, Ljp/co/evangelion/nervhome/bu;->f:Landroid/graphics/drawable/Drawable;

    :goto_14
    return-void

    :pswitch_15
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    :try_start_21
    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p5, Ljp/co/evangelion/nervhome/bu;->f:Landroid/graphics/drawable/Drawable;
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_31} :catch_41

    :goto_31
    new-instance v2, Landroid/content/Intent$ShortcutIconResource;

    invoke-direct {v2}, Landroid/content/Intent$ShortcutIconResource;-><init>()V

    iput-object v2, p5, Ljp/co/evangelion/nervhome/bu;->h:Landroid/content/Intent$ShortcutIconResource;

    iget-object v2, p5, Ljp/co/evangelion/nervhome/bu;->h:Landroid/content/Intent$ShortcutIconResource;

    iput-object v0, v2, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    iget-object v0, p5, Ljp/co/evangelion/nervhome/bu;->h:Landroid/content/Intent$ShortcutIconResource;

    iput-object v1, v0, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    goto :goto_14

    :catch_41
    move-exception v2

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p5, Ljp/co/evangelion/nervhome/bu;->f:Landroid/graphics/drawable/Drawable;

    goto :goto_31

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_15
    .end packed-switch
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/be;Ljp/co/evangelion/nervhome/Launcher;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/Launcher;Z)V

    return-void
.end method

.method static a(Ljp/co/evangelion/nervhome/ca;Ljp/co/evangelion/nervhome/ad;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ca;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method private static a([[ZILjp/co/evangelion/nervhome/ad;)V
    .registers 7

    iget v0, p2, Ljp/co/evangelion/nervhome/ad;->o:I

    if-ne v0, p1, :cond_27

    iget v0, p2, Ljp/co/evangelion/nervhome/ad;->p:I

    :goto_6
    iget v1, p2, Ljp/co/evangelion/nervhome/ad;->p:I

    iget v2, p2, Ljp/co/evangelion/nervhome/ad;->r:I

    add-int/2addr v1, v2

    if-ge v0, v1, :cond_27

    iget v1, p2, Ljp/co/evangelion/nervhome/ad;->q:I

    :goto_f
    iget v2, p2, Ljp/co/evangelion/nervhome/ad;->q:I

    iget v3, p2, Ljp/co/evangelion/nervhome/ad;->s:I

    add-int/2addr v2, v3

    if-ge v1, v2, :cond_24

    const/4 v2, 0x4

    if-ge v0, v2, :cond_21

    const/4 v2, 0x6

    if-ge v1, v2, :cond_21

    aget-object v2, p0, v0

    const/4 v3, 0x1

    aput-boolean v3, v2, v1

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_27
    return-void
.end method

.method static a(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)Z
    .registers 10

    const/4 v4, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervhome/bo;->a:Landroid/net/Uri;

    new-array v2, v4, [Ljava/lang/String;

    const-string v3, "title"

    aput-object v3, v2, v5

    const-string v3, "intent"

    aput-object v3, v2, v6

    const-string v3, "title=? and intent=?"

    new-array v4, v4, [Ljava/lang/String;

    aput-object p1, v4, v5

    invoke-virtual {p2, v5}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    :try_start_24
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_2c

    move-result v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return v1

    :catchall_2c
    move-exception v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    throw v1
.end method

.method private static a(Ljava/util/List;Landroid/content/ComponentName;)Z
    .registers 5

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_1f
    return v0

    :cond_20
    const/4 v0, 0x0

    goto :goto_1f
.end method

.method private a(Ljava/util/List;Ljp/co/evangelion/nervhome/f;Ljp/co/evangelion/nervhome/Launcher;)Z
    .registers 12

    const/4 v4, 0x1

    const/4 v2, 0x0

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    move v1, v2

    move v3, v2

    :goto_d
    if-ge v1, v6, :cond_3f

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v3, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ComponentInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iget-object v7, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-static {p2, v3, v7}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/f;Ljava/lang/String;Ljava/lang/String;)Ljp/co/evangelion/nervhome/e;

    move-result-object v3

    if-nez v3, :cond_37

    invoke-virtual {p3}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    iget-object v7, p0, Ljp/co/evangelion/nervhome/be;->m:Ljava/util/HashMap;

    invoke-static {v3, v7, v0, p3}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/pm/PackageManager;Ljava/util/HashMap;Landroid/content/pm/ResolveInfo;Landroid/content/Context;)Ljp/co/evangelion/nervhome/e;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_32
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    move v3, v4

    goto :goto_d

    :cond_37
    invoke-virtual {p3}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    invoke-direct {p0, v7, v0, v3, p3}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;Ljp/co/evangelion/nervhome/e;Landroid/content/Context;)V

    goto :goto_32

    :cond_3f
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_43
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_56

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    invoke-virtual {p2, v2}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    invoke-virtual {p2, v0}, Ljp/co/evangelion/nervhome/f;->a(Ljp/co/evangelion/nervhome/e;)V

    goto :goto_43

    :cond_56
    return v3
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/be;Z)Z
    .registers 2

    iput-boolean p1, p0, Ljp/co/evangelion/nervhome/be;->d:Z

    return p1
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/be;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/be;->g:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic b(Ljava/util/HashMap;J)Ljp/co/evangelion/nervhome/bu;
    .registers 4

    invoke-static {p0, p1, p2}, Ljp/co/evangelion/nervhome/be;->d(Ljava/util/HashMap;J)Ljp/co/evangelion/nervhome/bu;

    move-result-object v0

    return-object v0
.end method

.method private static b(Landroid/content/pm/PackageManager;Landroid/content/Intent;Landroid/content/Context;)Ljp/co/evangelion/nervhome/e;
    .registers 7

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_9

    const/4 v0, 0x0

    :goto_8
    return-object v0

    :cond_9
    invoke-virtual {p0, p1, v3}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    new-instance v0, Ljp/co/evangelion/nervhome/e;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/e;-><init>()V

    if-eqz v1, :cond_39

    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-static {p0, p2, v1}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Landroid/content/Context;Landroid/content/pm/ActivityInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    iget-object v2, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    if-eqz v2, :cond_28

    iget-object v2, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_2e

    :cond_28
    invoke-virtual {v1, p0}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    :cond_2e
    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    if-nez v1, :cond_36

    const-string v1, ""

    iput-object v1, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    :cond_36
    :goto_36
    iput v3, v0, Ljp/co/evangelion/nervhome/ad;->m:I

    goto :goto_8

    :cond_39
    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    goto :goto_36
.end method

.method private static b(Landroid/content/pm/PackageManager;Ljava/util/HashMap;Landroid/content/pm/ResolveInfo;Landroid/content/Context;)Ljp/co/evangelion/nervhome/e;
    .registers 8

    new-instance v1, Landroid/content/ComponentName;

    iget-object v0, p2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ComponentInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iget-object v2, p2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-direct {v1, v0, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    if-nez v0, :cond_29

    new-instance v0, Ljp/co/evangelion/nervhome/e;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/e;-><init>()V

    const-wide/16 v2, -0x1

    iput-wide v2, v0, Ljp/co/evangelion/nervhome/ad;->n:J

    invoke-static {p0, p2, v0, p3}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;Ljp/co/evangelion/nervhome/e;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/e;->a(Landroid/content/ComponentName;)V

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_29
    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljp/co/evangelion/nervhome/e;->a(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Ljp/co/evangelion/nervhome/e;->j:I

    return-object v0
.end method

.method private static b(Landroid/database/Cursor;Landroid/content/Context;IIII)Ljp/co/evangelion/nervhome/e;
    .registers 14

    const/4 v2, 0x0

    const/4 v7, 0x1

    new-instance v0, Ljp/co/evangelion/nervhome/e;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/e;-><init>()V

    iput v7, v0, Ljp/co/evangelion/nervhome/ad;->m:I

    invoke-interface {p0, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    packed-switch v1, :pswitch_data_80

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    iput-boolean v2, v0, Ljp/co/evangelion/nervhome/e;->h:Z

    :goto_1c
    return-object v0

    :pswitch_1d
    invoke-interface {p0, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, p4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    :try_start_29
    invoke-virtual {v3, v1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v4, v2, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-static {v4, p1}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iput-object v4, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_3d} :catch_51

    :goto_3d
    new-instance v3, Landroid/content/Intent$ShortcutIconResource;

    invoke-direct {v3}, Landroid/content/Intent$ShortcutIconResource;-><init>()V

    iput-object v3, v0, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    iget-object v3, v0, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    iput-object v1, v3, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    iput-object v2, v1, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    iput-boolean v7, v0, Ljp/co/evangelion/nervhome/e;->g:Z

    iput-boolean v7, v0, Ljp/co/evangelion/nervhome/e;->h:Z

    goto :goto_1c

    :catch_51
    move-exception v4

    invoke-virtual {v3}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iput-object v3, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    goto :goto_3d

    :pswitch_59
    invoke-interface {p0, p5}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    const/4 v2, 0x0

    :try_start_5e
    array-length v3, v1

    invoke-static {v1, v2, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-static {v1, p1}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v2, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v2, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_6e} :catch_73

    :goto_6e
    iput-boolean v7, v0, Ljp/co/evangelion/nervhome/e;->g:Z

    iput-boolean v7, v0, Ljp/co/evangelion/nervhome/e;->h:Z

    goto :goto_1c

    :catch_73
    move-exception v1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    goto :goto_6e

    nop

    :pswitch_data_80
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_59
    .end packed-switch
.end method

.method static b(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;)V
    .registers 6

    const/4 v3, 0x0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-wide v1, p1, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-static {v1, v2}, Ljp/co/evangelion/nervhome/bo;->a(J)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1, v3, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method static b(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIII)V
    .registers 13

    const/4 v5, 0x0

    iput-wide p2, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    iput p4, p1, Ljp/co/evangelion/nervhome/ad;->o:I

    iput p5, p1, Ljp/co/evangelion/nervhome/ad;->p:I

    iput p6, p1, Ljp/co/evangelion/nervhome/ad;->q:I

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "container"

    iget-wide v3, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v2, "cellX"

    iget v3, p1, Ljp/co/evangelion/nervhome/ad;->p:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "cellY"

    iget v3, p1, Ljp/co/evangelion/nervhome/ad;->q:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "screen"

    iget v3, p1, Ljp/co/evangelion/nervhome/ad;->o:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-wide v2, p1, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-static {v2, v3}, Ljp/co/evangelion/nervhome/bo;->a(J)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v0, v5, v5}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method private static b(Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;Ljp/co/evangelion/nervhome/e;Landroid/content/Context;)V
    .registers 5

    invoke-virtual {p1, p0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p2, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    iget-object v0, p2, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    if-nez v0, :cond_10

    iget-object v0, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    iput-object v0, p2, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    :cond_10
    iget-object v0, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-static {p0, p3, v0}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Landroid/content/Context;Landroid/content/pm/ActivityInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p2, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x0

    iput-boolean v0, p2, Ljp/co/evangelion/nervhome/e;->g:Z

    return-void
.end method

.method private declared-synchronized b(Ljp/co/evangelion/nervhome/Launcher;Z)V
    .registers 4

    monitor-enter p0

    :try_start_1
    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/be;->c(Ljp/co/evangelion/nervhome/Launcher;Z)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/be;)Z
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/be;->e:Z

    return v0
.end method

.method private static c(Ljava/util/HashMap;J)Ljp/co/evangelion/nervhome/ca;
    .registers 5

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ac;

    if-eqz v0, :cond_10

    instance-of v1, v0, Ljp/co/evangelion/nervhome/ca;

    if-nez v1, :cond_1c

    :cond_10
    new-instance v0, Ljp/co/evangelion/nervhome/ca;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/ca;-><init>()V

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1c
    check-cast v0, Ljp/co/evangelion/nervhome/ca;

    return-object v0
.end method

.method private c(Ljp/co/evangelion/nervhome/Launcher;Z)V
    .registers 6

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/be;->i()V

    new-instance v0, Ljp/co/evangelion/nervhome/bg;

    invoke-direct {v0, p0, p1, p2}, Ljp/co/evangelion/nervhome/bg;-><init>(Ljp/co/evangelion/nervhome/be;Ljp/co/evangelion/nervhome/Launcher;Z)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    const-string v2, "Applications Loader"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/be;->k:Ljava/lang/Thread;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->k:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static d(Ljava/util/HashMap;J)Ljp/co/evangelion/nervhome/bu;
    .registers 5

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ac;

    if-eqz v0, :cond_10

    instance-of v1, v0, Ljp/co/evangelion/nervhome/bu;

    if-nez v1, :cond_1c

    :cond_10
    new-instance v0, Ljp/co/evangelion/nervhome/bu;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/bu;-><init>()V

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1c
    check-cast v0, Ljp/co/evangelion/nervhome/bu;

    return-object v0
.end method

.method static d()Ljp/co/evangelion/nervhome/f;
    .registers 1

    sget-object v0, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    return-object v0
.end method

.method static synthetic e()Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    sget-object v0, Ljp/co/evangelion/nervhome/be;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method static synthetic f()Ljava/text/Collator;
    .registers 1

    sget-object v0, Ljp/co/evangelion/nervhome/be;->c:Ljava/text/Collator;

    return-object v0
.end method

.method private f(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)Z
    .registers 14

    const/4 v1, 0x1

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {v0, p2}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_75

    sget-object v0, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    if-eqz v0, :cond_75

    sget-object v6, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v8

    move v4, v3

    move v2, v3

    :goto_21
    if-ge v4, v8, :cond_48

    invoke-virtual {v6, v4}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v9, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v9}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_77

    invoke-static {v5, v9}, Ljp/co/evangelion/nervhome/be;->a(Ljava/util/List;Landroid/content/ComponentName;)Z

    move-result v9

    if-nez v9, :cond_77

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v0, v1

    :goto_43
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    move v2, v0

    goto :goto_21

    :cond_48
    iget-object v4, p0, Ljp/co/evangelion/nervhome/be;->m:Ljava/util/HashMap;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4e
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    invoke-virtual {v6, v3}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    invoke-virtual {v6, v0}, Ljp/co/evangelion/nervhome/f;->c(Ljp/co/evangelion/nervhome/e;)V

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4e

    :cond_6a
    invoke-direct {p0, v5, v6, p1}, Ljp/co/evangelion/nervhome/be;->a(Ljava/util/List;Ljp/co/evangelion/nervhome/f;Ljp/co/evangelion/nervhome/Launcher;)Z

    move-result v0

    if-nez v0, :cond_72

    if-eqz v2, :cond_73

    :cond_72
    :goto_72
    return v1

    :cond_73
    move v1, v3

    goto :goto_72

    :cond_75
    move v1, v3

    goto :goto_72

    :cond_77
    move v0, v2

    goto :goto_43
.end method

.method static synthetic g()Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    sget-object v0, Ljp/co/evangelion/nervhome/be;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method private declared-synchronized h()V
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->m:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    monitor-exit p0

    return-void

    :catchall_8
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized i()V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    if-eqz v0, :cond_17

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bg;->b()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bg;->a()V
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_22

    :try_start_12
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->k:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_17
    .catch Ljava/lang/InterruptedException; {:try_start_12 .. :try_end_17} :catch_19
    .catchall {:try_start_12 .. :try_end_17} :catchall_22

    :cond_17
    :goto_17
    monitor-exit p0

    return-void

    :catch_19
    move-exception v0

    :try_start_1a
    const-string v0, "HomeLoaders"

    const-string v1, "mApplicationsLoaderThread didn\'t exit in time"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catchall {:try_start_1a .. :try_end_21} :catchall_22

    goto :goto_17

    :catchall_22
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method final a(Landroid/content/pm/PackageManager;Ljp/co/evangelion/nervhome/e;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .registers 8

    iget-object v0, p2, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    if-eqz v1, :cond_d

    iget-boolean v0, p2, Ljp/co/evangelion/nervhome/e;->h:Z

    if-eqz v0, :cond_f

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return-object v0

    :cond_f
    new-instance v0, Landroid/content/ComponentName;

    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ComponentInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iget-object v3, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervhome/be;->m:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    if-nez v0, :cond_2f

    iget-object v0, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-static {p1, p3, v0}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Landroid/content/Context;Landroid/content/pm/ActivityInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_e

    :cond_2f
    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    goto :goto_e
.end method

.method final a(J)Ljp/co/evangelion/nervhome/ac;
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->h:Ljava/util/HashMap;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return-object v0

    :cond_6
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->h:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ac;

    goto :goto_5
.end method

.method final declared-synchronized a()V
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bg;->b()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bg;->a()V

    :cond_12
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->j:Ljp/co/evangelion/nervhome/bi;

    if-eqz v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->j:Ljp/co/evangelion/nervhome/bi;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bi;->b()Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->j:Ljp/co/evangelion/nervhome/bi;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bi;->a()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/be;->e:Z
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_28

    :cond_26
    monitor-exit p0

    return-void

    :catchall_28
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method final declared-synchronized a(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V
    .registers 9

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    if-eqz v0, :cond_13

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bg;->b()Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/be;->c(Ljp/co/evangelion/nervhome/Launcher;Z)V
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_4d

    :cond_11
    :goto_11
    monitor-exit p0

    return-void

    :cond_13
    if-eqz p2, :cond_11

    :try_start_15
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_11

    sget-object v0, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    if-eqz v0, :cond_11

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-static {v1, p2}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_11

    sget-object v2, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/be;->m:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_35
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    invoke-static {v1, v3, v0, p1}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/pm/PackageManager;Ljava/util/HashMap;Landroid/content/pm/ResolveInfo;Landroid/content/Context;)Ljp/co/evangelion/nervhome/e;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervhome/f;->a(Ljp/co/evangelion/nervhome/e;)V
    :try_end_4c
    .catchall {:try_start_15 .. :try_end_4c} :catchall_4d

    goto :goto_35

    :catchall_4d
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_50
    :try_start_50
    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/f;->c()V

    new-instance v0, Ljp/co/evangelion/nervhome/bf;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/bf;-><init>()V

    invoke-virtual {v2, v0}, Landroid/widget/ArrayAdapter;->sort(Ljava/util/Comparator;)V

    invoke-virtual {v2}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V
    :try_end_5e
    .catchall {:try_start_50 .. :try_end_5e} :catchall_4d

    goto :goto_11
.end method

.method final a(Ljp/co/evangelion/nervhome/ac;)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->h:Ljava/util/HashMap;

    if-nez v0, :cond_5

    :goto_4
    return-void

    :cond_5
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->h:Ljava/util/HashMap;

    iget-wide v1, p1, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4
.end method

.method final a(Ljp/co/evangelion/nervhome/ad;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    return-void
.end method

.method final a(Ljp/co/evangelion/nervhome/bd;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->g:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    return-void
.end method

.method final a(Ljp/co/evangelion/nervhome/ca;)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->h:Ljava/util/HashMap;

    iget-wide v1, p1, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method final a(ZLjp/co/evangelion/nervhome/Launcher;ZZ)V
    .registers 11

    if-eqz p1, :cond_16

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/be;->b()Z

    move-result v0

    if-eqz v0, :cond_16

    if-eqz p4, :cond_e

    const/4 v0, 0x1

    invoke-direct {p0, p2, v0}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/Launcher;Z)V

    :cond_e
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/be;->g:Ljava/util/ArrayList;

    invoke-virtual {p2, v0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :goto_15
    return-void

    :cond_16
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->j:Ljp/co/evangelion/nervhome/bi;

    if-eqz v0, :cond_5b

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->j:Ljp/co/evangelion/nervhome/bi;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bi;->b()Z

    move-result v0

    if-eqz v0, :cond_5b

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->j:Ljp/co/evangelion/nervhome/bi;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bi;->a()V

    :try_start_27
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->l:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_2c
    .catch Ljava/lang/InterruptedException; {:try_start_27 .. :try_end_2c} :catch_52

    :goto_2c
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->j:Ljp/co/evangelion/nervhome/bi;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/bi;->a(Ljp/co/evangelion/nervhome/bi;)Z

    move-result p4

    move v4, p4

    :goto_33
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/be;->e:Z

    new-instance v0, Ljp/co/evangelion/nervhome/bi;

    move-object v1, p0

    move-object v2, p2

    move v3, p3

    move v5, p1

    invoke-direct/range {v0 .. v5}, Ljp/co/evangelion/nervhome/bi;-><init>(Ljp/co/evangelion/nervhome/be;Ljp/co/evangelion/nervhome/Launcher;ZZZ)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/be;->j:Ljp/co/evangelion/nervhome/bi;

    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/be;->j:Ljp/co/evangelion/nervhome/bi;

    const-string v2, "Desktop Items Loader"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/be;->l:Ljava/lang/Thread;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->l:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_15

    :catch_52
    move-exception v0

    const-string v0, "HomeLoaders"

    const-string v1, "mDesktopLoaderThread didn\'t exit in time"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2c

    :cond_5b
    move v4, p4

    goto :goto_33
.end method

.method final a([[ZI)V
    .registers 9

    const/4 v1, 0x0

    iget-object v3, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    if-eqz v3, :cond_45

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v2, v1

    :goto_a
    if-ge v2, v4, :cond_45

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ad;

    iget v5, v0, Ljp/co/evangelion/nervhome/ad;->p:I

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ad;

    iget v0, v0, Ljp/co/evangelion/nervhome/ad;->r:I

    add-int/lit8 v0, v0, -0x1

    add-int/2addr v0, v5

    const/4 v5, 0x4

    if-ge v0, v5, :cond_41

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ad;

    iget v5, v0, Ljp/co/evangelion/nervhome/ad;->q:I

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ad;

    iget v0, v0, Ljp/co/evangelion/nervhome/ad;->s:I

    add-int/lit8 v0, v0, -0x1

    add-int/2addr v0, v5

    const/4 v5, 0x6

    if-ge v0, v5, :cond_41

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ad;

    invoke-static {p1, p2, v0}, Ljp/co/evangelion/nervhome/be;->a([[ZILjp/co/evangelion/nervhome/ad;)V

    :cond_41
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_a

    :cond_45
    iget-object v2, p0, Ljp/co/evangelion/nervhome/be;->g:Ljava/util/ArrayList;

    if-eqz v2, :cond_5c

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_4d
    if-ge v1, v3, :cond_5c

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ad;

    invoke-static {p1, p2, v0}, Ljp/co/evangelion/nervhome/be;->a([[ZILjp/co/evangelion/nervhome/ad;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4d

    :cond_5c
    return-void
.end method

.method final declared-synchronized a(Ljp/co/evangelion/nervhome/Launcher;Z)Z
    .registers 6

    const/4 v0, 0x0

    monitor-enter p0

    :try_start_2
    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/be;->d:Z

    if-eqz v1, :cond_13

    if-nez p2, :cond_13

    new-instance v1, Ljp/co/evangelion/nervhome/f;

    sget-object v2, Ljp/co/evangelion/nervhome/be;->a:Ljava/util/ArrayList;

    invoke-direct {v1, p1, v2}, Ljp/co/evangelion/nervhome/f;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    sput-object v1, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_34

    :goto_11
    monitor-exit p0

    return v0

    :cond_13
    :try_start_13
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/be;->i()V

    if-eqz p2, :cond_1b

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/be;->h()V

    :cond_1b
    sget-object v0, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x2a

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Ljp/co/evangelion/nervhome/be;->a:Ljava/util/ArrayList;

    new-instance v0, Ljp/co/evangelion/nervhome/f;

    sget-object v1, Ljp/co/evangelion/nervhome/be;->a:Ljava/util/ArrayList;

    invoke-direct {v0, p1, v1}, Ljp/co/evangelion/nervhome/f;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    sput-object v0, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/be;->d:Z
    :try_end_32
    .catchall {:try_start_13 .. :try_end_32} :catchall_34

    const/4 v0, 0x1

    goto :goto_11

    :catchall_34
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method final b(Landroid/content/Context;J)Ljp/co/evangelion/nervhome/ac;
    .registers 13

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervhome/bo;->a:Landroid/net/Uri;

    const-string v3, "_id=? and (itemType=? or itemType=?)"

    new-array v4, v8, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v7

    move-object v5, v2

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_26
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_8a

    const-string v0, "itemType"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    const-string v3, "title"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    const-string v4, "container"

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const-string v5, "screen"

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    const-string v6, "cellX"

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    const-string v7, "cellY"

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    packed-switch v0, :pswitch_data_94

    :goto_57
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ljp/co/evangelion/nervhome/ac;->b:Ljava/lang/CharSequence;

    iput-wide p2, v2, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v3, v0

    iput-wide v3, v2, Ljp/co/evangelion/nervhome/ad;->n:J

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v2, Ljp/co/evangelion/nervhome/ad;->o:I

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v2, Ljp/co/evangelion/nervhome/ad;->p:I

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v2, Ljp/co/evangelion/nervhome/ad;->q:I
    :try_end_78
    .catchall {:try_start_26 .. :try_end_78} :catchall_8e

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :goto_7b
    return-object v2

    :pswitch_7c
    :try_start_7c
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->h:Ljava/util/HashMap;

    invoke-static {v0, p2, p3}, Ljp/co/evangelion/nervhome/be;->c(Ljava/util/HashMap;J)Ljp/co/evangelion/nervhome/ca;

    move-result-object v2

    goto :goto_57

    :pswitch_83
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->h:Ljava/util/HashMap;

    invoke-static {v0, p2, p3}, Ljp/co/evangelion/nervhome/be;->d(Ljava/util/HashMap;J)Ljp/co/evangelion/nervhome/bu;
    :try_end_88
    .catchall {:try_start_7c .. :try_end_88} :catchall_8e

    move-result-object v2

    goto :goto_57

    :cond_8a
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_7b

    :catchall_8e
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw v0

    nop

    :pswitch_data_94
    .packed-switch 0x2
        :pswitch_7c
        :pswitch_83
    .end packed-switch
.end method

.method final declared-synchronized b(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V
    .registers 10

    const/4 v0, 0x0

    monitor-enter p0

    :try_start_2
    iget-object v1, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    if-eqz v1, :cond_17

    iget-object v1, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/bg;->b()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/be;->h()V

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/be;->c(Ljp/co/evangelion/nervhome/Launcher;Z)V
    :try_end_15
    .catchall {:try_start_2 .. :try_end_15} :catchall_73

    :cond_15
    :goto_15
    monitor-exit p0

    return-void

    :cond_17
    if-eqz p2, :cond_15

    :try_start_19
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_15

    sget-object v1, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    if-eqz v1, :cond_15

    sget-object v2, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sget-object v4, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v1, v0

    :goto_31
    if-ge v1, v5, :cond_50

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v6, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v6}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4c

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4c
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_31

    :cond_50
    iget-object v1, p0, Ljp/co/evangelion/nervhome/be;->m:Ljava/util/HashMap;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_56
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_76

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervhome/f;->c(Ljp/co/evangelion/nervhome/e;)V

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_72
    .catchall {:try_start_19 .. :try_end_72} :catchall_73

    goto :goto_56

    :catchall_73
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_76
    :try_start_76
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_15

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/f;->c()V
    :try_end_7f
    .catchall {:try_start_76 .. :try_end_7f} :catchall_73

    goto :goto_15
.end method

.method final b(Ljp/co/evangelion/nervhome/ad;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_9
    return-void
.end method

.method final b(Ljp/co/evangelion/nervhome/bd;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->g:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_9
    return-void
.end method

.method final b()Z
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    if-eqz v0, :cond_e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/be;->e:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method final c()V
    .registers 8

    const/4 v1, 0x0

    const/4 v6, 0x0

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/be;->i()V

    sput-object v6, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    sget-object v3, Ljp/co/evangelion/nervhome/be;->a:Ljava/util/ArrayList;

    if-eqz v3, :cond_21

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v2, v1

    :goto_10
    if-ge v2, v4, :cond_21

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v6}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_10

    :cond_21
    iget-object v3, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    if-eqz v3, :cond_43

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v2, v1

    :goto_2a
    if-ge v2, v4, :cond_43

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ad;

    iget v5, v0, Ljp/co/evangelion/nervhome/ad;->m:I

    packed-switch v5, :pswitch_data_76

    :goto_37
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2a

    :pswitch_3b
    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v6}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    goto :goto_37

    :cond_43
    iget-object v2, p0, Ljp/co/evangelion/nervhome/be;->g:Ljava/util/ArrayList;

    if-eqz v2, :cond_59

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_4b
    if-ge v1, v3, :cond_59

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/bd;

    iput-object v6, v0, Ljp/co/evangelion/nervhome/bd;->b:Landroid/appwidget/AppWidgetHostView;

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4b

    :cond_59
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->m:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_63
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_75

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v6}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    goto :goto_63

    :cond_75
    return-void

    :pswitch_data_76
    .packed-switch 0x0
        :pswitch_3b
        :pswitch_3b
    .end packed-switch
.end method

.method final declared-synchronized c(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V
    .registers 13

    const/4 v1, 0x1

    const/4 v0, 0x0

    monitor-enter p0

    :try_start_3
    iget-object v2, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    if-eqz v2, :cond_15

    iget-object v2, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/bg;->b()Z

    move-result v2

    if-eqz v2, :cond_15

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/be;->c(Ljp/co/evangelion/nervhome/Launcher;Z)V
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_5e

    :cond_13
    :goto_13
    monitor-exit p0

    return-void

    :cond_15
    if-eqz p2, :cond_13

    :try_start_17
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_13

    sget-object v2, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    if-eqz v2, :cond_13

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    sget-object v5, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    invoke-static {v4, p2}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    move v3, v0

    move v2, v0

    :goto_31
    if-ge v3, v7, :cond_52

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v8, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v8, v8, Landroid/content/pm/ComponentInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v8, v8, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iget-object v9, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v9, v9, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-static {v5, v8, v9}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/f;Ljava/lang/String;Ljava/lang/String;)Ljp/co/evangelion/nervhome/e;

    move-result-object v8

    if-eqz v8, :cond_63

    invoke-direct {p0, v4, v0, v8, p1}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;Ljp/co/evangelion/nervhome/e;Landroid/content/Context;)V

    move v0, v1

    :goto_4d
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    move v2, v0

    goto :goto_31

    :cond_52
    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/be;->f(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_61

    :goto_58
    if-eqz v1, :cond_13

    invoke-virtual {v5}, Ljp/co/evangelion/nervhome/f;->c()V
    :try_end_5d
    .catchall {:try_start_17 .. :try_end_5d} :catchall_5e

    goto :goto_13

    :catchall_5e
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_61
    move v1, v2

    goto :goto_58

    :cond_63
    move v0, v2

    goto :goto_4d
.end method

.method final c(Ljp/co/evangelion/nervhome/ad;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljp/co/evangelion/nervhome/e;

    if-eqz v0, :cond_32

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    const/4 v1, 0x0

    iput v1, v0, Ljp/co/evangelion/nervhome/e;->b:I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/be;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    const/4 v1, 0x0

    iput v1, v0, Ljp/co/evangelion/nervhome/e;->c:I
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_32} :catch_33

    :cond_32
    :goto_32
    return-void

    :catch_33
    move-exception v0

    goto :goto_32
.end method

.method final declared-synchronized d(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    if-eqz v0, :cond_13

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bg;->b()Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/be;->c(Ljp/co/evangelion/nervhome/Launcher;Z)V
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_2b

    :cond_11
    :goto_11
    monitor-exit p0

    return-void

    :cond_13
    if-eqz p2, :cond_11

    :try_start_15
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_11

    sget-object v0, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    if-eqz v0, :cond_11

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/be;->f(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    sget-object v0, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/f;->c()V
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_2b

    goto :goto_11

    :catchall_2b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method final declared-synchronized e(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V
    .registers 9

    const/4 v1, 0x0

    monitor-enter p0

    :try_start_2
    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    if-eqz v0, :cond_14

    iget-object v0, p0, Ljp/co/evangelion/nervhome/be;->i:Ljp/co/evangelion/nervhome/bg;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bg;->b()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/be;->c(Ljp/co/evangelion/nervhome/Launcher;Z)V
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_5d

    :cond_12
    :goto_12
    monitor-exit p0

    return-void

    :cond_14
    if-eqz p2, :cond_55

    :try_start_16
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_55

    sget-object v0, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    if-eqz v0, :cond_55

    sget-object v0, Ljp/co/evangelion/nervhome/be;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v2, v1

    :goto_27
    if-ge v2, v3, :cond_55

    sget-object v0, Ljp/co/evangelion/nervhome/be;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v4, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    iget v5, v0, Ljp/co/evangelion/nervhome/ad;->m:I

    if-nez v5, :cond_60

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_60

    iget v4, v0, Ljp/co/evangelion/nervhome/e;->b:I

    if-eqz v4, :cond_60

    const/4 v1, 0x0

    iput v1, v0, Ljp/co/evangelion/nervhome/e;->b:I

    const/4 v1, 0x0

    iput v1, v0, Ljp/co/evangelion/nervhome/e;->c:I

    const/4 v0, 0x1

    :goto_50
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move v1, v0

    goto :goto_27

    :cond_55
    if-eqz v1, :cond_12

    sget-object v0, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V
    :try_end_5c
    .catchall {:try_start_16 .. :try_end_5c} :catchall_5d

    goto :goto_12

    :catchall_5d
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_60
    move v0, v1

    goto :goto_50
.end method
