.class final Ljp/co/evangelion/nervhome/cl;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Ljp/co/evangelion/nervhome/Workspace$SavedState;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ljp/co/evangelion/nervhome/Workspace$SavedState;-><init>(Landroid/os/Parcel;B)V

    return-object v0
.end method

.method public final bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 3

    new-array v0, p1, [Ljp/co/evangelion/nervhome/Workspace$SavedState;

    return-object v0
.end method
