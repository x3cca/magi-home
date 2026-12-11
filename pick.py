"""pick.py VERSION [last release's contents.json] : which apps in dist/ really changed since then?
Writes dist/contents.json and prints the changed ones. An app that did not change is left out of a release, and Obtainium then
goes on using the older release that has it, so there is no pointless update to tap through."""
import sys,os,glob,json,zipfile,hashlib,subprocess
ver=sys.argv[1]; old=json.load(open(sys.argv[2])) if len(sys.argv)>2 and os.path.getsize(sys.argv[2]) else {}
new={}; out=[]
for f in sorted(glob.glob('dist/*.apk')):
    x=subprocess.run(['tools/prebuilt/linux/aapt2','dump','xmltree','--file','AndroidManifest.xml',f],check=True,capture_output=True,text=True).stdout
    h=hashlib.sha256('\n'.join(l for l in x.split('\n') if 'versionCode' not in l and 'versionName' not in l).encode())
    z=zipfile.ZipFile(f)
    for i in sorted(z.infolist(),key=lambda i:i.filename):
        if i.filename!='AndroidManifest.xml' and not i.filename.startswith('META-INF/'): h.update(('%s %08x %d\n'%(i.filename,i.CRC,i.file_size)).encode())
    n=os.path.basename(f); h=h.hexdigest(); o=old.get(n)
    if o and o['hash']==h: new[n]=o
    else: new[n]={'hash':h,'version':ver}; out.append(f)
json.dump(new,open('dist/contents.json','w'),indent=1)
print('\n'.join(out))
