.class final Ljp/co/evangelion/nervhome/bi;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field static final synthetic a:Z


# instance fields
.field final synthetic b:Ljp/co/evangelion/nervhome/be;

.field private volatile c:Z

.field private volatile d:Z

.field private final e:Ljava/lang/ref/WeakReference;

.field private final f:Z

.field private final g:Z

.field private final h:Z

.field private final i:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_9
    sput-boolean v0, Ljp/co/evangelion/nervhome/bi;->a:Z

    return-void

    :cond_c
    const/4 v0, 0x0

    goto :goto_9
.end method

.method constructor <init>(Ljp/co/evangelion/nervhome/be;Ljp/co/evangelion/nervhome/Launcher;ZZZ)V
    .registers 7

    iput-object p1, p0, Ljp/co/evangelion/nervhome/bi;->b:Ljp/co/evangelion/nervhome/be;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p4, p0, Ljp/co/evangelion/nervhome/bi;->g:Z

    iput-boolean p5, p0, Ljp/co/evangelion/nervhome/bi;->h:Z

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/bi;->e:Ljava/lang/ref/WeakReference;

    iput-boolean p3, p0, Ljp/co/evangelion/nervhome/bi;->f:Z

    invoke-static {}, Ljp/co/evangelion/nervhome/be;->g()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/bi;->i:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bi;->d:Z

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/bi;)Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/bi;->g:Z

    return v0
.end method

