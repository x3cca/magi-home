.class public final Ljp/co/evangelion/nervagentapps/f/h;
.super Ljava/lang/Object;


# static fields
.field private static synthetic d:[I


# instance fields
.field public a:Ljp/co/evangelion/nervagentapps/f/i;

.field private b:Ljava/util/ArrayList;

.field private c:J


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->a:Ljp/co/evangelion/nervagentapps/f/i;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->c:J

    return-void
.end method

.method static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Ljp/co/evangelion/nervagentapps/f/h;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private a(Ljp/co/evangelion/nervagentapps/f/f;)Z
    .registers 8

    const/4 v2, 0x0

    const/4 v1, 0x1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->a:Ljp/co/evangelion/nervagentapps/f/i;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    :try_start_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "select Icon ,Video ,Alarm ,Gift1 ,Gift2 ,Gift3 from unlocks WHERE ContactNo = "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/f;->s()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ";"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    invoke-virtual {v3, v0, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z
    :try_end_29
    .catch Landroid/database/SQLException; {:try_start_8 .. :try_end_29} :catch_6a

    invoke-interface {v4, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-ne v0, v1, :cond_88

    move v0, v1

    :goto_30
    iput-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->p:Z

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-ne v0, v1, :cond_8a

    move v0, v1

    :goto_39
    iput-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->q:Z

    const/4 v0, 0x2

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-ne v0, v1, :cond_8c

    move v0, v1

    :goto_43
    iput-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->r:Z

    const/4 v0, 0x3

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-ne v0, v1, :cond_8e

    move v0, v1

    :goto_4d
    iput-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->s:Z

    const/4 v0, 0x4

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-ne v0, v1, :cond_90

    move v0, v1

    :goto_57
    iput-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->t:Z

    const/4 v0, 0x5

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-ne v0, v1, :cond_61

    move v2, v1

    :cond_61
    iput-boolean v2, p1, Ljp/co/evangelion/nervagentapps/f/f;->u:Z

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :goto_69
    return v1

    :catch_6a
    move-exception v0

    const-string v1, "ContactsDataStorage"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failed select unlock status :"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    move v1, v2

    goto :goto_69

    :cond_88
    move v0, v2

    goto :goto_30

    :cond_8a
    move v0, v2

    goto :goto_39

    :cond_8c
    move v0, v2

    goto :goto_43

    :cond_8e
    move v0, v2

    goto :goto_4d

    :cond_90
    move v0, v2

    goto :goto_57
.end method

.method private static a(Ljp/co/evangelion/nervagentapps/f/k;Ljp/co/evangelion/nervagentapps/f/f;Ljp/co/evangelion/nervagentapps/f/l;)Z
    .registers 15

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v7

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/f;->s()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/f/h;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :try_start_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "select No, Speaker, Time, Remark, IconRel from "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v7, v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z
    :try_end_29
    .catch Landroid/database/SQLException; {:try_start_c .. :try_end_29} :catch_39

    invoke-interface {v8}, Landroid/database/Cursor;->getCount()I

    move-result v9

    const/4 v0, 0x0

    move v6, v0

    :goto_2f
    if-lt v6, v9, :cond_61

    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    const/4 v0, 0x1

    :goto_38
    return v0

    :catch_39
    move-exception v0

    const-string v2, "ContactsDataStorage"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed select "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " status :"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    const/4 v0, 0x0

    goto :goto_38

    :cond_61
    const/4 v0, 0x1

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    sget-object v1, Ljp/co/evangelion/nervagentapps/d/h;->a:Ljp/co/evangelion/nervagentapps/d/h;

    iget v1, v1, Ljp/co/evangelion/nervagentapps/d/h;->d:I

    if-ne v0, v1, :cond_a8

    sget-object v2, Ljp/co/evangelion/nervagentapps/d/h;->a:Ljp/co/evangelion/nervagentapps/d/h;

    :goto_6e
    const/4 v0, 0x2

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    new-instance v4, Landroid/text/format/Time;

    invoke-direct {v4}, Landroid/text/format/Time;-><init>()V

    const-wide/16 v10, 0x0

    cmp-long v3, v0, v10

    if-eqz v3, :cond_81

    invoke-virtual {v4, v0, v1}, Landroid/text/format/Time;->set(J)V

    :cond_81
    new-instance v0, Ljp/co/evangelion/nervagentapps/f/j;

    const/4 v1, 0x0

    invoke-interface {v8, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    new-instance v3, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-direct {v3, v4}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    const/4 v4, 0x3

    invoke-interface {v8, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x4

    invoke-interface {v8, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    const/4 v10, 0x1

    if-ne v5, v10, :cond_ab

    const/4 v5, 0x1

    :goto_9b
    invoke-direct/range {v0 .. v5}, Ljp/co/evangelion/nervagentapps/f/j;-><init>(ILjp/co/evangelion/nervagentapps/d/h;Ljp/co/evangelion/nervagentapps/f/w;Ljava/lang/String;Z)V

    invoke-virtual {p2, v0}, Ljp/co/evangelion/nervagentapps/f/l;->a(Ljp/co/evangelion/nervagentapps/f/j;)V

    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_2f

    :cond_a8
    sget-object v2, Ljp/co/evangelion/nervagentapps/d/h;->b:Ljp/co/evangelion/nervagentapps/d/h;

    goto :goto_6e

    :cond_ab
    const/4 v5, 0x0

    goto :goto_9b
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private c()[I
    .registers 8

    const/4 v2, 0x0

    const/4 v0, 0x0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/h;->a:Ljp/co/evangelion/nervagentapps/f/i;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    :try_start_8
    const-string v1, "select ContactNo from unlocks ORDER BY ContactNo ;"

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z
    :try_end_12
    .catch Landroid/database/SQLException; {:try_start_8 .. :try_end_12} :catch_1f

    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-nez v1, :cond_3c

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :goto_1e
    return-object v0

    :catch_1f
    move-exception v1

    const-string v2, "ContactsDataStorage"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failed select unlock status :"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    goto :goto_1e

    :cond_3c
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v5

    new-array v0, v5, [I

    move v1, v2

    :goto_43
    if-lt v1, v5, :cond_4c

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    goto :goto_1e

    :cond_4c
    invoke-interface {v4, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    aput v6, v0, v1

    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_43
.end method

.method private static synthetic d()[I
    .registers 3

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/h;->d:[I

    if-eqz v0, :cond_5

    :goto_4
    return-object v0

    :cond_5
    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/g;->values()[Ljp/co/evangelion/nervagentapps/f/g;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->c:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_4f

    :goto_15
    :try_start_15
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->d:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_4d

    :goto_1e
    :try_start_1e
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->e:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_4b

    :goto_27
    :try_start_27
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->f:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_49

    :goto_30
    :try_start_30
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->a:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_47

    :goto_39
    :try_start_39
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->b:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_42
    .catch Ljava/lang/NoSuchFieldError; {:try_start_39 .. :try_end_42} :catch_45

    :goto_42
    sput-object v0, Ljp/co/evangelion/nervagentapps/f/h;->d:[I

    goto :goto_4

    :catch_45
    move-exception v1

    goto :goto_42

    :catch_47
    move-exception v1

    goto :goto_39

    :catch_49
    move-exception v1

    goto :goto_30

    :catch_4b
    move-exception v1

    goto :goto_27

    :catch_4d
    move-exception v1

    goto :goto_1e

    :catch_4f
    move-exception v1

    goto :goto_15
.end method


# virtual methods
.method public final a(I)I
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, -0x1

    :goto_d
    return v0

    :cond_e
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/l;

    iget-object v2, v0, Ljp/co/evangelion/nervagentapps/f/l;->b:Ljp/co/evangelion/nervagentapps/f/f;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    if-ne v2, p1, :cond_6

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/l;->b()I

    move-result v0

    goto :goto_d
.end method

.method public final a()J
    .registers 5

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_3
    iget-wide v2, p0, Ljp/co/evangelion/nervagentapps/f/h;->c:J

    monitor-exit v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    return-wide v2

    :catchall_7
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final a(IILjp/co/evangelion/nervagentapps/d/h;Ljp/co/evangelion/nervagentapps/f/w;Ljava/lang/String;ZLjp/co/evangelion/nervagentapps/f/n;)V
    .registers 16

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_6
    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    :cond_d
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljp/co/evangelion/nervagentapps/f/l;

    iget-object v0, v6, Ljp/co/evangelion/nervagentapps/f/l;->b:Ljp/co/evangelion/nervagentapps/f/f;

    iget v0, v0, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    if-ne v0, p1, :cond_6

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/j;

    move v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move v5, p6

    invoke-direct/range {v0 .. v5}, Ljp/co/evangelion/nervagentapps/f/j;-><init>(ILjp/co/evangelion/nervagentapps/d/h;Ljp/co/evangelion/nervagentapps/f/w;Ljava/lang/String;Z)V

    invoke-virtual {v6, v0, p7}, Ljp/co/evangelion/nervagentapps/f/l;->a(Ljp/co/evangelion/nervagentapps/f/j;Ljp/co/evangelion/nervagentapps/f/n;)V

    goto :goto_6
.end method

.method public final a(Landroid/content/Context;Ljp/co/evangelion/nervagentapps/f/f;)Z
    .registers 11

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    monitor-enter v3

    :try_start_5
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->a:Ljp/co/evangelion/nervagentapps/f/i;

    if-nez v0, :cond_1e

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/i;

    invoke-direct {v0, p0, p1}, Ljp/co/evangelion/nervagentapps/f/i;-><init>(Ljp/co/evangelion/nervagentapps/f/h;Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->a:Ljp/co/evangelion/nervagentapps/f/i;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->a:Ljp/co/evangelion/nervagentapps/f/i;

    if-nez v0, :cond_1e

    const-string v0, "ContactsDataStorage"

    const-string v2, "not found contacts DB."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v3

    move v0, v1

    :goto_1d
    return v0

    :cond_1e
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_24
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_58

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v4

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/f/h;->c()[I

    move-result-object v5

    if-nez v5, :cond_6d

    move v0, v1

    :goto_35
    if-eqz v0, :cond_7c

    invoke-direct {p0, p2}, Ljp/co/evangelion/nervagentapps/f/h;->a(Ljp/co/evangelion/nervagentapps/f/f;)Z

    move-result v0

    if-nez v0, :cond_f8

    const-string v0, "ContactsDataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "load unlock failed.  "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/f;->s()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v3

    move v0, v1

    goto :goto_1d

    :cond_58
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/l;

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/l;->b:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v0

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v5

    if-ne v0, v5, :cond_24

    monitor-exit v3

    move v0, v1

    goto :goto_1d

    :cond_6d
    move v0, v1

    :goto_6e
    array-length v6, v5

    if-lt v0, v6, :cond_73

    move v0, v1

    goto :goto_35

    :cond_73
    aget v6, v5, v0

    if-ne v6, v4, :cond_79

    move v0, v2

    goto :goto_35

    :cond_79
    add-int/lit8 v0, v0, 0x1

    goto :goto_6e

    :cond_7c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->a:Ljp/co/evangelion/nervagentapps/f/i;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    const-string v5, "ContactNo"

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "Icon"

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "Video"

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "Alarm"

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "Gift1"

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "Gift2"

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "Gift3"

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "unlocks"

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6, v4}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long v4, v4, v6

    if-nez v4, :cond_f5

    const-string v4, "ContactsDataStorage"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed insert :unlockscon:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f5
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_f8
    new-instance v0, Ljp/co/evangelion/nervagentapps/f/k;

    invoke-direct {v0, p0, p1}, Ljp/co/evangelion/nervagentapps/f/k;-><init>(Ljp/co/evangelion/nervagentapps/f/h;Landroid/content/Context;)V

    new-instance v4, Ljp/co/evangelion/nervagentapps/f/l;

    invoke-direct {v4, v0, p2}, Ljp/co/evangelion/nervagentapps/f/l;-><init>(Ljp/co/evangelion/nervagentapps/f/k;Ljp/co/evangelion/nervagentapps/f/f;)V

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/f;->s()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljp/co/evangelion/nervagentapps/f/k;->a(Ljava/lang/String;)V

    invoke-static {v0, p2, v4}, Ljp/co/evangelion/nervagentapps/f/h;->a(Ljp/co/evangelion/nervagentapps/f/k;Ljp/co/evangelion/nervagentapps/f/f;Ljp/co/evangelion/nervagentapps/f/l;)Z

    move-result v0

    if-nez v0, :cond_12b

    const-string v0, "ContactsDataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Failed loadHistory "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljp/co/evangelion/nervagentapps/f/f;->s()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v3

    move v0, v1

    goto/16 :goto_1d

    :cond_12b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->c:J

    monitor-exit v3
    :try_end_137
    .catchall {:try_start_5 .. :try_end_137} :catchall_13a

    move v0, v2

    goto/16 :goto_1d

    :catchall_13a
    move-exception v0

    monitor-exit v3

    throw v0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/g;Ljp/co/evangelion/nervagentapps/f/f;)Z
    .registers 12

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    monitor-enter v3

    :try_start_5
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_36

    monitor-exit v3
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_fa

    const-string v0, "ContactsDataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unkown Unlock ContactNo. type :"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p1, Ljp/co/evangelion/nervagentapps/f/g;->g:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "contactId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p2, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v1

    :goto_35
    return v0

    :cond_36
    :try_start_36
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/l;

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/l;->b:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v5

    iget v6, p2, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    if-ne v5, v6, :cond_b

    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/h;->d()[I

    move-result-object v5

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    aget v5, v5, v6

    packed-switch v5, :pswitch_data_154

    const-string v0, "ContactsDataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Unkown Unlock type :"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p1, Ljp/co/evangelion/nervagentapps/f/g;->g:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "contactId:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p2, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v3

    move v0, v1

    goto :goto_35

    :pswitch_7d
    const/4 v5, 0x1

    iput-boolean v5, v0, Ljp/co/evangelion/nervagentapps/f/f;->p:Z

    const/4 v5, 0x1

    iput-boolean v5, p2, Ljp/co/evangelion/nervagentapps/f/f;->p:Z

    const-string v5, "Icon"

    iget-boolean v6, p2, Ljp/co/evangelion/nervagentapps/f/f;->p:Z

    if-eqz v6, :cond_8a

    move v1, v2

    :cond_8a
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :goto_91
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/h;->a:Ljp/co/evangelion/nervagentapps/f/i;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v5, "ContactNo = ?"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    const-string v7, "unlocks"

    invoke-virtual {v1, v7, v4, v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v5

    int-to-long v5, v5

    const-wide/16 v7, -0x1

    cmp-long v5, v5, v7

    if-nez v5, :cond_de

    const-string v5, "ContactsDataStorage"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Failed update : con:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "cv : "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_de
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    monitor-exit v3

    move v0, v2

    goto/16 :goto_35

    :pswitch_e5
    const/4 v5, 0x1

    iput-boolean v5, v0, Ljp/co/evangelion/nervagentapps/f/f;->q:Z

    const/4 v5, 0x1

    iput-boolean v5, p2, Ljp/co/evangelion/nervagentapps/f/f;->q:Z

    const-string v5, "Video"

    iget-boolean v6, p2, Ljp/co/evangelion/nervagentapps/f/f;->q:Z

    if-eqz v6, :cond_f2

    move v1, v2

    :cond_f2
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    :try_end_f9
    .catchall {:try_start_36 .. :try_end_f9} :catchall_fa

    goto :goto_91

    :catchall_fa
    move-exception v0

    monitor-exit v3

    throw v0

    :pswitch_fd
    const/4 v5, 0x1

    :try_start_fe
    iput-boolean v5, v0, Ljp/co/evangelion/nervagentapps/f/f;->r:Z

    const/4 v5, 0x1

    iput-boolean v5, p2, Ljp/co/evangelion/nervagentapps/f/f;->r:Z

    const-string v5, "Alarm"

    iget-boolean v6, p2, Ljp/co/evangelion/nervagentapps/f/f;->r:Z

    if-eqz v6, :cond_10a

    move v1, v2

    :cond_10a
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_91

    :pswitch_112
    const/4 v5, 0x1

    iput-boolean v5, v0, Ljp/co/evangelion/nervagentapps/f/f;->s:Z

    const/4 v5, 0x1

    iput-boolean v5, p2, Ljp/co/evangelion/nervagentapps/f/f;->s:Z

    const-string v5, "Gift1"

    iget-boolean v6, p2, Ljp/co/evangelion/nervagentapps/f/f;->s:Z

    if-eqz v6, :cond_11f

    move v1, v2

    :cond_11f
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto/16 :goto_91

    :pswitch_128
    const/4 v5, 0x1

    iput-boolean v5, v0, Ljp/co/evangelion/nervagentapps/f/f;->t:Z

    const/4 v5, 0x1

    iput-boolean v5, p2, Ljp/co/evangelion/nervagentapps/f/f;->t:Z

    const-string v5, "Gift2"

    iget-boolean v6, p2, Ljp/co/evangelion/nervagentapps/f/f;->t:Z

    if-eqz v6, :cond_135

    move v1, v2

    :cond_135
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto/16 :goto_91

    :pswitch_13e
    const/4 v5, 0x1

    iput-boolean v5, v0, Ljp/co/evangelion/nervagentapps/f/f;->u:Z

    const/4 v5, 0x1

    iput-boolean v5, p2, Ljp/co/evangelion/nervagentapps/f/f;->u:Z

    const-string v5, "Gift3"

    iget-boolean v6, p2, Ljp/co/evangelion/nervagentapps/f/f;->u:Z

    if-eqz v6, :cond_14b

    move v1, v2

    :cond_14b
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    :try_end_152
    .catchall {:try_start_fe .. :try_end_152} :catchall_fa

    goto/16 :goto_91

    :pswitch_data_154
    .packed-switch 0x1
        :pswitch_7d
        :pswitch_e5
        :pswitch_fd
        :pswitch_112
        :pswitch_128
        :pswitch_13e
    .end packed-switch
.end method

.method public final b()I
    .registers 3

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    monitor-exit v1
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_b

    return v0

    :catchall_b
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final b(I)Ljava/util/ArrayList;
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x0

    :goto_d
    return-object v0

    :cond_e
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/l;

    iget-object v2, v0, Ljp/co/evangelion/nervagentapps/f/l;->b:Ljp/co/evangelion/nervagentapps/f/f;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    if-ne v2, p1, :cond_6

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/l;->a()Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_d
.end method

.method public final c(I)Ljp/co/evangelion/nervagentapps/f/f;
    .registers 4

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/l;

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/l;->b:Ljp/co/evangelion/nervagentapps/f/f;

    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_f

    return-object v0

    :catchall_f
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final d(I)Ljp/co/evangelion/nervagentapps/f/f;
    .registers 6

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_12

    monitor-exit v1

    const/4 v0, 0x0

    :goto_11
    return-object v0

    :cond_12
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/l;

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/l;->b:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v3

    if-ne v3, p1, :cond_9

    monitor-exit v1
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_22

    goto :goto_11

    :catchall_22
    move-exception v0

    monitor-exit v1

    throw v0
.end method
