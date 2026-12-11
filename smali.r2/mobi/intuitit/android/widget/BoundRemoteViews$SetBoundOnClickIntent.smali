.class public Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;
.super Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;


# instance fields
.field final synthetic a:Lmobi/intuitit/android/widget/BoundRemoteViews;

.field private final b:Ljava/lang/String;

.field private final c:I

.field private final d:I

.field private final e:Landroid/app/PendingIntent;


# direct methods
.method public constructor <init>(Lmobi/intuitit/android/widget/BoundRemoteViews;Landroid/os/Parcel;)V
    .registers 4

    iput-object p1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->a:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-direct {p0}, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;-><init>()V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->d:I

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->b:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->c:I

    sget-object v0, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    iput-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->e:Landroid/app/PendingIntent;

    return-void
.end method

.method static synthetic a(Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;)Landroid/app/PendingIntent;
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->e:Landroid/app/PendingIntent;

    return-object v0
.end method

.method static synthetic b(Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->b:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/database/Cursor;)Ljava/lang/String;
    .registers 3

    iget v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->c:I

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Landroid/view/View;)V
    .registers 5

    iget v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->d:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-object v1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->e:Landroid/app/PendingIntent;

    if-eqz v1, :cond_1a

    new-instance v1, Lmobi/intuitit/android/widget/c;

    iget-object v2, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->a:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-static {v2}, Lmobi/intuitit/android/widget/BoundRemoteViews;->a(Lmobi/intuitit/android/widget/BoundRemoteViews;)I

    move-result v2

    invoke-direct {v1, p0, v2}, Lmobi/intuitit/android/widget/c;-><init>(Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1a
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->d:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->c:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->e:Landroid/app/PendingIntent;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/app/PendingIntent;->writeToParcel(Landroid/os/Parcel;I)V

    return-void
.end method
