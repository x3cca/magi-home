"""Build the NERV staff (Maya) app and the Eva wallpaper chooser -> w/un_x/"""
import os,re,shutil,subprocess,sys,zipfile
sys.argv=['wbuild2.py','vector','__none__']; sys.path[:0]=['vec','build']
P='w/NervStaff-port'; shutil.rmtree(P,ignore_errors=True); shutil.copytree('w/NervStaff-release',P); B=P+'/jp/co/evangelion/nervagentapps/'
def ed(f,a,b,n=1):
    t=open(B+f).read(); t,c=re.subn(a,b,t); assert c==n,(f,c); open(B+f,'w').write(t)
L=r'invoke-virtual (\{[^}]*\}), Landroid/app/Notification;->setLatestEventInfo\(Landroid/content/Context;'
for f in ('d/a.smali','receiver/IntentReceive.smali'): ed(f,L,r'invoke-static \1, Lport/N;->latest(Landroid/app/Notification;Landroid/content/Context;')
ed('alarmservice/a.smali',r'invoke-virtual (\{[^}]*\}), Landroid/app/AlarmManager;->set\(',r'invoke-static/range \1, Lport/N;->alarm(Landroid/app/AlarmManager;',3)
t=open(B+'alarmservice/a.smali').read()
t=re.sub(r'invoke-static/range \{([^}]*)\}, Lport/N',lambda m:'invoke-static {%s}, Lport/N'%m[1],t); open(B+'alarmservice/a.smali','w').write(t)
f='alarm/AlarmAlertScreen.smali'; ed(f,r'(    invoke-super \{p0, p1\}, Landroid/app/Activity;->onCreate\(Landroid/os/Bundle;\)V\n)',r'\1\n    invoke-static {p0}, Lport/N;->show(Landroid/app/Activity;)V\n')
os.makedirs(P+'/port',exist_ok=True); shutil.copy('asm/port/N.smali',P+'/port/')
import glob,live
for x in ['asm/port/K.smali'] + glob.glob('asm/port/K$*.smali'): shutil.copy(x,P+'/port/')
f=B+'alarmservice/AlarmService.smali'; t=live.keep(open(f).read()); assert 'Lport/K' in t; open(f,'w').write(t)
ed('NervStaffActivity.smali',r'sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;','const-string v0, "SH-06DNERV"')

# subtitles on the calls
for x in glob.glob('asm/port/S*.smali'): shutil.copy(x,P+'/port/')
ed('i/a.smali',r'(    :cond_291\n)',r'''\1    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v2, 0x7f070164

    invoke-interface {v1, v2}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v0}, Lport/S;->show(Landroid/view/View;Ljava/lang/String;)V
''')
ed('NervStaffActivity.smali',r'(    invoke-virtual \{p0, v0\}, Landroid/app/Activity;->setContentView\(I\)V\n)',r'\1\n    invoke-static {p0}, Lport/S;->edge(Landroid/app/Activity;)V\n')
# the name pop-up moves up out of the keyboard's way
ed('c/m.smali',r'(    const v0, 0x7f03000a\n\n    invoke-virtual \{p0, v0\}, Landroid/app/Dialog;->setContentView\(I\)V\n)',r'\1\n    invoke-static {p0}, Lport/S;->ime(Landroid/app/Dialog;)V\n')
# the Add New Alarm bar fills its row
ed('alarm/l.smali',r'(    const v1, 0x7f07010b\n\n    invoke-interface \{v0, v1\}, Ljp/co/evangelion/nervagentapps/b;->findViewById\(I\)Landroid/view/View;\n\n    move-result-object v0\n)',r'\1\n    invoke-static {v0}, Lport/S;->fill(Landroid/view/View;)V\n')

n=0
for b,_,fs in os.walk(B):
    for f in fs:
        t=open(os.path.join(b,f)).read()
        t,c=re.subn(r'invoke-virtual (\{\w+\}), Landroid/database/sqlite/SQLiteDatabase;->close\(\)V',r'invoke-static \1, Lport/N;->close(Landroid/database/sqlite/SQLiteDatabase;)V',t)
        if c: n+=c; open(os.path.join(b,f),'w').write(t)
print(n,'db closes')
