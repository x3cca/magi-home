.class final Lmobi/intuitit/android/widget/o;
.super Landroid/content/AsyncQueryHandler;


# instance fields
.field final synthetic a:Lmobi/intuitit/android/widget/k;


# direct methods
.method public constructor <init>(Lmobi/intuitit/android/widget/k;Landroid/content/ContentResolver;)V
    .registers 3

    iput-object p1, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    invoke-direct {p0, p2}, Landroid/content/AsyncQueryHandler;-><init>(Landroid/content/ContentResolver;)V

    return-void
.end method


# virtual methods
.method protected final onQueryComplete(ILjava/lang/Object;Landroid/database/Cursor;)V
    .registers 10

    invoke-super {p0, p1, p2, p3}, Landroid/content/AsyncQueryHandler;->onQueryComplete(ILjava/lang/Object;Landroid/database/Cursor;)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    iget-object v0, v0, Lmobi/intuitit/android/widget/k;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    iget-object v0, v0, Lmobi/intuitit/android/widget/k;->e:[Lmobi/intuitit/android/widget/m;

    array-length v1, v0

    :goto_f
    if-eqz p3, :cond_b4

    invoke-interface {p3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_b4

    new-instance v2, Lmobi/intuitit/android/widget/q;

    iget-object v0, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    invoke-direct {v2, v0, v1}, Lmobi/intuitit/android/widget/q;-><init>(Lmobi/intuitit/android/widget/k;I)V

    add-int/lit8 v0, v1, -0x1

    :goto_20
    if-ltz v0, :cond_ab

    :try_start_22
    new-instance v3, Lmobi/intuitit/android/widget/p;

    iget-object v4, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    invoke-direct {v3, v4}, Lmobi/intuitit/android/widget/p;-><init>(Lmobi/intuitit/android/widget/k;)V

    iget-object v4, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    iget-object v4, v4, Lmobi/intuitit/android/widget/k;->e:[Lmobi/intuitit/android/widget/m;

    aget-object v4, v4, v0

    iget v5, v4, Lmobi/intuitit/android/widget/m;->a:I

    packed-switch v5, :pswitch_data_c2

    :goto_34
    iget-object v5, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    iget-boolean v5, v5, Lmobi/intuitit/android/widget/k;->i:Z

    if-eqz v5, :cond_9a

    iget-boolean v4, v4, Lmobi/intuitit/android/widget/m;->e:Z

    if-eqz v4, :cond_9a

    iget-object v4, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    iget v4, v4, Lmobi/intuitit/android/widget/k;->j:I

    if-ltz v4, :cond_8f

    iget-object v4, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    iget v4, v4, Lmobi/intuitit/android/widget/k;->j:I

    invoke-interface {p3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lmobi/intuitit/android/widget/p;->b:Ljava/lang/String;

    :cond_4e
    :goto_4e
    iget-object v4, v2, Lmobi/intuitit/android/widget/q;->a:[Lmobi/intuitit/android/widget/p;

    aput-object v3, v4, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_20

    :pswitch_55
    iget v5, v4, Lmobi/intuitit/android/widget/m;->d:I

    invoke-interface {p3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_5d} :catch_5e

    goto :goto_34

    :catch_5e
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_f

    :pswitch_63
    :try_start_63
    iget v5, v4, Lmobi/intuitit/android/widget/m;->d:I

    invoke-interface {p3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    iput-object v5, v3, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    goto :goto_34

    :pswitch_70
    iget v5, v4, Lmobi/intuitit/android/widget/m;->d:I

    invoke-interface {p3, v5}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v5

    iput-object v5, v3, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    goto :goto_34

    :pswitch_79
    iget v5, v4, Lmobi/intuitit/android/widget/m;->d:I

    invoke-interface {p3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    goto :goto_34

    :pswitch_82
    iget v5, v4, Lmobi/intuitit/android/widget/m;->d:I

    invoke-interface {p3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iput-object v5, v3, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    goto :goto_34

    :cond_8f
    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lmobi/intuitit/android/widget/p;->b:Ljava/lang/String;

    goto :goto_4e

    :cond_9a
    iget-object v4, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    iget v4, v4, Lmobi/intuitit/android/widget/k;->j:I

    if-ltz v4, :cond_4e

    iget-object v4, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    iget v4, v4, Lmobi/intuitit/android/widget/k;->j:I

    invoke-interface {p3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lmobi/intuitit/android/widget/p;->b:Ljava/lang/String;

    goto :goto_4e

    :cond_ab
    iget-object v0, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    iget-object v0, v0, Lmobi/intuitit/android/widget/k;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_b2} :catch_5e

    goto/16 :goto_f

    :cond_b4
    if-eqz p3, :cond_b9

    invoke-interface {p3}, Landroid/database/Cursor;->close()V

    :cond_b9
    invoke-static {}, Ljava/lang/System;->gc()V

    iget-object v0, p0, Lmobi/intuitit/android/widget/o;->a:Lmobi/intuitit/android/widget/k;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetInvalidated()V

    return-void

    :pswitch_data_c2
    .packed-switch 0x64
        :pswitch_55
        :pswitch_70
        :pswitch_82
        :pswitch_79
        :pswitch_63
    .end packed-switch
.end method
