.class public final Ljp/co/evangelion/nervagentapps/f/b;
.super Ljava/lang/Object;


# instance fields
.field private a:Ljp/co/evangelion/nervagentapps/f/d;

.field private b:Ljava/util/ArrayList;

.field private c:Ljava/lang/Integer;

.field private d:J


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    const/16 v0, 0x14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->d:J

    return-void
.end method

.method private c(Ljp/co/evangelion/nervagentapps/f/a;)I
    .registers 11

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->a:Ljp/co/evangelion/nervagentapps/f/d;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v6

    const-string v0, "Id"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "Used"

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->e()Z

    move-result v0

    if-eqz v0, :cond_ce

    move v0, v1

    :goto_23
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v5, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-string v0, "Enable"

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->g()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v5, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-string v0, "Vibrate"

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->k()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v5, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-string v0, "Hour"

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->h()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v3

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/a/c;->a()S

    move-result v3

    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    invoke-virtual {v5, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Short;)V

    const-string v0, "Minute"

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->h()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v3

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/a/c;->b()S

    move-result v3

    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    invoke-virtual {v5, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Short;)V

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/g;->a()[Ljp/co/evangelion/nervagentapps/f/a/f;

    move-result-object v7

    move v0, v1

    move v3, v1

    :goto_6e
    sget-object v8, Ljp/co/evangelion/nervagentapps/f/a/e;->h:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v8}, Ljp/co/evangelion/nervagentapps/f/a/e;->a()I

    move-result v8

    if-lt v0, v8, :cond_d1

    const-string v0, "Week"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "ContactId"

    iget-object v2, p1, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "SoundId"

    iget-object v2, p1, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :try_start_99
    const-string v0, "setting"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Id="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v4, v0, v5, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_ae
    .catchall {:try_start_99 .. :try_end_ae} :catchall_e2

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_cd

    const-string v0, "AlarmDataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed update :settingId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_cd
    return v1

    :cond_ce
    move v0, v2

    goto/16 :goto_23

    :cond_d1
    shl-int/lit8 v8, v3, 0x1

    aget-object v3, v7, v0

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/a/f;->a()Z

    move-result v3

    if-eqz v3, :cond_e0

    move v3, v2

    :goto_dc
    or-int/2addr v3, v8

    add-int/lit8 v0, v0, 0x1

    goto :goto_6e

    :cond_e0
    move v3, v1

    goto :goto_dc

    :catchall_e2
    move-exception v0

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    throw v0
.end method

