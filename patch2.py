import re
def ed(p,*prs):
    s=open(p).read()
    for a,b in prs:
        assert s.count(a)==1,(p,a,s.count(a)); s=s.replace(a,b)
    open(p,'w').write(s)
ed('smali/jp/co/evangelion/nervhome/Launcher.smali',('''.method public final startActivity(Landroid/content/Intent;)V
    .registers 6
''','''.method public final startActivity(Landroid/content/Intent;)V
    .registers 6
    invoke-static {p1}, Ljp/co/evangelion/nervhome/PortFix;->fix(Landroid/content/Intent;)Landroid/content/Intent;
    move-result-object p1
'''))
p='w/magiUniqueId-release/jp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService.smali'
s=open(p).read()
s,n=re.subn(r'const-string v0, "phone".*?getDeviceId\(\)Ljava/lang/String;\s+move-result-object v0','''invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v5, "android_id"
    invoke-static {v0, v5}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const/4 v5, 0x4
    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    const/16 v5, 0x10
    invoke-static {v0, v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J
    move-result-wide v5
    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v0''',s,flags=re.S); assert n==1; open(p,'w').write(s)
p='w/EvaMemoryWidget-release/jp/co/evangelion/memorycounter/EvaMemoryService.smali'; s=open(p).read()
assert s.count('"MB"')==2; s=s.replace('"MB"','"GB"')
s,n=re.subn(r'const-wide/16 v7, 0x400',"const-wide/32 v7, 0x100000",s,count=1); assert n
a='div-int/lit16 v0, v0, 0x400\n'; assert s.count(a)==1; s=s.replace(a,a+'    div-int/lit16 v0, v0, 0x400\n'); open(p,'w').write(s)
ed('w/EvaGoogle-release/jp/co/evangelion/googletoolbar/EvaGoogleWidgetProvider.smali',('android.search.action.GLOBAL_SEARCH','android.intent.action.WEB_SEARCH'))
