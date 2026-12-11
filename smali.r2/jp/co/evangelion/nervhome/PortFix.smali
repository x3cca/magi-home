.class public Ljp/co/evangelion/nervhome/PortFix;
.super Ljava/lang/Object;
.method public static fix(Landroid/content/Intent;)Landroid/content/Intent;
    .registers 4
    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;
    move-result-object v0
    if-nez v0, :go
    return-object p0
    :go
    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "com.android.browser.BrowserActivity"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n1
    const-string v1, "android.intent.category.APP_BROWSER"
    goto :sel
    :n1
    const-string v1, "jp.co.nttdocomo.carriermail.activity.EulaViewer"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n2
    const-string v1, "android.intent.category.APP_EMAIL"
    :sel
    const-string v0, "android.intent.action.MAIN"
    invoke-static {v0, v1}, Landroid/content/Intent;->makeMainSelectorActivity(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    goto :done
    :n2
    const-string v1, "com.android.contacts.activities.DialtactsActivity"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :dial
    return-object p0
    :dial
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.DIAL"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    :done
    const/high16 v1, 0x10000000
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    return-object v0
.end method
