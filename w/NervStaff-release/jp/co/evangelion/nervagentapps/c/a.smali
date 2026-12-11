.class public final Ljp/co/evangelion/nervagentapps/c/a;
.super Landroid/app/Dialog;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private a:Ljp/co/evangelion/nervagentapps/b;

.field private b:Ljp/co/evangelion/nervagentapps/f/h;

.field private c:Landroid/view/LayoutInflater;

.field private d:Landroid/widget/CheckBox;

.field private e:Ljp/co/evangelion/nervagentapps/c/q;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 5

    const/4 v2, 0x0

    invoke-interface {p1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x7f090000

    invoke-direct {p0, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/c/a;->b:Ljp/co/evangelion/nervagentapps/f/h;

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/c/a;->e:Ljp/co/evangelion/nervagentapps/c/q;

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v0, 0x7f030006

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/c/a;->c:Landroid/view/LayoutInflater;

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/c/a;)Ljp/co/evangelion/nervagentapps/c/q;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/a;->e:Ljp/co/evangelion/nervagentapps/c/q;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/c/e;

    iget v0, v0, Ljp/co/evangelion/nervagentapps/c/e;->a:I

    return v0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/c/q;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/a;->e:Ljp/co/evangelion/nervagentapps/c/q;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/a/a;)V
    .registers 21

    invoke-virtual/range {p0 .. p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual/range {p0 .. p0}, Landroid/app/Dialog;->dismiss()V

    :cond_9
    const v3, 0x7f07007f

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v4, v0, Ljp/co/evangelion/nervagentapps/c/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v4}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    move-object/from16 v0, p0

    iget-object v4, v0, Ljp/co/evangelion/nervagentapps/c/a;->c:Landroid/view/LayoutInflater;

    const v5, 0x7f030002

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    const v5, 0x7f07001e

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const v6, 0x7f080043

    invoke-virtual {v13, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, 0x7f070023

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const-string v6, ""

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, 0x7f070024

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const v6, 0x7f080044

    invoke-virtual {v13, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, 0x7f070026

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    move-object/from16 v0, p0

    invoke-virtual {v5, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Ljp/co/evangelion/nervagentapps/c/e;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Ljp/co/evangelion/nervagentapps/c/e;-><init>(Ljp/co/evangelion/nervagentapps/c/a;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object/from16 v0, p1

    iget v4, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    const v6, 0xffff

    if-ne v4, v6, :cond_86

    move-object/from16 v0, p0

    iput-object v5, v0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    :cond_86
    const/4 v9, 0x1

    const v4, 0x7f080047

    invoke-virtual {v13, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v14

    const/4 v4, 0x0

    move v10, v4

    :goto_90
    move-object/from16 v0, p0

    iget-object v4, v0, Ljp/co/evangelion/nervagentapps/c/a;->b:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/h;->b()I

    move-result v4

    if-lt v10, v4, :cond_e9

    move-object/from16 v0, p0

    iget-object v3, v0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    if-nez v3, :cond_ab

    const-string v3, "AlarmSoundChoiceDialog"

    const-string v4, "default alarm."

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v0, p0

    iput-object v5, v0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    :cond_ab
    move-object/from16 v0, p0

    iget-object v3, v0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    const v3, 0x7f07007c

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Ljp/co/evangelion/nervagentapps/c/b;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Ljp/co/evangelion/nervagentapps/c/b;-><init>(Ljp/co/evangelion/nervagentapps/c/a;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f07007d

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Ljp/co/evangelion/nervagentapps/c/c;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Ljp/co/evangelion/nervagentapps/c/c;-><init>(Ljp/co/evangelion/nervagentapps/c/a;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Ljp/co/evangelion/nervagentapps/c/d;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Ljp/co/evangelion/nervagentapps/c/d;-><init>(Ljp/co/evangelion/nervagentapps/c/a;)V

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Dialog;->show()V

    return-void

    :cond_e9
    move-object/from16 v0, p0

    iget-object v4, v0, Ljp/co/evangelion/nervagentapps/c/a;->b:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-virtual {v4, v10}, Ljp/co/evangelion/nervagentapps/f/h;->c(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v15

    invoke-virtual {v15}, Ljp/co/evangelion/nervagentapps/f/f;->t()Ljp/co/evangelion/nervagentapps/g/a/b;

    move-result-object v4

    if-nez v4, :cond_29a

    move-object/from16 v0, p0

    iget-object v4, v0, Ljp/co/evangelion/nervagentapps/c/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v4}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v15}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ljp/co/evangelion/nervagentapps/a/f;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;

    move-result-object v6

    if-nez v6, :cond_126

    const-string v4, "AlarmSoundChoiceDialog"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "getTargetContext failed! : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_121
    add-int/lit8 v4, v10, 0x1

    move v10, v4

    goto/16 :goto_90

    :cond_126
    new-instance v4, Ljp/co/evangelion/nervagentapps/g/a/b;

    invoke-virtual {v15}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v7

    invoke-direct {v4, v7}, Ljp/co/evangelion/nervagentapps/g/a/b;-><init>(I)V

    const-string v7, "contents.ini"

    const-string v8, "SESSION"

    const-string v11, "ALARM_FILE"

    const-string v12, ""

    invoke-static {v6, v7, v8, v11, v12}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Ljp/co/evangelion/nervagentapps/g/a/b;->b(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v15, v4}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/g/a/b;)V

    move-object v11, v4

    :goto_142
    sget-object v4, Ljp/co/evangelion/nervagentapps/f/g;->c:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v15, v4}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/g;)Z

    move-result v4

    if-eqz v4, :cond_121

    move-object/from16 v0, p0

    iget-object v4, v0, Ljp/co/evangelion/nervagentapps/c/a;->c:Landroid/view/LayoutInflater;

    const v6, 0x7f030002

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    const v6, 0x7f070023

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    invoke-virtual {v15}, Ljp/co/evangelion/nervagentapps/f/f;->i()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v6, 0x7f07001e

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const v7, 0x7f080045

    invoke-virtual {v13, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v6, 0x7f070024

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const v7, 0x7f080046

    invoke-virtual {v13, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v6, 0x7f070026

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/CheckBox;

    move-object/from16 v0, p0

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Ljp/co/evangelion/nervagentapps/c/e;

    invoke-virtual {v15}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v8

    move-object/from16 v0, p0

    invoke-direct {v7, v0, v8}, Ljp/co/evangelion/nervagentapps/c/e;-><init>(Ljp/co/evangelion/nervagentapps/c/a;I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object/from16 v0, p1

    iget v4, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    const v7, 0xfffe

    if-ne v4, v7, :cond_1c4

    move-object/from16 v0, p1

    iget v4, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    invoke-virtual {v15}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v7

    if-ne v4, v7, :cond_1c4

    move-object/from16 v0, p0

    iput-object v6, v0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    :cond_1c4
    invoke-virtual {v11}, Ljp/co/evangelion/nervagentapps/g/e;->a()I

    move-result v16

    const/4 v4, 0x0

    move v12, v4

    :goto_1ca
    move/from16 v0, v16

    if-ge v12, v0, :cond_121

    invoke-virtual {v11, v12}, Ljp/co/evangelion/nervagentapps/g/e;->b(I)Ljp/co/evangelion/nervagentapps/g/a;

    move-result-object v4

    check-cast v4, Ljp/co/evangelion/nervagentapps/g/a/a;

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/g/a/a;->f()Z

    move-result v6

    if-eqz v6, :cond_1e8

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/g/a/a;->f()Z

    move-result v6

    if-eqz v6, :cond_29d

    sget-object v6, Ljp/co/evangelion/nervagentapps/f/g;->d:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v15, v6}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/g;)Z

    move-result v6

    if-eqz v6, :cond_29d

    :cond_1e8
    move-object/from16 v0, p0

    iget-object v6, v0, Ljp/co/evangelion/nervagentapps/c/a;->c:Landroid/view/LayoutInflater;

    const v7, 0x7f030002

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout;

    const v7, 0x7f07001e

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    new-instance v17, Ljava/lang/StringBuilder;

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v0, v17

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v8, 0x9

    if-le v9, v8, :cond_287

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    :goto_212
    move-object/from16 v0, v17

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    add-int/lit8 v8, v9, 0x1

    const v7, 0x7f070023

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v15}, Ljp/co/evangelion/nervagentapps/f/f;->i()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v7, 0x7f070024

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/g/a/a;->e()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v7, 0x7f070026

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/CheckBox;

    move-object/from16 v0, p0

    invoke-virtual {v7, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v9, Ljp/co/evangelion/nervagentapps/c/e;

    invoke-virtual {v15}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v17

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v18

    move-object/from16 v0, p0

    move/from16 v1, v17

    move/from16 v2, v18

    invoke-direct {v9, v0, v1, v2}, Ljp/co/evangelion/nervagentapps/c/e;-><init>(Ljp/co/evangelion/nervagentapps/c/a;II)V

    invoke-virtual {v7, v9}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object/from16 v0, p1

    iget v6, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    invoke-virtual {v15}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v9

    if-ne v6, v9, :cond_280

    move-object/from16 v0, p1

    iget v6, v0, Ljp/co/evangelion/nervagentapps/f/a/a;->b:I

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v4

    if-ne v6, v4, :cond_280

    move-object/from16 v0, p0

    iput-object v7, v0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    :cond_280
    move v4, v8

    :goto_281
    add-int/lit8 v6, v12, 0x1

    move v12, v6

    move v9, v4

    goto/16 :goto_1ca

    :cond_287
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v18, "0"

    move-object/from16 v0, v18

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_212

    :cond_29a
    move-object v11, v4

    goto/16 :goto_142

    :cond_29d
    move v4, v9

    goto :goto_281
.end method

.method public final b()I
    .registers 5

    const v2, 0xffff

    const v1, 0xfffe

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/c/e;

    iget v3, v0, Ljp/co/evangelion/nervagentapps/c/e;->b:I

    if-ne v3, v1, :cond_14

    move v0, v1

    :goto_13
    return v0

    :cond_14
    iget v1, v0, Ljp/co/evangelion/nervagentapps/c/e;->b:I

    if-ne v1, v2, :cond_1a

    move v0, v2

    goto :goto_13

    :cond_1a
    iget v0, v0, Ljp/co/evangelion/nervagentapps/c/e;->c:I

    goto :goto_13
.end method

.method public final onClick(Landroid/view/View;)V
    .registers 5

    move-object v0, p1

    check-cast v0, Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    if-ne v1, p1, :cond_f

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :goto_e
    return-void

    :cond_f
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/c/a;->d:Landroid/widget/CheckBox;

    goto :goto_e
.end method
