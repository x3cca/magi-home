.class public Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;
.super Ljp/co/evangelion/nervhome/selector/ScreenSelector;

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field k:Ljp/co/sharp/android/stereo3dlcd/SurfaceController;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance v0, Ljp/co/sharp/android/stereo3dlcd/SurfaceController;

    invoke-direct {v0, p0}, Ljp/co/sharp/android/stereo3dlcd/SurfaceController;-><init>(Landroid/view/SurfaceView;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->k:Ljp/co/sharp/android/stereo3dlcd/SurfaceController;

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "screen_stereo"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {p0, v1}, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->a(Z)V

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method


# virtual methods
.method protected final a(Ljp/co/evangelion/nervhome/a/j;)Ljp/co/evangelion/nervhome/a/i;
    .registers 4

    new-instance v0, Ljp/co/evangelion/nervhome/a/e;

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljp/co/evangelion/nervhome/a/e;-><init>(Landroid/content/Context;Ljp/co/evangelion/nervhome/a/j;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    return-object v0
.end method

.method public final a(Z)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    check-cast v0, Ljp/co/evangelion/nervhome/a/e;

    iput-boolean p1, v0, Ljp/co/evangelion/nervhome/a/e;->c:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->k:Ljp/co/sharp/android/stereo3dlcd/SurfaceController;

    invoke-virtual {v0, p1}, Ljp/co/sharp/android/stereo3dlcd/SurfaceController;->setStereoView(Z)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 5

    const-string v0, "screen_stereo"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "screen_stereo"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->a(Z)V

    :cond_12
    return-void
.end method
