.class public Lmobi/intuitit/android/widget/BoundRemoteViews;
.super Lmobi/intuitit/android/widget/SimpleRemoteViews;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private b:Lmobi/intuitit/android/widget/b;

.field private c:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lmobi/intuitit/android/widget/a;

    invoke-direct {v0}, Lmobi/intuitit/android/widget/a;-><init>()V

    sput-object v0, Lmobi/intuitit/android/widget/BoundRemoteViews;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    invoke-direct {p0, p1}, Lmobi/intuitit/android/widget/SimpleRemoteViews;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method static synthetic a(Lmobi/intuitit/android/widget/BoundRemoteViews;)I
    .registers 2

    iget v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews;->c:I

    return v0
.end method

.method static synthetic b(Lmobi/intuitit/android/widget/BoundRemoteViews;)Lmobi/intuitit/android/widget/b;
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews;->b:Lmobi/intuitit/android/widget/b;

    return-object v0
.end method


# virtual methods
.method protected final a(ILandroid/os/Parcel;)Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;
    .registers 4

    const/16 v0, 0x63

    if-ne p1, v0, :cond_a

    new-instance v0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;

    invoke-direct {v0, p0, p2}, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;-><init>(Lmobi/intuitit/android/widget/BoundRemoteViews;Landroid/os/Parcel;)V

    :goto_9
    return-object v0

    :cond_a
    const/16 v0, 0x64

    if-ne p1, v0, :cond_14

    new-instance v0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;

    invoke-direct {v0, p0, p2}, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;-><init>(Lmobi/intuitit/android/widget/BoundRemoteViews;Landroid/os/Parcel;)V

    goto :goto_9

    :cond_14
    invoke-super {p0, p1, p2}, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a(ILandroid/os/Parcel;)Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;

    move-result-object v0

    goto :goto_9
.end method

.method public final a()V
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews;->b:Lmobi/intuitit/android/widget/b;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews;->b:Lmobi/intuitit/android/widget/b;

    invoke-virtual {v0}, Lmobi/intuitit/android/widget/b;->a()V

    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews;->b:Lmobi/intuitit/android/widget/b;

    return-void
.end method

.method public final a(I)V
    .registers 2

    iput p1, p0, Lmobi/intuitit/android/widget/BoundRemoteViews;->c:I

    return-void
.end method

.method public final a(Landroid/database/Cursor;Landroid/content/Context;)V
    .registers 4

    new-instance v0, Lmobi/intuitit/android/widget/b;

    invoke-direct {v0, p0, p1, p2}, Lmobi/intuitit/android/widget/b;-><init>(Lmobi/intuitit/android/widget/BoundRemoteViews;Landroid/database/Cursor;Landroid/content/Context;)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews;->b:Lmobi/intuitit/android/widget/b;

    return-void
.end method

.method public final a(Landroid/view/View;)V
    .registers 6

    :try_start_0
    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_29

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v0, 0x0

    move v1, v0

    :goto_c
    if-ge v1, v2, :cond_29

    iget-object v0, p0, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;

    instance-of v3, v0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;

    if-nez v3, :cond_1e

    instance-of v3, v0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;

    if-eqz v3, :cond_21

    :cond_1e
    invoke-virtual {v0, p1}, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;->a(Landroid/view/View;)V
    :try_end_21
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_21} :catch_25

    :cond_21
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_c

    :catch_25
    move-exception v0

    invoke-static {}, Ljava/lang/System;->gc()V

    :cond_29
    return-void
.end method

.method public final b()I
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews;->b:Lmobi/intuitit/android/widget/b;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lmobi/intuitit/android/widget/BoundRemoteViews;->b:Lmobi/intuitit/android/widget/b;

    iget-object v0, v0, Lmobi/intuitit/android/widget/b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_c
    return v0

    :cond_d
    const/4 v0, 0x0

    goto :goto_c
.end method
