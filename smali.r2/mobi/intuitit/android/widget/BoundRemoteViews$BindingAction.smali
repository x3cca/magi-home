.class public Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;
.super Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;


# instance fields
.field final synthetic a:Lmobi/intuitit/android/widget/BoundRemoteViews;

.field private g:I

.field private h:I


# direct methods
.method public constructor <init>(Lmobi/intuitit/android/widget/BoundRemoteViews;Landroid/os/Parcel;)V
    .registers 3

    iput-object p1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->a:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-direct {p0, p1, p2}, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;-><init>(Lmobi/intuitit/android/widget/SimpleRemoteViews;Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method protected final a()I
    .registers 2

    const/16 v0, 0x63

    return v0
.end method

.method public final a(Landroid/content/Context;)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget v1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->d:I

    packed-switch v1, :pswitch_data_1c

    :goto_6
    :pswitch_6
    return-object v0

    :pswitch_7
    iget v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->h:I

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :pswitch_e
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->h:I

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_17} :catch_19

    move-result-object v0

    goto :goto_6

    :catch_19
    move-exception v1

    goto :goto_6

    nop

    :pswitch_data_1c
    .packed-switch 0x9
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_e
    .end packed-switch
.end method

.method public final a(Landroid/database/Cursor;)Ljava/lang/Object;
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    iget v1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->d:I

    packed-switch v1, :pswitch_data_7c

    :goto_6
    return-object v0

    :pswitch_7
    iget v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :pswitch_e
    iget v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    int-to-byte v1, v1

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    goto :goto_6

    :pswitch_1a
    iget v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    int-to-short v1, v1

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    goto :goto_6

    :pswitch_26
    iget v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_6

    :pswitch_31
    iget v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_6

    :pswitch_3c
    iget v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_6

    :pswitch_47
    iget v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_6

    :pswitch_52
    iget v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    goto :goto_6

    :pswitch_62
    iget v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_6

    :pswitch_6d
    iget v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    const/4 v2, 0x0

    array-length v3, v1

    invoke-static {v1, v2, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_78} :catch_7a

    move-result-object v0

    goto :goto_6

    :catch_7a
    move-exception v1

    goto :goto_6

    :pswitch_data_7c
    .packed-switch 0x2
        :pswitch_e
        :pswitch_1a
        :pswitch_26
        :pswitch_31
        :pswitch_3c
        :pswitch_47
        :pswitch_52
        :pswitch_7
        :pswitch_7
        :pswitch_62
        :pswitch_6d
    .end packed-switch
.end method

.method protected final a(Landroid/os/Parcel;)V
    .registers 3

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->h:I

    return-void
.end method

.method protected final a(Landroid/os/Parcel;I)V
    .registers 4

    iget v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->g:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->h:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method public final a(Landroid/view/View;)V
    .registers 2

    invoke-super {p0, p1}, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->a(Landroid/view/View;)V

    return-void
.end method

.method protected final b()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->a:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-static {v0}, Lmobi/intuitit/android/widget/BoundRemoteViews;->b(Lmobi/intuitit/android/widget/BoundRemoteViews;)Lmobi/intuitit/android/widget/b;

    move-result-object v0

    iget-object v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->a:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-static {v1}, Lmobi/intuitit/android/widget/BoundRemoteViews;->a(Lmobi/intuitit/android/widget/BoundRemoteViews;)I

    move-result v1

    invoke-virtual {v0, v1, p0}, Lmobi/intuitit/android/widget/b;->a(ILmobi/intuitit/android/widget/SimpleRemoteViews$Action;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
