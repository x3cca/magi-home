"""Patches that give widgets live data (Java side: japps/port/D.java). fix(app, path, smali) -> smali"""
import re
def body(s,sig,code):
    """replace a whole method body"""
    i=s.index('.method '+sig); j=s.index('.end method',i); k=s.index('\n',i)
    return s[:k+1]+code+s[j:]
def one(s,a,b,n=1):
    assert s.count(a)==n,(a,s.count(a)); return s.replace(a,b)
def keep(s):
    """stop Android freezing a started service (japps/port/K.java)"""
    if '.super Landroid/app/Service;' not in s or not re.search(r'\.method public onStartCommand\(',s): return s
    def put(sig,call):
        return re.sub(r'(\.method public %s.*\n    \.registers \d+\n)'%re.escape(sig),lambda m:m[1]+'\n    invoke-static/range {p0 .. p0}, Lport/K;->%s(Landroid/app/Service;)V\n'%call,s,count=1)
    s=put('onStartCommand(','keep')
    if '.method public onDestroy()V' in s: return put('onDestroy()','stop')
    return s+'\n.method public onDestroy()V\n    .registers 1\n\n    invoke-static {p0}, Lport/K;->stop(Landroid/app/Service;)V\n\n    invoke-super {p0}, Landroid/app/Service;->onDestroy()V\n\n    return-void\n.end method\n'
def guard(s,cls,field,action):
    """Block a service start before K.keep when setup is missing: show the
    setup prompt, seed the context field onDestroy cleanup needs, and stop.
    Stopping also cancels the old alarm via the existing onDestroy path."""
    keep_line='    invoke-static/range {p0 .. p0}, Lport/K;->keep(Landroid/app/Service;)V\n'
    assert s.count(keep_line)==1
    code=('    const-class v0, %s;\n\n    const-string v1, "%s"\n\n    invoke-static {p0, v0, v1}, Lport/KAccess;->guard(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Z\n\n    move-result v0\n\n    if-nez v0, :port_blocked\n\n    goto :port_go\n\n    :port_blocked\n    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;\n\n    move-result-object v0\n\n    iput-object v0, p0, %s;->%s:Landroid/content/Context;\n\n    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V\n\n    const/4 v0, 0x0\n\n    return v0\n\n    :port_go\n'%(cls,action,cls,field))
    return s.replace(keep_line,code+keep_line,1)
def guard_void(s,sig,cls,field,action):
    """Same gate at a void update method the service's broadcast receiver
    can call directly, bypassing onStartCommand."""
    pat=r'(\.method %s\n    \.registers \d+\n)'%re.escape(sig)
    code=('    const-class v0, %s;\n\n    const-string v1, "%s"\n\n    invoke-static {p0, v0, v1}, Lport/KAccess;->guard(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Z\n\n    move-result v0\n\n    if-nez v0, :port_blocked2\n\n    goto :port_go2\n\n    :port_blocked2\n    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;\n\n    move-result-object v0\n\n    iput-object v0, p0, %s;->%s:Landroid/content/Context;\n\n    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V\n\n    return-void\n\n    :port_go2\n'%(cls,action,cls,field))
    s,n=re.subn(pat,lambda m:m[1]+'\n'+code,s,count=1); assert n==1,sig; return s
