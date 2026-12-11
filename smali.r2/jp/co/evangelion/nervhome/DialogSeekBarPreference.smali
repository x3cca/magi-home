.class public Ljp/co/evangelion/nervhome/DialogSeekBarPreference;
.super Landroid/preference/DialogPreference;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field private a:Landroid/widget/SeekBar;

.field private b:Landroid/widget/TextView;

.field private c:Ljava/lang/String;

.field private d:I

.field private e:I

.field private f:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    const/4 v2, 0x0

    invoke-direct {p0, p1, p2}, Landroid/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput v2, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->f:I

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/preference/Preference;->setPersistent(Z)V

    const-string v0, "http://schemas.android.com/apk/res/android"

    const-string v1, "text"

    invoke-interface {p2, v0, v1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->c:Ljava/lang/String;

    const-string v0, "http://schemas.android.com/apk/res/android"

    const-string v1, "min"

    invoke-interface {p2, v0, v1, v2}, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->e:I

    const-string v0, "http://schemas.android.com/apk/res/android"

    const-string v1, "max"

    const/16 v2, 0x64

    invoke-interface {p2, v0, v1, v2}, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->d:I

    const v0, 0x7f030014

    invoke-virtual {p0, v0}, Landroid/preference/DialogPreference;->setDialogLayoutResource(I)V

    return-void
.end method


# virtual methods
.method protected onBindDialogView(Landroid/view/View;)V
    .registers 5

    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->onBindDialogView(Landroid/view/View;)V

    const/high16 v0, 0x1010000

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/preference/DialogPreference;->getDialogMessage()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x1010002

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->b:Landroid/widget/TextView;

    const v0, 0x1010001

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->a:Landroid/widget/SeekBar;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->a:Landroid/widget/SeekBar;

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->a:Landroid/widget/SeekBar;

    iget v1, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->d:I

    invoke-virtual {v0, v1}, Landroid/widget/AbsSeekBar;->setMax(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->a:Landroid/widget/SeekBar;

    iget v1, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->f:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->f:I

    iget v1, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->e:I

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->b:Landroid/widget/TextView;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->c:Ljava/lang/String;

    if-nez v2, :cond_4e

    :goto_4a
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_4e
    iget-object v2, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4a
.end method

.method protected onDialogClosed(Z)V
    .registers 4

    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->onDialogClosed(Z)V

    if-eqz p1, :cond_20

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->a:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/preference/Preference;->callChangeListener(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    iget v1, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->d:I

    if-le v0, v1, :cond_21

    iget v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->d:I

    :cond_1b
    :goto_1b
    iput v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->f:I

    invoke-virtual {p0, v0}, Landroid/preference/Preference;->persistInt(I)Z

    :cond_20
    return-void

    :cond_21
    if-gez v0, :cond_1b

    const/4 v0, 0x0

    goto :goto_1b
.end method

.method protected onGetDefaultValue(Landroid/content/res/TypedArray;I)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 7

    iget v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->e:I

    add-int/2addr v0, p2

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->b:Landroid/widget/TextView;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->c:Ljava/lang/String;

    if-nez v2, :cond_11

    :goto_d
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_11
    iget-object v2, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d
.end method

.method protected onSetInitialValue(ZLjava/lang/Object;)V
    .registers 4

    if-nez p2, :cond_a

    const/4 v0, 0x0

    :goto_3
    invoke-virtual {p0, v0}, Landroid/preference/Preference;->getPersistedInt(I)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/DialogSeekBarPreference;->f:I

    return-void

    :cond_a
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_3
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method
