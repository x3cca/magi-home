.class public Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;
.super Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;


# instance fields
.field b:I

.field c:Ljava/lang/String;

.field d:I

.field e:Ljava/lang/Object;

.field final synthetic f:Lmobi/intuitit/android/widget/SimpleRemoteViews;


# direct methods
.method constructor <init>(Lmobi/intuitit/android/widget/SimpleRemoteViews;Landroid/os/Parcel;)V
    .registers 4

    iput-object p1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->f:Lmobi/intuitit/android/widget/SimpleRemoteViews;

    invoke-direct {p0}, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;-><init>()V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->b:I

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->c:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->d:I

    invoke-virtual {p0, p2}, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->a(Landroid/os/Parcel;)V

    return-void
.end method

.method private c()Ljava/lang/Class;
    .registers 2

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->d:I

    packed-switch v0, :pswitch_data_2e

    const/4 v0, 0x0

    :goto_6
    return-object v0

    :pswitch_7
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    goto :goto_6

    :pswitch_a
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    goto :goto_6

    :pswitch_d
    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    goto :goto_6

    :pswitch_10
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    goto :goto_6

    :pswitch_13
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    goto :goto_6

    :pswitch_16
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    goto :goto_6

    :pswitch_19
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    goto :goto_6

    :pswitch_1c
    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    goto :goto_6

    :pswitch_1f
    const-class v0, Ljava/lang/String;

    goto :goto_6

    :pswitch_22
    const-class v0, Ljava/lang/CharSequence;

    goto :goto_6

    :pswitch_25
    const-class v0, Landroid/net/Uri;

    goto :goto_6

    :pswitch_28
    const-class v0, Landroid/graphics/Bitmap;

    goto :goto_6

    :pswitch_2b
    const-class v0, Landroid/os/Bundle;

    goto :goto_6

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_7
        :pswitch_a
        :pswitch_d
        :pswitch_10
        :pswitch_13
        :pswitch_16
        :pswitch_19
        :pswitch_1c
        :pswitch_1f
        :pswitch_22
        :pswitch_25
        :pswitch_28
        :pswitch_2b
    .end packed-switch
.end method


# virtual methods
.method protected a()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

.method protected a(Landroid/os/Parcel;)V
    .registers 4

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->d:I

    packed-switch v0, :pswitch_data_90

    :goto_5
    return-void

    :pswitch_6
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    :goto_d
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto :goto_5

    :cond_14
    const/4 v0, 0x0

    goto :goto_d

    :pswitch_16
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto :goto_5

    :pswitch_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    int-to-short v0, v0

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto :goto_5

    :pswitch_2d
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto :goto_5

    :pswitch_38
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto :goto_5

    :pswitch_43
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto :goto_5

    :pswitch_4e
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto :goto_5

    :pswitch_59
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    int-to-char v0, v0

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto :goto_5

    :pswitch_65
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto :goto_5

    :pswitch_6c
    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto :goto_5

    :pswitch_75
    sget-object v0, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto :goto_5

    :pswitch_7e
    sget-object v0, Landroid/graphics/Bitmap;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto/16 :goto_5

    :pswitch_88
    invoke-virtual {p1}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    goto/16 :goto_5

    :pswitch_data_90
    .packed-switch 0x1
        :pswitch_6
        :pswitch_16
        :pswitch_21
        :pswitch_2d
        :pswitch_38
        :pswitch_43
        :pswitch_4e
        :pswitch_59
        :pswitch_65
        :pswitch_6c
        :pswitch_75
        :pswitch_7e
        :pswitch_88
    .end packed-switch
.end method

.method protected a(Landroid/os/Parcel;I)V
    .registers 5

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->d:I

    packed-switch v0, :pswitch_data_96

    :goto_5
    return-void

    :pswitch_6
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    :goto_11
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_5

    :cond_15
    const/4 v0, 0x0

    goto :goto_11

    :pswitch_17
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Byte;

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    goto :goto_5

    :pswitch_23
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Short;

    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_5

    :pswitch_2f
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_5

    :pswitch_3b
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    goto :goto_5

    :pswitch_47
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    goto :goto_5

    :pswitch_53
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    goto :goto_5

    :pswitch_5f
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Character;

    invoke-virtual {v0}, Ljava/lang/Character;->charValue()C

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_5

    :pswitch_6b
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_5

    :pswitch_73
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0, p1, p2}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    goto :goto_5

    :pswitch_7b
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Landroid/net/Uri;

    invoke-virtual {v0, p1, p2}, Landroid/net/Uri;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_5

    :pswitch_83
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Bitmap;->writeToParcel(Landroid/os/Parcel;I)V

    goto/16 :goto_5

    :pswitch_8c
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    goto/16 :goto_5

    nop

    :pswitch_data_96
    .packed-switch 0x1
        :pswitch_6
        :pswitch_17
        :pswitch_23
        :pswitch_2f
        :pswitch_3b
        :pswitch_47
        :pswitch_53
        :pswitch_5f
        :pswitch_6b
        :pswitch_73
        :pswitch_7b
        :pswitch_83
        :pswitch_8c
    .end packed-switch
.end method

.method public a(Landroid/view/View;)V
    .registers 9

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->b:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_23

    new-instance v0, Lmobi/intuitit/android/widget/g;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "can\'t find view: 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->b:I

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lmobi/intuitit/android/widget/g;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_23
    invoke-direct {p0}, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->c()Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_40

    new-instance v0, Lmobi/intuitit/android/widget/g;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bad type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->d:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lmobi/intuitit/android/widget/g;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_40
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    :try_start_44
    iget-object v3, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->c:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    invoke-direct {p0}, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->c()Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_53
    .catch Ljava/lang/NoSuchMethodException; {:try_start_44 .. :try_end_53} :catch_65

    move-result-object v1

    const/4 v2, 0x1

    :try_start_55
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-virtual {p0}, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->b()Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_64} :catch_9f

    return-void

    :catch_65
    move-exception v0

    new-instance v0, Lmobi/intuitit/android/widget/g;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "view: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " doesn\'t have method: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lmobi/intuitit/android/widget/g;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_9f
    move-exception v0

    new-instance v1, Lmobi/intuitit/android/widget/g;

    invoke-direct {v1, v0}, Lmobi/intuitit/android/widget/g;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method protected b()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    invoke-virtual {p0}, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->a()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->b:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->d:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p0, p1, p2}, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;->a(Landroid/os/Parcel;I)V

    return-void
.end method
