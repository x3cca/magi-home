.class Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;
.super Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;


# instance fields
.field final synthetic a:Lmobi/intuitit/android/widget/SimpleRemoteViews;

.field private b:I

.field private c:I

.field private d:I


# direct methods
.method public constructor <init>(Lmobi/intuitit/android/widget/SimpleRemoteViews;Landroid/os/Parcel;)V
    .registers 4

    iput-object p1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;->a:Lmobi/intuitit/android/widget/SimpleRemoteViews;

    invoke-direct {p0}, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;-><init>()V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;->c:I

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;->b:I

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;->d:I

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .registers 6

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;->c:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v2, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;->b:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_19

    iget v2, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;->d:I

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    :goto_15
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_18
    return-void

    :cond_19
    iget v2, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;->d:I

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_15
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;->c:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;->b:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetLayoutSize;->d:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
