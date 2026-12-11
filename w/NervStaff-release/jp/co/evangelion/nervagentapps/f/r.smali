.class public final Ljp/co/evangelion/nervagentapps/f/r;
.super Ljava/lang/Object;


# instance fields
.field private final a:Ljp/co/evangelion/nervagentapps/f/u;

.field private final b:Ljava/lang/String;

.field private c:Ljp/co/evangelion/nervagentapps/f/s;

.field private d:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/f/u;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->c:Ljp/co/evangelion/nervagentapps/f/s;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->d:Ljava/util/ArrayList;

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/r;->a:Ljp/co/evangelion/nervagentapps/f/u;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->a:Ljp/co/evangelion/nervagentapps/f/u;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/u;->a:Ljp/co/evangelion/nervagentapps/f/u;

    if-ne v0, v1, :cond_1a

    const-string v0, "message_session.db"

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->b:Ljava/lang/String;

    :goto_19
    return-void

    :cond_1a
    const-string v0, "video_session.db"

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->b:Ljava/lang/String;

    goto :goto_19
.end method

.method private a(Landroid/content/Context;Ljava/util/ArrayList;)Z
    .registers 16

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/s;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/r;->b:Ljava/lang/String;

    invoke-direct {v0, p0, p1, v1}, Ljp/co/evangelion/nervagentapps/f/s;-><init>(Ljp/co/evangelion/nervagentapps/f/r;Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->c:Ljp/co/evangelion/nervagentapps/f/s;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->c:Ljp/co/evangelion/nervagentapps/f/s;

    if-nez v0, :cond_25

    const-string v0, "SessProgressStorage"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "not found : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/f/r;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_24
    return v0

    :cond_25
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->c:Ljp/co/evangelion/nervagentapps/f/s;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v0, "select DISTINCT ContactNo from progress ORDER BY ContactNo ;"

    const/4 v1, 0x0

    invoke-virtual {v2, v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-nez v1, :cond_55

    const-string v0, "SessProgressStorage"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "not found "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/f/r;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", progress"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    const/4 v0, 0x0

    goto :goto_24

    :cond_55
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v3

    new-array v4, v3, [Ljp/co/evangelion/nervagentapps/f/t;

    const/4 v0, 0x0

    :goto_5f
    if-lt v0, v3, :cond_73

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_68
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_85

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    const/4 v0, 0x1

    goto :goto_24

    :cond_73
    new-instance v5, Ljp/co/evangelion/nervagentapps/f/t;

    const/4 v6, 0x0

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-direct {v5, p0, v6}, Ljp/co/evangelion/nervagentapps/f/t;-><init>(Ljp/co/evangelion/nervagentapps/f/r;I)V

    aput-object v5, v4, v0

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_5f

    :cond_85
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/v;

    iget v1, v0, Ljp/co/evangelion/nervagentapps/f/v;->a:I

    iget v5, v0, Ljp/co/evangelion/nervagentapps/f/v;->b:I

    new-instance v6, Ljp/co/evangelion/nervagentapps/f/q;

    invoke-direct {v6, v1}, Ljp/co/evangelion/nervagentapps/f/q;-><init>(I)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "select * from progress WHERE ContactNo = "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " ORDER BY SessionNo ;"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x0

    invoke-virtual {v2, v0, v7}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    if-eqz v7, :cond_b6

    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-nez v0, :cond_160

    :cond_b6
    const/4 v0, 0x1

    :goto_b7
    if-le v0, v5, :cond_c6

    :cond_b9
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    const/4 v0, 0x0

    :goto_bd
    array-length v1, v4

    if-lt v0, v1, :cond_238

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_68

    :cond_c6
    new-instance v8, Ljp/co/evangelion/nervagentapps/f/o;

    invoke-direct {v8, v1, v0, p0}, Ljp/co/evangelion/nervagentapps/f/o;-><init>(IILjp/co/evangelion/nervagentapps/f/r;)V

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v9, Landroid/content/ContentValues;

    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    const-string v10, "ContactNo"

    invoke-virtual {v8}, Ljp/co/evangelion/nervagentapps/f/o;->a()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v10, "SessionNo"

    invoke-virtual {v8}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v10, "AlreadyPlay"

    iget-object v11, v8, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    invoke-virtual {v11}, Ljp/co/evangelion/nervagentapps/f/p;->a()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v10, "StartTime"

    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v10, "LastTime"

    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v10, "EndTime"

    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v10, "CurrentPos"

    iget v8, v8, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v9, v10, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v8, "progress"

    const/4 v10, 0x0

    invoke-virtual {v2, v8, v10, v9}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v10, v8, v10

    if-gez v10, :cond_15c

    const-string v10, "SessProgressStorage"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Failed insert :"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v12, p0, Ljp/co/evangelion/nervagentapps/f/r;->b:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ",no:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ",ret:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v10, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_15c
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_b7

    :cond_160
    const/4 v0, 0x0

    :goto_161
    array-length v5, v4

    if-lt v0, v5, :cond_1f1

    :goto_164
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v5

    const/4 v0, 0x0

    move v1, v0

    :goto_16d
    if-ge v1, v5, :cond_b9

    new-instance v8, Ljp/co/evangelion/nervagentapps/f/o;

    const/4 v0, 0x0

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v9, 0x1

    invoke-interface {v7, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    invoke-direct {v8, v0, v9, p0}, Ljp/co/evangelion/nervagentapps/f/o;-><init>(IILjp/co/evangelion/nervagentapps/f/r;)V

    const/4 v0, 0x2

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/p;->a:Ljp/co/evangelion/nervagentapps/f/p;

    sget-object v10, Ljp/co/evangelion/nervagentapps/f/p;->a:Ljp/co/evangelion/nervagentapps/f/p;

    invoke-virtual {v10}, Ljp/co/evangelion/nervagentapps/f/p;->a()I

    move-result v10

    if-ne v9, v10, :cond_220

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/p;->a:Ljp/co/evangelion/nervagentapps/f/p;

    :cond_18f
    :goto_18f
    iput-object v0, v8, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    const/4 v0, 0x3

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v0, v9, v11

    if-eqz v0, :cond_1ab

    new-instance v0, Landroid/text/format/Time;

    invoke-direct {v0}, Landroid/text/format/Time;-><init>()V

    invoke-virtual {v0, v9, v10}, Landroid/text/format/Time;->set(J)V

    new-instance v9, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-direct {v9, v0}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iput-object v9, v8, Ljp/co/evangelion/nervagentapps/f/o;->b:Ljp/co/evangelion/nervagentapps/f/w;

    :cond_1ab
    const/4 v0, 0x4

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v0, v9, v11

    if-eqz v0, :cond_1c5

    new-instance v0, Landroid/text/format/Time;

    invoke-direct {v0}, Landroid/text/format/Time;-><init>()V

    invoke-virtual {v0, v9, v10}, Landroid/text/format/Time;->set(J)V

    new-instance v9, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-direct {v9, v0}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iput-object v9, v8, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    :cond_1c5
    const/4 v0, 0x5

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v0, v9, v11

    if-eqz v0, :cond_1df

    new-instance v0, Landroid/text/format/Time;

    invoke-direct {v0}, Landroid/text/format/Time;-><init>()V

    invoke-virtual {v0, v9, v10}, Landroid/text/format/Time;->set(J)V

    new-instance v9, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-direct {v9, v0}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iput-object v9, v8, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    :cond_1df
    const/4 v0, 0x6

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v8, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_16d

    :cond_1f1
    aget-object v5, v4, v0

    iget v5, v5, Ljp/co/evangelion/nervagentapps/f/t;->a:I

    if-ne v5, v1, :cond_21c

    aget-object v5, v4, v0

    iget-boolean v5, v5, Ljp/co/evangelion/nervagentapps/f/t;->b:Z

    if-nez v5, :cond_204

    aget-object v0, v4, v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Ljp/co/evangelion/nervagentapps/f/t;->b:Z

    goto/16 :goto_164

    :cond_204
    const-string v5, "SessProgressStorage"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "contactNumbers mChecked Already true!! : "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v9, v4, v0

    iget v9, v9, Ljp/co/evangelion/nervagentapps/f/t;->a:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_21c
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_161

    :cond_220
    sget-object v10, Ljp/co/evangelion/nervagentapps/f/p;->c:Ljp/co/evangelion/nervagentapps/f/p;

    invoke-virtual {v10}, Ljp/co/evangelion/nervagentapps/f/p;->a()I

    move-result v10

    if-ne v9, v10, :cond_22c

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/p;->c:Ljp/co/evangelion/nervagentapps/f/p;

    goto/16 :goto_18f

    :cond_22c
    sget-object v10, Ljp/co/evangelion/nervagentapps/f/p;->b:Ljp/co/evangelion/nervagentapps/f/p;

    invoke-virtual {v10}, Ljp/co/evangelion/nervagentapps/f/p;->a()I

    move-result v10

    if-ne v9, v10, :cond_18f

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/p;->b:Ljp/co/evangelion/nervagentapps/f/p;

    goto/16 :goto_18f

    :cond_238
    aget-object v1, v4, v0

    iget-boolean v1, v1, Ljp/co/evangelion/nervagentapps/f/t;->b:Z

    if-nez v1, :cond_253

    const-string v1, "ContactNo = ?"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/String;

    const/4 v7, 0x0

    aget-object v8, v4, v0

    iget v8, v8, Ljp/co/evangelion/nervagentapps/f/t;->a:I

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v5, v7

    const-string v7, "progress"

    invoke-virtual {v2, v7, v1, v5}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_253
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_bd
.end method


# virtual methods
.method public final a(II)Ljp/co/evangelion/nervagentapps/f/o;
    .registers 4

    invoke-virtual {p0, p1}, Ljp/co/evangelion/nervagentapps/f/r;->a(I)Ljp/co/evangelion/nervagentapps/f/q;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0, p2}, Ljp/co/evangelion/nervagentapps/f/q;->a(I)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v0

    :goto_a
    return-object v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method public final a(IZ)Ljp/co/evangelion/nervagentapps/f/o;
    .registers 13

    const/4 v2, 0x0

    const/4 v9, 0x1

    invoke-virtual {p0, p1}, Ljp/co/evangelion/nervagentapps/f/r;->a(I)Ljp/co/evangelion/nervagentapps/f/q;

    move-result-object v4

    if-nez v4, :cond_1d

    const-string v0, "SessProgressStorage"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "No Target SessProgressList :"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1c
    return-object v2

    :cond_1d
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v1, v2

    :cond_22
    :goto_22
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_45

    new-instance v3, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v0

    invoke-direct {v3, v0}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    const/4 v0, -0x1

    invoke-static {v3, v0}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;I)Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v5

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3d
    :goto_3d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_74

    move-object v2, v1

    goto :goto_1c

    :cond_45
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->c()Z

    move-result v3

    if-nez v3, :cond_59

    if-nez p2, :cond_22

    iget-object v3, v0, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    sget-object v6, Ljp/co/evangelion/nervagentapps/f/p;->b:Ljp/co/evangelion/nervagentapps/f/p;

    if-ne v3, v6, :cond_22

    :cond_59
    if-nez v1, :cond_5d

    move-object v1, v0

    goto :goto_22

    :cond_5d
    if-eqz p2, :cond_6b

    iget-object v3, v1, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v6, v0, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {v3, v6}, Ljp/co/evangelion/nervagentapps/f/w;->d(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v3

    :goto_67
    if-gez v3, :cond_22

    move-object v1, v0

    goto :goto_22

    :cond_6b
    iget-object v3, v1, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v6, v0, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {v3, v6}, Ljp/co/evangelion/nervagentapps/f/w;->d(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v3

    goto :goto_67

    :cond_74
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/o;

    iget-object v6, v0, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    if-eqz v6, :cond_c1

    iget-object v6, v0, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-virtual {v3, v6}, Ljp/co/evangelion/nervagentapps/f/w;->d(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v6

    if-eqz v6, :cond_c1

    if-ne v1, v0, :cond_a4

    const-string v6, "SessProgressStorage"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "END update now time:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, v3, v3, v9}, Ljp/co/evangelion/nervagentapps/f/o;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;Z)V

    goto :goto_3d

    :cond_a4
    const-string v6, "SessProgressStorage"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "END update last day:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, v5, v5, v9}, Ljp/co/evangelion/nervagentapps/f/o;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;Z)V

    goto/16 :goto_3d

    :cond_c1
    iget-object v6, v0, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    if-eqz v6, :cond_3d

    iget-object v6, v0, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-virtual {v3, v6}, Ljp/co/evangelion/nervagentapps/f/w;->d(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v6

    if-eqz v6, :cond_3d

    if-ne v1, v0, :cond_ec

    const-string v6, "SessProgressStorage"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "LAST update now time:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, v3, v2, v9}, Ljp/co/evangelion/nervagentapps/f/o;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;Z)V

    goto/16 :goto_3d

    :cond_ec
    const-string v6, "SessProgressStorage"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "LAST update last day:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, v5, v2, v9}, Ljp/co/evangelion/nervagentapps/f/o;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;Z)V

    goto/16 :goto_3d
.end method

.method public final a(I)Ljp/co/evangelion/nervagentapps/f/q;
    .registers 6

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/r;->d:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->d:Ljava/util/ArrayList;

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

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/q;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/q;->a()I

    move-result v3

    if-ne v3, p1, :cond_9

    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_20

    goto :goto_11

    :catchall_20
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final a(Landroid/content/Context;)V
    .registers 12

    const/4 v1, 0x0

    const/4 v3, -0x1

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v5

    move v0, v1

    :goto_c
    invoke-virtual {v5}, Ljp/co/evangelion/nervagentapps/f/h;->b()I

    move-result v2

    if-lt v0, v2, :cond_16

    invoke-direct {p0, p1, v4}, Ljp/co/evangelion/nervagentapps/f/r;->a(Landroid/content/Context;Ljava/util/ArrayList;)Z

    return-void

    :cond_16
    invoke-virtual {v5, v0}, Ljp/co/evangelion/nervagentapps/f/h;->c(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v6

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v7

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Ljp/co/evangelion/nervagentapps/a/f;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;

    move-result-object v2

    if-nez v2, :cond_6c

    const-string v2, "SessProgressStorage"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "APK uninstalled ? : "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v2, v1

    :goto_41
    if-ne v2, v3, :cond_dc

    const-string v2, "SessProgressStorage"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Could not be obtained session count : "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, p0, Ljp/co/evangelion/nervagentapps/f/r;->a:Ljp/co/evangelion/nervagentapps/f/u;

    iget-object v8, v8, Ljp/co/evangelion/nervagentapps/f/u;->d:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", sessid="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_69
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_6c
    iget-object v8, p0, Ljp/co/evangelion/nervagentapps/f/r;->a:Ljp/co/evangelion/nervagentapps/f/u;

    sget-object v9, Ljp/co/evangelion/nervagentapps/f/u;->a:Ljp/co/evangelion/nervagentapps/f/u;

    if-ne v8, v9, :cond_a3

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/f;->n()Ljava/lang/String;

    move-result-object v8

    const-string v9, ""

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9e

    const-string v2, "SessProgressStorage"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "msgFile no set. "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " load skip."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v2, v3

    goto :goto_41

    :cond_9e
    invoke-static {v2, v8}, Ljp/co/evangelion/nervagentapps/g/b/f;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    goto :goto_41

    :cond_a3
    iget-object v8, p0, Ljp/co/evangelion/nervagentapps/f/r;->a:Ljp/co/evangelion/nervagentapps/f/u;

    sget-object v9, Ljp/co/evangelion/nervagentapps/f/u;->b:Ljp/co/evangelion/nervagentapps/f/u;

    if-ne v8, v9, :cond_e5

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/f;->o()Ljava/lang/String;

    move-result-object v8

    const-string v9, ""

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d6

    const-string v2, "SessProgressStorage"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "videoFile no set. "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " load skip."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v2, v3

    goto/16 :goto_41

    :cond_d6
    invoke-static {v2, v8}, Ljp/co/evangelion/nervagentapps/g/c/b;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    goto/16 :goto_41

    :cond_dc
    new-instance v6, Ljp/co/evangelion/nervagentapps/f/v;

    invoke-direct {v6, p0, v7, v2}, Ljp/co/evangelion/nervagentapps/f/v;-><init>(Ljp/co/evangelion/nervagentapps/f/r;II)V

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_69

    :cond_e5
    move v2, v3

    goto/16 :goto_41
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/o;)V
    .registers 9

    const/4 v6, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->c:Ljp/co/evangelion/nervagentapps/f/s;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const/4 v0, 0x2

    new-array v4, v0, [Ljava/lang/String;

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/o;->a()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v6

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v0

    const-string v5, "LastTime"

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    if-eqz v0, :cond_97

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/w;->a()Landroid/text/format/Time;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v0

    :goto_34
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v3, v5, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v0, "CurrentPos"

    iget v1, p1, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "progress"

    const-string v1, "ContactNo=? AND SessionNo=?"

    invoke-virtual {v2, v0, v3, v1, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v3, -0x1

    cmp-long v0, v0, v3

    if-nez v0, :cond_93

    const-string v0, "SessProgressStorage"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed update CurrentPos:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/f/r;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "con:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/o;->a()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", Sess:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", Pos:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p1, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_93
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return-void

    :cond_97
    const-wide/16 v0, 0x0

    goto :goto_34
.end method

.method public final b(I)Ljp/co/evangelion/nervagentapps/f/o;
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Ljp/co/evangelion/nervagentapps/f/r;->a(IZ)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v0

    return-object v0
.end method

.method public final b(Ljp/co/evangelion/nervagentapps/f/o;)V
    .registers 11

    const-wide/16 v2, 0x0

    const/4 v8, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/r;->c:Ljp/co/evangelion/nervagentapps/f/s;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    const/4 v0, 0x2

    new-array v6, v0, [Ljava/lang/String;

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/o;->a()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v8

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v0

    const-string v0, "AlreadyPlay"

    iget-object v1, p1, Ljp/co/evangelion/nervagentapps/f/o;->a:Ljp/co/evangelion/nervagentapps/f/p;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/p;->a()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v7, "StartTime"

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/o;->b:Ljp/co/evangelion/nervagentapps/f/w;

    if-eqz v0, :cond_d6

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/o;->b:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/w;->a()Landroid/text/format/Time;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v0

    :goto_45
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v5, v7, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v7, "LastTime"

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    if-eqz v0, :cond_d9

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/o;->d:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/w;->a()Landroid/text/format/Time;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v0

    :goto_5c
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v5, v7, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v0, "EndTime"

    iget-object v1, p1, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    if-eqz v1, :cond_73

    iget-object v1, p1, Ljp/co/evangelion/nervagentapps/f/o;->c:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/w;->a()Landroid/text/format/Time;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v2

    :cond_73
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v0, "CurrentPos"

    iget v1, p1, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "progress"

    const-string v1, "ContactNo=? AND SessionNo=?"

    invoke-virtual {v4, v0, v5, v1, v6}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_d2

    const-string v0, "SessProgressStorage"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed update :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/f/r;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "con:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/o;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", Sess:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", Pos:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Ljp/co/evangelion/nervagentapps/f/o;->e:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d2
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return-void

    :cond_d6
    move-wide v0, v2

    goto/16 :goto_45

    :cond_d9
    move-wide v0, v2

    goto :goto_5c
.end method