.method private d()V
    .registers 5

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_3
    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/f/b;->a()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Ljp/co/evangelion/nervagentapps/f/b;->d:J

    monitor-exit v1
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-void

    :catchall_e
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private e()V
    .registers 5

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gez v0, :cond_36

    const-string v0, "AlarmDataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dec Illigal free count:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    :cond_36
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/f/b;->d()V

    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_3 .. :try_end_3a} :catchall_3b

    return-void

    :catchall_3b
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public final a(Ljp/co/evangelion/nervagentapps/f/a;)I
    .registers 7

    const/4 v1, -0x1

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    monitor-enter v2

    :try_start_4
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_16

    const-string v0, "AlarmDataStorage"

    const-string v3, "Data Max !!"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v2

    move v0, v1

    :goto_15
    return v0

    :cond_16
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3d

    monitor-exit v2
    :try_end_23
    .catchall {:try_start_4 .. :try_end_23} :catchall_58

    const-string v0, "AlarmDataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[add]Unknown ararm id from mAlarmDataList:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v1

    goto :goto_15

    :cond_3d
    :try_start_3d
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->e()Z

    move-result v4

    if-eqz v4, :cond_1c

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervagentapps/f/a;->a(Ljp/co/evangelion/nervagentapps/f/a;)V

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/f/b;->c(Ljp/co/evangelion/nervagentapps/f/a;)I

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/f/b;->e()V

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v0

    monitor-exit v2
    :try_end_57
    .catchall {:try_start_3d .. :try_end_57} :catchall_58

    goto :goto_15

    :catchall_58
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method public final a(I)Ljp/co/evangelion/nervagentapps/f/a;
    .registers 7

    if-ltz p1, :cond_6

    const/16 v0, 0x14

    if-gt v0, p1, :cond_e

    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Please use the 0\uff5e19"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    const/4 v1, 0x0

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    monitor-enter v2

    :try_start_12
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_18
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_21

    move-object v0, v1

    :goto_1f
    monitor-exit v2

    return-object v0

    :cond_21
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v4

    if-ne v4, p1, :cond_18

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->l()Ljp/co/evangelion/nervagentapps/f/a;
    :try_end_30
    .catchall {:try_start_12 .. :try_end_30} :catchall_32

    move-result-object v0

    goto :goto_1f

    :catchall_32
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method public final a()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    new-instance v1, Ljp/co/evangelion/nervagentapps/f/c;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/f/c;-><init>(Ljp/co/evangelion/nervagentapps/f/b;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method public final a(Landroid/content/Context;)V
    .registers 13

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/d;

    invoke-direct {v0, p0, p1}, Ljp/co/evangelion/nervagentapps/f/d;-><init>(Ljp/co/evangelion/nervagentapps/f/b;Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->a:Ljp/co/evangelion/nervagentapps/f/d;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->a:Ljp/co/evangelion/nervagentapps/f/d;

    if-nez v0, :cond_13

    const-string v0, "AlarmDataStorage"

    const-string v1, "not found alarm DB."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_12
    return-void

    :cond_13
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->a:Ljp/co/evangelion/nervagentapps/f/d;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->a:Ljp/co/evangelion/nervagentapps/f/d;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    const-string v0, "select * from setting;"

    const/4 v1, 0x0

    invoke-virtual {v4, v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    invoke-interface {v5}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    const/4 v0, 0x0

    move v3, v0

    :goto_31
    if-lt v3, v6, :cond_3a

    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    goto :goto_12

    :cond_3a
    new-instance v7, Ljp/co/evangelion/nervagentapps/f/a;

    invoke-direct {v7}, Ljp/co/evangelion/nervagentapps/f/a;-><init>()V

    const/4 v0, 0x0

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {v7, v0}, Ljp/co/evangelion/nervagentapps/f/a;->a(I)V

    const/4 v0, 0x1

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b8

    invoke-virtual {v7}, Ljp/co/evangelion/nervagentapps/f/a;->c()V

    :cond_52
    :goto_52
    const/4 v0, 0x2

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-nez v0, :cond_c3

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Ljp/co/evangelion/nervagentapps/f/a;->a(Z)V

    :cond_5d
    :goto_5d
    const/4 v0, 0x3

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-nez v0, :cond_d0

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Ljp/co/evangelion/nervagentapps/f/a;->b(Z)V

    :cond_68
    :goto_68
    const/4 v0, 0x4

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x5

    invoke-interface {v5, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v7, v0, v1}, Ljp/co/evangelion/nervagentapps/f/a;->a(II)V

    const/4 v0, 0x6

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    iget-object v0, v7, Ljp/co/evangelion/nervagentapps/f/a;->d:Ljp/co/evangelion/nervagentapps/f/a/g;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/g;->a()[Ljp/co/evangelion/nervagentapps/f/a/f;

    move-result-object v8

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/e;->h:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/e;->a()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_89
    if-gez v2, :cond_dd

    iget-object v0, v7, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    const/4 v1, 0x7

    invoke-interface {v5, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    iput v1, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    iget-object v0, v7, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    iget v0, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_f3

    iget-object v0, v7, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    const v1, 0xffff

    iput v1, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    :goto_a2
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Ljp/co/evangelion/nervagentapps/f/a;->e()Z

    move-result v0

    if-nez v0, :cond_b0

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/f/b;->e()V

    :cond_b0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto/16 :goto_31

    :cond_b8
    const/4 v0, 0x1

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-nez v0, :cond_52

    invoke-virtual {v7}, Ljp/co/evangelion/nervagentapps/f/a;->d()V

    goto :goto_52

    :cond_c3
    const/4 v0, 0x2

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5d

    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Ljp/co/evangelion/nervagentapps/f/a;->a(Z)V

    goto :goto_5d

    :cond_d0
    const/4 v0, 0x3

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_68

    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Ljp/co/evangelion/nervagentapps/f/a;->b(Z)V

    goto :goto_68

    :cond_dd
    aget-object v9, v8, v2

    and-int/lit8 v0, v1, 0x1

    const/4 v10, 0x1

    if-ne v0, v10, :cond_f1

    const/4 v0, 0x1

    :goto_e5
    invoke-virtual {v9, v0}, Ljp/co/evangelion/nervagentapps/f/a/f;->a(Z)V

    if-eqz v1, :cond_118

    ushr-int/lit8 v0, v1, 0x1

    :goto_ec
    add-int/lit8 v1, v2, -0x1

    move v2, v1

    move v1, v0

    goto :goto_89

    :cond_f1
    const/4 v0, 0x0

    goto :goto_e5

    :cond_f3
    const/16 v0, 0x8

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v1, v0, :cond_104

    iget-object v0, v7, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    const v1, 0xffff

    iput v1, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    goto :goto_a2

    :cond_104
    const/4 v1, -0x2

    if-ne v1, v0, :cond_10f

    iget-object v0, v7, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    const v1, 0xfffe

    iput v1, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    goto :goto_a2

    :cond_10f
    iget-object v1, v7, Ljp/co/evangelion/nervagentapps/f/a;->e:Ljp/co/evangelion/nervagentapps/f/a/a;

    const v2, 0xffffff

    and-int/2addr v0, v2

    iput v0, v1, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    goto :goto_a2

    :cond_118
    move v0, v1

    goto :goto_ec
.end method

.method public final b()I
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public final b(I)V
    .registers 7

    const/16 v4, 0x14

    if-ltz p1, :cond_6

    if-gt v4, p1, :cond_e

    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Please use the 0\uff5e19"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_11
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1f

    :goto_1d
    monitor-exit v1

    return-void

    :cond_1f
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v3

    if-ne v3, p1, :cond_17

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->b()V

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/f/b;->c(Ljp/co/evangelion/nervagentapps/f/a;)I

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    monitor-enter v2
    :try_end_34
    .catchall {:try_start_11 .. :try_end_34} :catchall_70

    :try_start_34
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-le v0, v4, :cond_68

    const-string v0, "AlarmDataStorage"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "inc Illigal free count:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->c:Ljava/lang/Integer;

    :cond_68
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/f/b;->d()V

    monitor-exit v2
    :try_end_6c
    .catchall {:try_start_34 .. :try_end_6c} :catchall_6d

    goto :goto_1d

    :catchall_6d
    move-exception v0

    :try_start_6e
    monitor-exit v2

    throw v0
    :try_end_70
    .catchall {:try_start_6e .. :try_end_70} :catchall_70

    :catchall_70
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final b(Ljp/co/evangelion/nervagentapps/f/a;)Z
    .registers 7

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v1

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    monitor-enter v2

    if-ltz v1, :cond_d

    const/16 v0, 0x14

    if-gt v0, v1, :cond_25

    :cond_d
    :try_start_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Please use the instance produced by AlarmDataStorage.:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_22
    .catchall {:try_start_d .. :try_end_22} :catchall_22

    :catchall_22
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_25
    :try_start_25
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_4c

    monitor-exit v2
    :try_end_32
    .catchall {:try_start_25 .. :try_end_32} :catchall_22

    const-string v0, "AlarmDataStorage"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[set]Unknown ararm id from mAlarmDataList:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_4b
    return v0

    :cond_4c
    :try_start_4c
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v4

    if-ne v4, v1, :cond_2b

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->e()Z

    move-result v1

    if-eqz v1, :cond_6a

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/f/b;->e()V

    :goto_61
    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervagentapps/f/a;->a(Ljp/co/evangelion/nervagentapps/f/a;)V

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/f/b;->c(Ljp/co/evangelion/nervagentapps/f/a;)I

    monitor-exit v2

    const/4 v0, 0x1

    goto :goto_4b

    :cond_6a
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/f/b;->d()V
    :try_end_6d
    .catchall {:try_start_4c .. :try_end_6d} :catchall_22

    goto :goto_61
.end method

.method public final c()[Ljp/co/evangelion/nervagentapps/f/a;
    .registers 7

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    monitor-enter v2

    :try_start_3
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v4, v3, [Ljp/co/evangelion/nervagentapps/f/a;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v0, 0x0

    move v1, v0

    :goto_13
    if-lt v1, v3, :cond_17

    monitor-exit v2

    return-object v4

    :cond_17
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->l()Ljp/co/evangelion/nervagentapps/f/a;

    move-result-object v0

    aput-object v0, v4, v1
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_27

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_13

    :catchall_27
    move-exception v0

    monitor-exit v2

    throw v0
.end method
