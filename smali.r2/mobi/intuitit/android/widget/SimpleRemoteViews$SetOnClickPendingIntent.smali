.class public Lmobi/intuitit/android/widget/SimpleRemoteViews$SetOnClickPendingIntent;
.super Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;


# instance fields
.field a:I

.field b:Landroid/app/PendingIntent;

.field final synthetic c:Lmobi/intuitit/android/widget/SimpleRemoteViews;


# direct methods
.method public constructor <init>(Lmobi/intuitit/android/widget/SimpleRemoteViews;Landroid/os/Parcel;)V
    .registers 4

    iput-object p1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetOnClickPendingIntent;->c:Lmobi/intuitit/android/widget/SimpleRemoteViews;

    invoke-direct {p0}, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;-><init>()V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetOnClickPendingIntent;->a:I

    invoke-static {p2}, Landroid/app/PendingIntent;->readPendingIntentOrNullFromParcel(Landroid/os/Parcel;)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetOnClickPendingIntent;->b:Landroid/app/PendingIntent;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .registers 4

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetOnClickPendingIntent;->a:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_14

    iget-object v1, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetOnClickPendingIntent;->b:Landroid/app/PendingIntent;

    if-eqz v1, :cond_14

    new-instance v1, Lmobi/intuitit/android/widget/h;

    invoke-direct {v1, p0}, Lmobi/intuitit/android/widget/h;-><init>(Lmobi/intuitit/android/widget/SimpleRemoteViews$SetOnClickPendingIntent;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_14
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetOnClickPendingIntent;->a:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews$SetOnClickPendingIntent;->b:Landroid/app/PendingIntent;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/app/PendingIntent;->writeToParcel(Landroid/os/Parcel;I)V

    return-void
.end method
