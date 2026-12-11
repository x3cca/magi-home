.class public Lmobi/intuitit/android/widget/SimpleRemoteViews;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field protected a:Ljava/util/ArrayList;

.field private b:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lmobi/intuitit/android/widget/f;

    invoke-direct {v0}, Lmobi/intuitit/android/widget/f;-><init>()V

    sput-object v0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->b:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-lez v1, :cond_46

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    const/4 v0, 0x0

    :goto_17
    if-ge v0, v1, :cond_46

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {p0, v2, p1}, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a(ILandroid/os/Parcel;)Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;

    move-result-object v3

    if-eqz v3, :cond_2b

    iget-object v2, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_2b
    new-instance v0, Lmobi/intuitit/android/widget/g;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Tag "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " not found"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lmobi/intuitit/android/widget/g;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_46
    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)Landroid/view/View;
    .registers 6

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget v1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->b:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    :try_start_b
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v0, 0x0

    move v1, v0

    :goto_17
    if-ge v1, v3, :cond_2c

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;

    invoke-virtual {v0, v2}, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;->a(Landroid/view/View;)V
    :try_end_24
    .catch Ljava/lang/OutOfMemoryError; {:try_start_b .. :try_end_24} :catch_28

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_17

    :catch_28
    move-exception v0

    invoke-static {}, Ljava/lang/System;->gc()V

    :cond_2c
    return-object v2
.end method

.method protected a(ILandroid/os/Parcel;)Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;
    .registers 4

    packed-switch p1, :pswitch_data_1e

    :pswitch_3
    const/4 v0, 0x0

    :goto_4
    return-object v0

    :pswitch_5
    new-instance v0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;

    invoke-direct {v0, p0, p2}, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;-><init>(Lmobi/intuitit/android/widget/SimpleRemoteViews;Landroid/os/Parcel;)V

    goto :goto_4

    :pswitch_b
    new-instance v0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetOnClickPendingIntent;

    invoke-direct {v0, p0, p2}, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetOnClickPendingIntent;-><init>(Lmobi/intuitit/android/widget/SimpleRemoteViews;Landroid/os/Parcel;)V

    goto :goto_4

    :pswitch_11
    new-instance v0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;

    invoke-direct {v0, p0, p2}, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;-><init>(Lmobi/intuitit/android/widget/SimpleRemoteViews;Landroid/os/Parcel;)V

    goto :goto_4

    :pswitch_17
    new-instance v0, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;

    invoke-direct {v0, p0, p2}, Lmobi/intuitit/android/widget/SimpleRemoteViews$ReflectionAction;-><init>(Lmobi/intuitit/android/widget/SimpleRemoteViews;Landroid/os/Parcel;)V

    goto :goto_4

    nop

    :pswitch_data_1e
    .packed-switch 0x1
        :pswitch_b
        :pswitch_17
        :pswitch_11
        :pswitch_3
        :pswitch_5
    .end packed-switch
.end method

.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 7

    const/4 v2, 0x0

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->b:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    move v1, v0

    :goto_11
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    move v3, v2

    :goto_15
    if-ge v3, v1, :cond_28

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;

    invoke-virtual {v0, p1, v2}, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;->writeToParcel(Landroid/os/Parcel;I)V

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_15

    :cond_26
    move v1, v2

    goto :goto_11

    :cond_28
    return-void
.end method