.method private c()V
    .registers 32

    const/4 v1, 0x0

    invoke-static {v1}, Landroid/os/Process;->setThreadPriority(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljp/co/evangelion/nervhome/bi;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v7}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v7}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v13

    move-object/from16 v0, p0

    iget-boolean v2, v0, Ljp/co/evangelion/nervhome/bi;->f:Z

    if-eqz v2, :cond_bd

    sget-object v2, Ljp/co/evangelion/nervhome/bo;->a:Landroid/net/Uri;

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "_id"

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-string v5, "title"

    aput-object v5, v3, v4

    const/4 v4, 0x2

    const-string v5, "intent"

    aput-object v5, v3, v4

    const/4 v4, 0x3

    const-string v5, "itemType"

    aput-object v5, v3, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    const-string v3, "_id"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    const-string v4, "intent"

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const-string v5, "itemType"

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    const-string v6, "title"

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    :cond_54
    :goto_54
    :try_start_54
    move-object/from16 v0, p0

    iget-boolean v8, v0, Ljp/co/evangelion/nervhome/bi;->c:Z

    if-nez v8, :cond_ba

    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_5d
    .catchall {:try_start_54 .. :try_end_5d} :catchall_1c6

    move-result v8

    if-eqz v8, :cond_ba

    :try_start_60
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    if-nez v8, :cond_54

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_54

    const/4 v9, 0x0

    invoke-static {v8, v9}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v8

    const-string v9, "android.intent.action.MAIN"

    invoke-virtual {v8}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_54

    invoke-virtual {v8}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v8

    if-eqz v8, :cond_54

    const/4 v9, 0x0

    invoke-virtual {v13, v8, v9}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v8

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v13, v8}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Landroid/content/pm/ActivityInfo;)Ljava/lang/String;

    move-result-object v8

    if-eqz v9, :cond_98

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_54

    :cond_98
    new-instance v9, Landroid/content/ContentValues;

    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    const-string v10, "title"

    invoke-virtual {v9, v10, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v8, Ljp/co/evangelion/nervhome/bo;->b:Landroid/net/Uri;

    const-string v10, "_id=?"

    const/4 v11, 0x1

    new-array v11, v11, [Ljava/lang/String;

    const/4 v12, 0x0

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v11, v12

    invoke-virtual {v1, v8, v9, v10, v11}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_b7
    .catch Ljava/net/URISyntaxException; {:try_start_60 .. :try_end_b7} :catch_b8
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_60 .. :try_end_b7} :catch_352
    .catchall {:try_start_60 .. :try_end_b7} :catchall_1c6

    goto :goto_54

    :catch_b8
    move-exception v8

    goto :goto_54

    :cond_ba
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_bd
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    new-instance v16, Ljava/util/HashMap;

    invoke-direct/range {v16 .. v16}, Ljava/util/HashMap;-><init>()V

    sget-object v2, Ljp/co/evangelion/nervhome/bo;->a:Landroid/net/Uri;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_d6
    const-string v2, "_id"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v17

    const-string v2, "intent"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v18

    const-string v2, "title"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v19

    const-string v2, "iconType"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    const-string v2, "icon"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    const-string v2, "iconPackage"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const-string v2, "iconResource"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    const-string v2, "container"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v20

    const-string v2, "itemType"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v21

    const-string v2, "appWidgetId"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v22

    const-string v2, "screen"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v23

    const-string v2, "cellX"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v24

    const-string v2, "cellY"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v25

    const-string v2, "spanX"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v26

    const-string v2, "spanY"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v27

    const-string v2, "uri"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v28

    const-string v2, "displayMode"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v29

    :cond_13c
    :goto_13c
    move-object/from16 v0, p0

    iget-boolean v2, v0, Ljp/co/evangelion/nervhome/bi;->c:Z

    if-nez v2, :cond_2e9

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_145
    .catchall {:try_start_d6 .. :try_end_145} :catchall_1c1

    move-result v2

    if-eqz v2, :cond_2e9

    :try_start_148
    move/from16 v0, v21

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    packed-switch v2, :pswitch_data_356

    goto :goto_13c

    :pswitch_152
    move/from16 v0, v18

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_157
    .catch Ljava/lang/Exception; {:try_start_148 .. :try_end_157} :catch_1b7
    .catchall {:try_start_148 .. :try_end_157} :catchall_1c1

    move-result-object v8

    const/4 v9, 0x0

    :try_start_159
    invoke-static {v8, v9}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;
    :try_end_15c
    .catch Ljava/net/URISyntaxException; {:try_start_159 .. :try_end_15c} :catch_34c
    .catch Ljava/lang/Exception; {:try_start_159 .. :try_end_15c} :catch_1b7
    .catchall {:try_start_159 .. :try_end_15c} :catchall_1c1

    move-result-object v8

    if-nez v2, :cond_1cb

    :try_start_15f
    invoke-static {v13, v8, v7}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Landroid/content/Intent;Landroid/content/Context;)Ljp/co/evangelion/nervhome/e;

    move-result-object v2

    :goto_163
    if-nez v2, :cond_170

    new-instance v2, Ljp/co/evangelion/nervhome/e;

    invoke-direct {v2}, Ljp/co/evangelion/nervhome/e;-><init>()V

    invoke-virtual {v13}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    iput-object v9, v2, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    :cond_170
    if-eqz v2, :cond_13c

    move/from16 v0, v19

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v2, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    iput-object v8, v2, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    move/from16 v0, v17

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    iput-wide v8, v2, Ljp/co/evangelion/nervhome/ad;->l:J

    move/from16 v0, v20

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    int-to-long v9, v8

    iput-wide v9, v2, Ljp/co/evangelion/nervhome/ad;->n:J

    move/from16 v0, v23

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    iput v9, v2, Ljp/co/evangelion/nervhome/ad;->o:I

    move/from16 v0, v24

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    iput v9, v2, Ljp/co/evangelion/nervhome/ad;->p:I

    move/from16 v0, v25

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    iput v9, v2, Ljp/co/evangelion/nervhome/ad;->q:I

    sparse-switch v8, :sswitch_data_364

    move-object/from16 v0, p0

    iget-object v9, v0, Ljp/co/evangelion/nervhome/bi;->b:Ljp/co/evangelion/nervhome/be;

    int-to-long v8, v8

    move-object/from16 v0, v16

    invoke-static {v0, v8, v9}, Ljp/co/evangelion/nervhome/be;->a(Ljava/util/HashMap;J)Ljp/co/evangelion/nervhome/ca;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljp/co/evangelion/nervhome/ca;->a(Ljp/co/evangelion/nervhome/e;)V
    :try_end_1b6
    .catch Ljava/lang/Exception; {:try_start_15f .. :try_end_1b6} :catch_1b7
    .catchall {:try_start_15f .. :try_end_1b6} :catchall_1c1

    goto :goto_13c

    :catch_1b7
    move-exception v2

    :try_start_1b8
    const-string v8, "MAGI"

    const-string v9, "Desktop items loading interrupted:"

    invoke-static {v8, v9, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1bf
    .catchall {:try_start_1b8 .. :try_end_1bf} :catchall_1c1

    goto/16 :goto_13c

    :catchall_1c1
    move-exception v2

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw v2

    :catchall_1c6
    move-exception v1

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    throw v1

    :cond_1cb
    move-object v2, v7

    :try_start_1cc
    invoke-static/range {v1 .. v6}, Ljp/co/evangelion/nervhome/be;->a(Landroid/database/Cursor;Landroid/content/Context;IIII)Ljp/co/evangelion/nervhome/e;

    move-result-object v2

    goto :goto_163

    :sswitch_1d1
    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13c

    :pswitch_1d6
    move/from16 v0, v17

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    move-object/from16 v0, p0

    iget-object v2, v0, Ljp/co/evangelion/nervhome/bi;->b:Ljp/co/evangelion/nervhome/be;

    move-object/from16 v0, v16

    invoke-static {v0, v8, v9}, Ljp/co/evangelion/nervhome/be;->a(Ljava/util/HashMap;J)Ljp/co/evangelion/nervhome/ca;

    move-result-object v2

    move/from16 v0, v19

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v2, Ljp/co/evangelion/nervhome/ac;->b:Ljava/lang/CharSequence;

    iput-wide v8, v2, Ljp/co/evangelion/nervhome/ad;->l:J

    move/from16 v0, v20

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    int-to-long v9, v8

    iput-wide v9, v2, Ljp/co/evangelion/nervhome/ad;->n:J

    move/from16 v0, v23

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    iput v9, v2, Ljp/co/evangelion/nervhome/ad;->o:I

    move/from16 v0, v24

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    iput v9, v2, Ljp/co/evangelion/nervhome/ad;->p:I

    move/from16 v0, v25

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    iput v9, v2, Ljp/co/evangelion/nervhome/ad;->q:I

    sparse-switch v8, :sswitch_data_382

    goto/16 :goto_13c

    :sswitch_216
    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13c

    :pswitch_21b
    move/from16 v0, v17

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    move-object/from16 v0, p0

    iget-object v2, v0, Ljp/co/evangelion/nervhome/bi;->b:Ljp/co/evangelion/nervhome/be;

    move-object/from16 v0, v16

    invoke-static {v0, v8, v9}, Ljp/co/evangelion/nervhome/be;->b(Ljava/util/HashMap;J)Ljp/co/evangelion/nervhome/bu;

    move-result-object v12

    move/from16 v0, v18

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_230
    .catch Ljava/lang/Exception; {:try_start_1cc .. :try_end_230} :catch_1b7
    .catchall {:try_start_1cc .. :try_end_230} :catchall_1c1

    move-result-object v10

    const/4 v2, 0x0

    if-eqz v10, :cond_239

    const/4 v11, 0x0

    :try_start_235
    invoke-static {v10, v11}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;
    :try_end_238
    .catch Ljava/net/URISyntaxException; {:try_start_235 .. :try_end_238} :catch_34f
    .catch Ljava/lang/Exception; {:try_start_235 .. :try_end_238} :catch_1b7
    .catchall {:try_start_235 .. :try_end_238} :catchall_1c1

    move-result-object v2

    :cond_239
    :goto_239
    :try_start_239
    move/from16 v0, v19

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v12, Ljp/co/evangelion/nervhome/ac;->b:Ljava/lang/CharSequence;

    iput-wide v8, v12, Ljp/co/evangelion/nervhome/ad;->l:J

    move/from16 v0, v20

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v30

    move/from16 v0, v30

    int-to-long v8, v0

    iput-wide v8, v12, Ljp/co/evangelion/nervhome/ad;->n:J

    move/from16 v0, v23

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    iput v8, v12, Ljp/co/evangelion/nervhome/ad;->o:I

    move/from16 v0, v24

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    iput v8, v12, Ljp/co/evangelion/nervhome/ad;->p:I

    move/from16 v0, v25

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    iput v8, v12, Ljp/co/evangelion/nervhome/ad;->q:I

    move/from16 v0, v28

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    iput-object v8, v12, Ljp/co/evangelion/nervhome/bu;->d:Landroid/net/Uri;

    iput-object v2, v12, Ljp/co/evangelion/nervhome/bu;->c:Landroid/content/Intent;

    move/from16 v0, v29

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v12, Ljp/co/evangelion/nervhome/bu;->e:I

    move-object v8, v1

    move v9, v3

    move v10, v4

    move v11, v5

    invoke-static/range {v7 .. v12}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/Launcher;Landroid/database/Cursor;IIILjp/co/evangelion/nervhome/bu;)V

    sparse-switch v30, :sswitch_data_3a0

    goto/16 :goto_13c

    :sswitch_288
    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13c

    :pswitch_28d
    move/from16 v0, v22

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    new-instance v8, Ljp/co/evangelion/nervhome/bd;

    invoke-direct {v8, v2}, Ljp/co/evangelion/nervhome/bd;-><init>(I)V

    move/from16 v0, v17

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    iput-wide v9, v8, Ljp/co/evangelion/nervhome/ad;->l:J

    move/from16 v0, v23

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v8, Ljp/co/evangelion/nervhome/ad;->o:I

    move/from16 v0, v24

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v8, Ljp/co/evangelion/nervhome/ad;->p:I

    move/from16 v0, v25

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v8, Ljp/co/evangelion/nervhome/ad;->q:I

    move/from16 v0, v26

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v8, Ljp/co/evangelion/nervhome/ad;->r:I

    move/from16 v0, v27

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v8, Ljp/co/evangelion/nervhome/ad;->s:I

    move/from16 v0, v20

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    const/16 v9, -0x64

    if-eq v2, v9, :cond_2db

    const-string v2, "MAGI"

    const-string v8, "Widget found where container != CONTAINER_DESKTOP -- ignoring!"

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_13c

    :cond_2db
    move/from16 v0, v20

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v9, v2

    iput-wide v9, v8, Ljp/co/evangelion/nervhome/ad;->n:J

    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2e7
    .catch Ljava/lang/Exception; {:try_start_239 .. :try_end_2e7} :catch_1b7
    .catchall {:try_start_239 .. :try_end_2e7} :catchall_1c1

    goto/16 :goto_13c

    :cond_2e9
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    move-object/from16 v0, p0

    iget-object v2, v0, Ljp/co/evangelion/nervhome/bi;->b:Ljp/co/evangelion/nervhome/be;

    monitor-enter v2

    :try_start_2f1
    move-object/from16 v0, p0

    iget-boolean v1, v0, Ljp/co/evangelion/nervhome/bi;->c:Z

    if-nez v1, :cond_347

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v14}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v15}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object/from16 v0, p0

    iget-boolean v4, v0, Ljp/co/evangelion/nervhome/bi;->c:Z

    if-nez v4, :cond_318

    const-string v4, "HomeLoaders"

    const-string v5, "  ----> items cloned, ready to refresh UI"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v4, Ljp/co/evangelion/nervhome/bj;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v7, v1, v3}, Ljp/co/evangelion/nervhome/bj;-><init>(Ljp/co/evangelion/nervhome/bi;Ljp/co/evangelion/nervhome/Launcher;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-virtual {v7, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_318
    move-object/from16 v0, p0

    iget-boolean v1, v0, Ljp/co/evangelion/nervhome/bi;->g:Z

    if-eqz v1, :cond_329

    move-object/from16 v0, p0

    iget-object v1, v0, Ljp/co/evangelion/nervhome/bi;->b:Ljp/co/evangelion/nervhome/be;

    move-object/from16 v0, p0

    iget-boolean v3, v0, Ljp/co/evangelion/nervhome/bi;->h:Z

    invoke-static {v1, v7, v3}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/be;Ljp/co/evangelion/nervhome/Launcher;Z)V

    :cond_329
    move-object/from16 v0, p0

    iget-object v1, v0, Ljp/co/evangelion/nervhome/bi;->b:Ljp/co/evangelion/nervhome/be;

    invoke-static {v1, v14}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/be;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-object/from16 v0, p0

    iget-object v1, v0, Ljp/co/evangelion/nervhome/bi;->b:Ljp/co/evangelion/nervhome/be;

    invoke-static {v1, v15}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/be;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-object/from16 v0, p0

    iget-object v1, v0, Ljp/co/evangelion/nervhome/bi;->b:Ljp/co/evangelion/nervhome/be;

    move-object/from16 v0, v16

    invoke-static {v1, v0}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/be;Ljava/util/HashMap;)Ljava/util/HashMap;

    move-object/from16 v0, p0

    iget-object v1, v0, Ljp/co/evangelion/nervhome/bi;->b:Ljp/co/evangelion/nervhome/be;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/be;)Z

    :cond_347
    monitor-exit v2
    :try_end_348
    .catchall {:try_start_2f1 .. :try_end_348} :catchall_349

    return-void

    :catchall_349
    move-exception v1

    monitor-exit v2

    throw v1

    :catch_34c
    move-exception v2

    goto/16 :goto_13c

    :catch_34f
    move-exception v10

    goto/16 :goto_239

    :catch_352
    move-exception v8

    goto/16 :goto_54

    nop

    :pswitch_data_356
    .packed-switch 0x0
        :pswitch_152
        :pswitch_152
        :pswitch_1d6
        :pswitch_21b
        :pswitch_28d
    .end packed-switch

    :sswitch_data_364
    .sparse-switch
        -0x2bc -> :sswitch_1d1
        -0x258 -> :sswitch_1d1
        -0x1f4 -> :sswitch_1d1
        -0x190 -> :sswitch_1d1
        -0x12c -> :sswitch_1d1
        -0xc8 -> :sswitch_1d1
        -0x64 -> :sswitch_1d1
    .end sparse-switch

    :sswitch_data_382
    .sparse-switch
        -0x2bc -> :sswitch_216
        -0x258 -> :sswitch_216
        -0x1f4 -> :sswitch_216
        -0x190 -> :sswitch_216
        -0x12c -> :sswitch_216
        -0xc8 -> :sswitch_216
        -0x64 -> :sswitch_216
    .end sparse-switch

    :sswitch_data_3a0
    .sparse-switch
        -0x2bc -> :sswitch_288
        -0x258 -> :sswitch_288
        -0x1f4 -> :sswitch_288
        -0x190 -> :sswitch_288
        -0x12c -> :sswitch_288
        -0xc8 -> :sswitch_288
        -0x64 -> :sswitch_288
    .end sparse-switch
.end method


# virtual methods
.method final a()V
    .registers 4

    const-string v0, "HomeLoaders"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  ----> workspace loader "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Ljp/co/evangelion/nervhome/bi;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " stopped from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bi;->c:Z

    return-void
.end method

.method final b()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/bi;->d:Z

    if-nez v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method public final run()V
    .registers 2

    sget-boolean v0, Ljp/co/evangelion/nervhome/bi;->a:Z

    if-nez v0, :cond_e

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/bi;->d:Z

    if-eqz v0, :cond_e

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_e
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/bi;->c()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bi;->d:Z

    return-void
.end method
