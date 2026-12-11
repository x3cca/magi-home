# -*- coding: utf-8 -*-
"""English for the NERV Staff app: asset(name, bytes), pool(bytes) for layouts / resources.arsc, SMALI patches"""
import re,struct
DECL={'おはようございます':'Good morning','こんにちは':'Hello','こんばんは':'Good evening','先ほどは':'earlier','昨日は':'yesterday','先日は':'the other day'}
ALARM=["Good morning! It's morning already! Time to get up, senpai!","Scheduled time approaching! Only seconds left until contact!","Pattern Blue confirmed! Sounding the alarm!","Wake-up time in mere seconds! You're in danger, please wake up!","Senpai, it's almost time for your next appointment.","Sen-pa-i! It's about time you got up, you know?","Your next appointment is coming up... May I come along?","(yawn) Senpaaai? It's time to get up! I'm going on ahead, okay?","Today is... the day of the decisive battle. You'll be fine, senpai. I'm praying for your victory.","(sigh) Being under the covers is bliss... But it's almost time to get up. Let's go, senpai!"]
D='月火水木金土日'; E3='Mon Tue Wed Thu Fri Sat Sun'.split(); EL='Monday Tuesday Wednesday Thursday Friday Saturday Sunday'.split()
S={'NERV職員専用アプリ':'NERV Staff','NERV職員専用アラーム':'NERV Staff Alarm','からメッセージが届きました':' sent you a message','アラームが発動しました':'Alarm activated','伊吹マヤ':'Maya Ibuki','技術開発部技術局一課':'Technical Development Section 1','二尉':'First Lieutenant','未登録':'Unregistered','なし':'None','大':'High','中':'Medium','小':'Low','極小':'Very low','サイレント':'Silent','デフォルト':'Default','おまかせ設定':'Surprise me','苗字':'Last name','名前':'First name','所属　':'Unit ','階級　':'Rank ','所在地':'Location','技術開発部技術局二課':'Technical Development Section 2','第3新東京市':'Tokyo-3','第三新東京市':'Tokyo-3','管理部情報管理局二課':'Information Management Section 2',
'今日は・・・決戦の日ですね。':'Today is... the decisive battle.','キャンセル':'Cancel','設定':'Set','では失礼します！':'Bye for now!','アラームをONにする':'Alarm on','時刻':'Time','繰り返し':'Repeat','月 火 水 木 金':'Mon Tue Wed Thu Fri','アラーム音':'Alarm sound','バイブレーション':'Vibration','その他の設定':'Other settings','アラーム設定':'Alarm settings','マナーモード中のアラーム':'Alarm while silenced','マナーモード中もアラームを鳴らす':'Ring even when the phone is on silent','アラームの音量':'Alarm volume','アラームの音量を設定する':'Set how loud the alarm is','スヌーズの間隔':'Snooze interval'}
for i,c in enumerate(D): S[c]=E3[i]; S[c+'曜日']=EL[i]
for n in (5,10,15,30): S['%d分'%n]='%d min'%n
JP=re.compile('[぀-ヿ㐀-鿿！-～]')
def asset(fn,d):
    t=d.decode('cp932'); nl='\r\n' if '\r\n' in t else '\r' if '\r' in t else '\n'; L=t.split(nl)
    if fn.endswith('maya_message.csv'):
        T={}; k=0
        for l in open('en/msg.txt',encoding='utf-8').read().split('\n'):
            if l.startswith('#'): k=int(l[1:]); T[k]=[]
            elif l: T[k].append((l[0],l[2:]))
        cur=0; n=0
        for i,l in enumerate(L):
            f=l.split(',')
            if f[0]=='[[*S]]': cur=int(f[1]); n=0
            elif f[0] in('[[SEND]]','[[RECV]]'):
                tag,s=T[cur][n]; n+=1; assert f[0][2]==tag,(cur,n,l,s); assert not re.search(r',(?! )',s),s
                for m in ('YOU','DATEPREFIX'): assert (m in f[2])==(m in s),(l,s)
                assert 'CLASS' not in f[2] or 'CLASS' in s; assert 'CLASS' not in s or 'CLASS' in f[2],l
                assert 'GREETING' not in s or 'GREETING' in f[2],l
                f[2]=s; L[i]=','.join(f)
            elif f[0]=='[[*E]]': assert n==len(T[cur]),(cur,n,len(T[cur]))
            else: L[i]=','.join(DECL.get(x,x) for x in f)
    elif fn.endswith('maya_alarm.csv'):
        n=0
        for i,l in enumerate(L):
            if l.startswith('[[TITLE]],') and JP.search(l): L[i]='[[TITLE]],'+ALARM[n]; n+=1
        assert n==10
    elif fn.endswith('contents.ini'):      # its rank and department are the wrong way round
        L=[l.replace('CLASS_NAME ','CLASS_NAME_').replace('DEPARTMENT ','CLASS_NAME ').replace('CLASS_NAME_','DEPARTMENT ') for l in L]; L=[re.sub(r'=(.*)$',lambda m:'='+S.get(m[1],m[1]),l) for l in L]
    o=nl.join(L); assert not JP.search(o),(fn,JP.findall(o)); return o.encode('utf-8')
