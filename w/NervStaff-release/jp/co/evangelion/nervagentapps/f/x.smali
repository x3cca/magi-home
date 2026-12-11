.class public final Ljp/co/evangelion/nervagentapps/f/x;
.super Ljava/lang/Object;


# instance fields
.field protected a:Landroid/graphics/Bitmap;

.field protected b:Ljava/lang/String;

.field protected c:Ljava/lang/String;

.field protected final d:Ljava/lang/String;

.field protected final e:Ljava/lang/String;

.field protected final f:Ljava/lang/String;

.field protected g:Z

.field protected h:Ljp/co/evangelion/nervagentapps/f/a/d;

.field protected i:Ljp/co/evangelion/nervagentapps/f/a/b;

.field private j:Ljp/co/evangelion/nervagentapps/f/y;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->a:Landroid/graphics/Bitmap;

    const-string v0, ""

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->b:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->c:Ljava/lang/String;

    const-string v0, "\u7ba1\u7406\u90e8\u60c5\u5831\u7ba1\u7406\u5c40\u4e8c\u8ab2"

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->d:Ljava/lang/String;

    const-string v0, "\u4e8c\u5c09"

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->e:Ljava/lang/String;

    const-string v0, "\u7b2c\u4e09\u65b0\u6771\u4eac\u5e02"

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->f:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->g:Z

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/d;->b:Ljp/co/evangelion/nervagentapps/f/a/d;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->h:Ljp/co/evangelion/nervagentapps/f/a/d;

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->b:Ljp/co/evangelion/nervagentapps/f/a/b;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->i:Ljp/co/evangelion/nervagentapps/f/a/b;

    return-void
.end method

.method private static b(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .registers 2

    :try_start_0
    const-string v0, "icon.png"

    invoke-virtual {p0, v0}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_5} :catch_b

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_a
    return-object v0

    :catch_b
    move-exception v0

    const/4 v0, 0x0

    goto :goto_a
.end method

.method private h()I
    .registers 6

    const/4 v4, 0x1

    const/4 v0, 0x0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/x;->j:Ljp/co/evangelion/nervagentapps/f/y;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    :try_start_8
    const-string v2, "select DBNo, FirstName, LastName, SilentMode, Volume, Snooze, Class from common;"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z
    :try_end_12
    .catch Landroid/database/SQLException; {:try_start_8 .. :try_end_12} :catch_4d

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljp/co/evangelion/nervagentapps/f/x;->a(Ljava/lang/String;)V

    const/4 v3, 0x2

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljp/co/evangelion/nervagentapps/f/x;->b(Ljava/lang/String;)V

    const/4 v3, 0x3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    if-nez v3, :cond_6b

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/f/x;->a(Z)V

    :cond_2e
    :goto_2e
    const/4 v3, 0x4

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {v3}, Ljp/co/evangelion/nervagentapps/f/a/d;->a(I)Ljp/co/evangelion/nervagentapps/f/a/d;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljp/co/evangelion/nervagentapps/f/x;->a(Ljp/co/evangelion/nervagentapps/f/a/d;)V

    const/4 v3, 0x5

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {v3}, Ljp/co/evangelion/nervagentapps/f/a/b;->a(I)Ljp/co/evangelion/nervagentapps/f/a/b;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljp/co/evangelion/nervagentapps/f/x;->a(Ljp/co/evangelion/nervagentapps/f/a/b;)V

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :goto_4c
    return v0

    :catch_4d
    move-exception v0

    const-string v2, "SettingDataStorage"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed select setting data :"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    const/4 v0, -0x1

    goto :goto_4c

    :cond_6b
    if-ne v3, v4, :cond_2e

    invoke-virtual {p0, v4}, Ljp/co/evangelion/nervagentapps/f/x;->a(Z)V

    goto :goto_2e
.end method


# virtual methods
.method public final a()Landroid/graphics/Bitmap;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->a:Landroid/graphics/Bitmap;

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-object v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final a(Landroid/content/Context;)V
    .registers 4

    monitor-enter p0

    :try_start_1
    new-instance v0, Ljp/co/evangelion/nervagentapps/f/y;

    invoke-direct {v0, p0, p1}, Ljp/co/evangelion/nervagentapps/f/y;-><init>(Ljp/co/evangelion/nervagentapps/f/x;Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->j:Ljp/co/evangelion/nervagentapps/f/y;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->j:Ljp/co/evangelion/nervagentapps/f/y;

    if-nez v0, :cond_15

    const-string v0, "SettingDataStorage"

    const-string v1, "not found settings DB."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit p0

    :goto_14
    return-void

    :cond_15
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/f/x;->h()I

    invoke-static {p1}, Ljp/co/evangelion/nervagentapps/f/x;->b(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->a:Landroid/graphics/Bitmap;

    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_20

    goto :goto_14

    :catchall_20
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final a(Landroid/graphics/Bitmap;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/x;->a:Landroid/graphics/Bitmap;

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-void

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final a(Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/x;->b:Ljava/lang/String;

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-void

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/a/b;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/x;->i:Ljp/co/evangelion/nervagentapps/f/a/b;

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-void

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/a/d;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/x;->h:Ljp/co/evangelion/nervagentapps/f/a/d;

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-void

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final a(Z)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iput-boolean p1, p0, Ljp/co/evangelion/nervagentapps/f/x;->g:Z

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-void

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->b:Ljava/lang/String;

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-object v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final b(Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/x;->c:Ljava/lang/String;

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-void

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final c()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->c:Ljava/lang/String;

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-object v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final d()Z
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->g:Z

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final e()Ljp/co/evangelion/nervagentapps/f/a/d;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->h:Ljp/co/evangelion/nervagentapps/f/a/d;

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-object v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final f()Ljp/co/evangelion/nervagentapps/f/a/b;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->i:Ljp/co/evangelion/nervagentapps/f/a/b;

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-object v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final g()I
    .registers 8

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->j:Ljp/co/evangelion/nervagentapps/f/y;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const-string v0, "FirstName"

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/f/x;->b:Ljava/lang/String;

    invoke-virtual {v3, v0, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LastName"

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/f/x;->c:Ljava/lang/String;

    invoke-virtual {v3, v0, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "SilentMode"

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/x;->g:Z

    if-eqz v0, :cond_61

    const/4 v0, 0x1

    :goto_21
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "Volume"

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/f/x;->h:Ljp/co/evangelion/nervagentapps/f/a/d;

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/a/d;->a()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "Snooze"

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/f/x;->i:Ljp/co/evangelion/nervagentapps/f/a/b;

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/a/b;->a()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "common"

    const-string v4, "DBNo=1"

    const/4 v5, 0x0

    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    int-to-long v3, v0

    const-wide/16 v5, -0x1

    cmp-long v0, v3, v5

    if-nez v0, :cond_5d

    const-string v0, "SettingDataStorage"

    const-string v3, "Failed update : settings.db"

    invoke-static {v0, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5d
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return v1

    :cond_61
    move v0, v1

    goto :goto_21
.end method