def fix(app,fn,s):
    s=keep(s)
    b0=fn.split('/')[-1][:-6]
    if app=='LocationReceiver' and b0=='LocationReceiverService':
        lc='Ljp/co/evangelion/locationreceiver/LocationReceiverService'; la='jp.co.evangelion.locationreceiver.LocationReceiverService.MY_UPDATE_ACTION'
        s=guard(s,lc,'a',la)
        s=guard_void(s,'private d()V',lc,'a',la)   # updateAllViews, also called by its receiver
        s=guard_void(s,'private e()V',lc,'a',la)   # error views, also called from onProviderDisabled
    if app=='EvaWeather' and b0=='EvaWeatherService':
        wc='Ljp/co/evangelion/evaweather/EvaWeatherService'; wa='jp.co.evangelion.evaweather.EvaWeatherService.MY_UPDATE_ACTION'
        s=guard(s,wc,'c',wa)
        s=guard_void(s,'private b()V',wc,'c',wa)   # update, also called by its receiver
    b=fn.split('/')[-1][:-6]
    if b.endswith('Provider'):
        s=re.sub(r'invoke-virtual (\{[vp]\d+, [vp]\d+\}), Landroid/content/Context;->startService\(Landroid/content/Intent;\)Landroid/content/ComponentName;',
                 r'invoke-static \1, Lport/KStart;->request(Landroid/content/Context;Landroid/content/Intent;)V',s)
        # Some providers immediately send their own service PendingIntent.
        # Route just that update through the same gate, leaving click intents alone.
        if 'Landroid/app/PendingIntent;->send()V' in s:
            s,n=re.subn(r'invoke-static \{(p[01]), v\d+, v0, v\d+\}, Landroid/app/PendingIntent;->getService[^\n]+\s+move-result-object v0\s+(:try_start_\w+)\s+invoke-virtual \{v0\}, Landroid/app/PendingIntent;->send\(\)V',
                        r'\2\n    invoke-static {\1, v0}, Lport/KStart;->request(Landroid/content/Context;Landroid/content/Intent;)V',s)
            assert n==1 and 'Landroid/app/PendingIntent;->send()V' not in s,fn
    if app=='EvaStorageCounterWidget':
        e='Ljp/co/evangelion/storagecounter/e;'
        if b=='f':
            s=body(s,'private static c()Z','    .registers 1\n    invoke-static {}, Lport/D;->hasCard()Z\n    move-result v0\n    return v0\n')
            s=one(s,'Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;','Lport/D;->card()Ljava/io/File;')
            m=s[s.index('.method public static b()'+e):]; m=m[:m.index('.end method')]
            z=re.sub(r'(    return-object v0\n)(?!.*return-object)',lambda q:'    return-object v0\n',m)
            z=re.sub(r'(    if-eqz v1, (:cond_\w+)\n)',r'    if-nez v1, :port_ok\n\n    const-string v1, "N/A"\n\n    iput-object v1, v0, %s->a:Ljava/lang/String;\n\n    const-string v1, " "\n\n    iput-object v1, v0, %s->b:Ljava/lang/String;\n\n    iput-object v1, v0, %s->c:Ljava/lang/String;\n\n    iput-object v1, v0, %s->d:Ljava/lang/String;\n\n    return-object v0\n\n    :port_ok\n'%(e,e,e,e),m,1)
            s=s.replace(m,z)
        if b=='e':   # "---" while counting is for values that exist
            s=s.replace('.method public final a()V\n','.method public final a()V\n',1)
            s=one(s,'    const-string v0, "---.--"\n','    iget-object v0, p0, %s->a:Ljava/lang/String;\n\n    const-string v1, "N/A"\n\n    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n    move-result v0\n\n    if-eqz v0, :port_n\n\n    return-void\n\n    :port_n\n    const-string v0, "---.--"\n'%e)
            i=s.index('.method public final a()V'); s=s[:i]+s[i:].replace('.registers 2','.registers 3',1)
        if b=='EvaStorageCounterViews':   # no slash beside N/A
            i=s.index('.method public final b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V'); t=s[i:]
            t=t.replace('    const-string v0, "/"\n','    const-string v0, "N/A"\n\n    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n    move-result v0\n\n    if-eqz v0, :port_s\n\n    const-string v0, " "\n\n    goto :port_t\n\n    :port_s\n    const-string v0, "/"\n\n    :port_t\n',1); s=s[:i]+t
    if app=='EvaUserPhoneNoWidget' and b=='EvaUserPhoneNoService':
        s=one(s,'invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getLine1Number()Ljava/lang/String;','invoke-static {v0}, Lport/D;->phone(Landroid/telephony/TelephonyManager;)Ljava/lang/String;')
    if app=='EvaAntennaLevelWidget' and b=='EvaAntennaLevelService':
        i=s.index('.method private a(Landroid/content/Context;)V'); t=s[i:]
        t,n=re.subn(r'(    iget v0, p0, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->d:I\n\s*\n\s*(?:\.line \d+\n)?\s*if-lez v0)',r'    invoke-static {p1}, Lport/D;->bars(Landroid/content/Context;)I\n\n    move-result v0\n\n    goto :cond_28\n\n\1',t,1); assert n; s=s[:i]+t
        assert ':cond_28\n' in t
    if app=='EvaCPUWidget' and b=='EvaCPUService':
        s=body(s,'private static f()Ljava/lang/String;','    .registers 1\n    invoke-static {}, Lport/D;->stat()Ljava/lang/String;\n    move-result-object v0\n    return-object v0\n')
    if app=='LocationReceiver':
        p='Ljp/co/evangelion/locationreceiver/'
        if b=='LocationReceiverService':
            # Old startGps(): getBestProvider + requestLocationUpdates("gps")
            # throws SecurityException under approximate-only access and
            # duplicates D.where's coarse-safe async fetch. Both callers
            # (update incl. the connectivity receiver, and touch) ignore its
            # result and read through i()/D.where, whose fresh-only null
            # drives the existing 1s x10 retry and 60s alarm. h()/stopGps
            # then no-ops because c is never set.
            s=body(s,'private g()Z','    .registers 1\n    const/4 v0, 0x0\n    return v0\n')
            i=s.index('.method private i()%sc;'%p); j=s.index('.end method',i); t=s[i:j]
            t,n=re.subn(r'(    iget-object v1, p0, %sLocationReceiverService;->e:Ljava/lang/String;\n)'%p,r'    iget-object v1, p0, %sLocationReceiverService;->a:Landroid/content/Context;\n\n    invoke-static {v1}, Lport/D;->where(Landroid/content/Context;)Landroid/location/Location;\n\n    move-result-object v1\n\n    goto :port_have\n\n\1'%p,t,1); assert n
            k=t.rindex('    if-eqz v1, :cond_'); t=t[:k]+'    :port_have\n'+t[k:]; s=s[:i]+t+s[j:]
        if b=='LocationReceiverViews':
            i=s.index('.method public final a(DDDD)V'); t=s[i:]; c='L'+p[1:]+'a;->a(D)Ljava/lang/String;'
            t=t.replace(c,'Lport/D;->lat(D)Ljava/lang/String;',1).replace(c,'Lport/D;->lon(D)Ljava/lang/String;',1); assert 'D;->lon' in t; s=s[:i]+t
        if b=='a':
            i=s.index('.method public static a(Ljava/lang/String;Landroid/graphics/Typeface;)'); z=s[i:]
            z,n=re.subn(r'(    const/high16 v1, 0x41e00000\b.*\n)',r'    invoke-static {p0}, Lport/D;->fit(Ljava/lang/String;)F\n\n    move-result v1\n',z,1); assert n; s=s[:i]+z
    if app=='EvaNewsReceiver' and b=='EvaNewsReceiverViews': s=one(s,'const/high16 v3, 0x41c00000 ','const/high16 v3, 0x41b00000 ')
    if app=='EvaNewsReceiver' and b=='b':
        s,n=re.subn(r'(    invoke-direct \{\w+, (\w+)\}, Ljava/net/URL;-><init>)',r'    invoke-static {\2}, Lport/D;->feed(Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object \2\n\n\1',s); assert n==2
        s=s.replace('const-string v1, "cache"','const-string v1, "cache2"').replace('const-string v0, "cache"','const-string v0, "cache2"')
        i=s.index('.method private static a(Ljava/util/ArrayList;Landroid/content/Context;)V'); z=s[i:]   # don't cache an empty list for a whole day
        z,n=re.subn(r'(Ljava/util/ArrayList;->size\(\)I\s+(?:\.line \d+\s+)?move-result (\w+)\n)',r'\1\n    if-nez \2, :port_some\n\n    return-void\n\n    :port_some\n',z,1); assert n; s=s[:i]+z
    if app=='EvaWeather':
        if b=='f': s=body(s,'private static b(Landroid/content/Context;)I','    .registers 2\n    invoke-static {p0}, Lport/D;->area(Landroid/content/Context;)I\n    move-result v0\n    return v0\n')
        if b=='g': s=body(s,'private static c(I)[B','    .registers 2\n    invoke-static {}, Lport/D;->sky()[B\n    move-result-object v0\n    return-object v0\n')
    return s