def pool(d):
    """swap the strings in a compiled layout or resource table"""
    d=bytes(d)
    at=8 if d[:2]==b'\3\0' else struct.unpack_from('<H',d,2)[0]
    t,hs,size,n,ns,fl,ss,st=struct.unpack_from('<HHIIIIII',d,at); assert t==1
    off=struct.unpack_from('<%dI'%n,d,at+28); u8=fl&256; out=[]; changed=0
    for o in off:
        p=at+ss+o
        if u8:
            p+=2 if d[p]&128 else 1; l=d[p]
            if l&128: l=(l&127)<<8|d[p+1]; p+=2
            else: p+=1
            s=d[p:p+l].decode('utf-8')
        else:
            l=struct.unpack_from('<H',d,p)[0]; p+=2
            if l&0x8000: l=(l&0x7fff)<<16|struct.unpack_from('<H',d,p)[0]; p+=2
            s=d[p:p+2*l].decode('utf-16le')
        if s in S: s=S[s]; changed+=1
        elif JP.search(s): print('  left in Japanese:',repr(s))
        out.append(s)
    if not changed: return d
    b=b''; off=[]
    for s in out:
        off.append(len(b))
        if u8:
            e=s.encode('utf-8'); f=lambda k:bytes([k]) if k<128 else bytes([k>>8|128,k&255]); b+=f(len(s.encode('utf-16le'))//2)+f(len(e))+e+b'\0'
        else:
            e=s.encode('utf-16le'); k=len(e)//2; b+=(struct.pack('<H',k) if k<0x8000 else struct.pack('<HH',k>>16|0x8000,k&0xffff))+e+b'\0\0'
    b+=b'\0'*(-len(b)%4)
    sty=d[at+st:at+size] if ns else b''; so=d[at+28+4*n:at+28+4*n+4*ns]
    start=28+4*n+4*ns; new=struct.pack('<HHIIIIII',1,28,start+len(b)+len(sty),n,ns,fl&~1,start,start+len(b) if ns else 0)+struct.pack('<%dI'%n,*off)+so+b+sty
    d=bytearray(d[:at]+new+d[at+size:]); struct.pack_into('<I',d,4,len(d)); return bytes(d)
def smali(root):
    import os
    u=lambda s:''.join('\\u%04x'%ord(c) if ord(c)>126 else c for c in s)
    P=root+'/jp/co/evangelion/nervagentapps/'; N=0
    def ed(f,*ab):
        nonlocal N
        s=open(P+f).read()
        for a,b in ab: assert s.count(a)==1,(f,a,s.count(a)); s=s.replace(a,b); N+=1
        open(P+f,'w').write(s)
    ed('a/b.smali',('"Shift_JIS"','"UTF-8"'),('const-string v3, ","','const-string v3, ",(?! )"'))   # a comma and a space is just punctuation
    ed('a/d.smali',('"Shift_JIS"','"UTF-8"'))
    ed('d/a.smali',('"%s"'%u('二尉'),'"Lt."'))
    ed('f/x.smali',*[('"%s"'%u(x),'"%s"'%S[x]) for x in ('管理部情報管理局二課','二尉','第三新東京市')])
    ed('f/a/e.smali',*[('"%s"'%u(c),'"%s"'%S[c]) for c in list(D)+['なし']])
    return N
if __name__=='__main__':
    import zipfile
    z=zipfile.ZipFile('apps/NervStaff-release.apk')
    for i in z.namelist():
        if i.startswith('assets/'): print(i,len(asset(i,z.read(i))))
        if i=='resources.arsc' or i.startswith('res/layout'): pool(z.read(i))
    print(z.namelist()[:3],[i for i in z.namelist() if 'font' in i or i.endswith(('tf'))])
