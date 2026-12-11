.class Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;
.super Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;


# instance fields
.field a:I

.field b:Z

.field c:I

.field d:I

.field e:Landroid/graphics/PorterDuff$Mode;

.field f:I

.field final synthetic g:Lmobi/intuitit/android/widget/SimpleRemoteViews;


# direct methods
.method public constructor <init>(Lmobi/intuitit/android/widget/SimpleRemoteViews;Landroid/os/Parcel;)V
    .registers 6

    const/4 v1, 0x1

    const/4 v2, 0x0

    iput-object p1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->g:Lmobi/intuitit/android/widget/SimpleRemoteViews;

    invoke-direct {p0}, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;-><init>()V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->a:I

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_3b

    move v0, v1

    :goto_14
    iput-boolean v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->b:Z

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->c:I

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->d:I

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_3d

    :goto_28
    if-eqz v1, :cond_3f

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/PorterDuff$Mode;->valueOf(Ljava/lang/String;)Landroid/graphics/PorterDuff$Mode;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->e:Landroid/graphics/PorterDuff$Mode;

    :goto_34
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->f:I

    return-void

    :cond_3b
    move v0, v2

    goto :goto_14

    :cond_3d
    move v1, v2

    goto :goto_28

    :cond_3f
    const/4 v0, 0x0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->e:Landroid/graphics/PorterDuff$Mode;

    goto :goto_34
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .registers 6

    const/4 v3, -0x1

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->a:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_a

    :cond_9
    :goto_9
    return-void

    :cond_a
    const/4 v1, 0x0

    iget-boolean v2, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->b:Z

    if-eqz v2, :cond_37

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :goto_13
    if-eqz v0, :cond_9

    iget v1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->c:I

    if-eq v1, v3, :cond_1e

    iget v1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->c:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_1e
    iget v1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->d:I

    if-eq v1, v3, :cond_2d

    iget-object v1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->e:Landroid/graphics/PorterDuff$Mode;

    if-eqz v1, :cond_2d

    iget v1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->d:I

    iget-object v2, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->e:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_2d
    iget v1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->f:I

    if-eq v1, v3, :cond_9

    iget v1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->f:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    goto :goto_9

    :cond_37
    instance-of v2, v0, Landroid/widget/ImageView;

    if-eqz v2, :cond_42

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_13

    :cond_42
    move-object v0, v1

    goto :goto_13
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->a:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-boolean v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->b:Z

    if-eqz v0, :cond_33

    move v0, v1

    :goto_10
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->c:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->d:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->e:Landroid/graphics/PorterDuff$Mode;

    if-eqz v0, :cond_35

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->e:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :goto_2d
    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetDrawableParameters;->f:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    return-void

    :cond_33
    move v0, v2

    goto :goto_10

    :cond_35
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_2d
.end method
