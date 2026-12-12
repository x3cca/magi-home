import zipfile,glob,re,os
D='../sh06d-dump/system/app/'
pat=re.compile(rb'nerv|evangel|(?<![a-z])eva(?![a-z])|magi_|angel|shinji|rei_|asuka|kakidashi',re.I)
for f in sorted(glob.glob(D+'*.apk')):
    try: z=zipfile.ZipFile(f)
    except Exception as e: print(f,e); continue
    hits={}
    od=f[:-4]+'.odex'
    for n in z.namelist():
        if n.endswith(('.png','.ogg','.mp4','.jpg')) :
            if pat.search(n.encode()): hits.setdefault('file',[]).append(n)
            continue
        b=z.read(n); b2=b.replace(b'\0',b'')
        for m in set(x.lower() for x in pat.findall(b2 if n.endswith('.arsc') or n.endswith('.xml') else b)):
            if pat.search(n.encode()) or m in (b'nerv',b'evangel',b'angel',b'shinji',b'asuka',b'kakidashi'): hits.setdefault(m.decode(),[]).append(n)
    if os.path.exists(od):
        b=open(od,'rb').read()
        for m in (b'nerv',b'NERV',b'evangel'):
            if m in b: hits.setdefault('odex:'+m.decode(),[]).append('')
    if any(k in hits for k in ('nerv','evangel','file','odex:nerv','odex:NERV','odex:evangel','shinji','asuka')):
        print(os.path.basename(f),os.path.getsize(f)//1024,'KB',{k:(len(v),v[:3]) for k,v in hits.items()})
