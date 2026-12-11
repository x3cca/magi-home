"""NERV Staff on the unfolded screen: its panels were cut to the old phone's width. Let them fill the row, stretching only their plain middle."""
import struct,zlib
# Maya's page: the boxes holding its two big buttons -> fill the row
WIDE={'res/layout/sub_contact_ditail_layout.xml':{0x7f070037,0x7f070123}}
# boxes sized by their picture's height -> fill the height
HIGH={'res/layout/main.xml':{0x7f0700a9}}   # the page frame behind every tab
# picture -> parts of its height that may stretch (default: all of it)
MIDY={'page_back':((.1,.35),(.46,.74),(.86,.95))}
# dialogs whose radio buttons sit beside rows of frame1 (88px at 480dpi = 29.3dp) + 5dp margins: make each button that tall so it lines up with its row
ROW={'res/layout/dialog_alarm_snooze.xml','res/layout/dialog_alarm_volume.xml'}
# ...and whose rows were too tall for the frame drawn round them: the frame pieces' 5dp margins become GAP dp
TIGHT=ROW|{'res/layout/dialog_alarm_repeat.xml'}; GAP=2
# id -> {margin attribute: dp}. The repeat dialog's frame is a fixed-size picture (centerInside) with an inner box for the
# day rows and room for the buttons below it; the rows stretched wider than that box and the buttons sat on its bottom
# line. Give the column a fixed width (rows ~245dp in the ~258dp box; side margins would depend on the screen's width,
# and on the folded screen squeezed "Wednesday") and push the buttons below the box (the column stays centred).
DIM={'res/layout/dialog_alarm_repeat.xml':{0x7f07001c:{0x010100f4:285,0x010100f7:0,0x010100f9:0},0x7f070018:{0x010100f8:56}}}
# panels that size themselves by their picture -> fill the row
FILL={0x7f0200a4,0x7f020056,0x7f020102,0x7f0200f9,0x7f020067}   # ...,buttons_setting_namebox (the profile's name boxes)
# picture -> the part (of its width) that may stretch
MID={k:((.05,.2),(.8,.95)) for k in ('contact_personal_button_message','contact_personal_button_message_on','contact_personal_button_none','contact_personal_button_open_line','contact_personal_button_open_line_on')}
MID.update({'alarm_page_button_%s%s'%(a,b):((.03,.2),(.8,.97)) for a in ('ok','delete','cancel') for b in ('','_on')})
MID.update({k:((.70,.80),) for k in ('alarm_page_setting','alarm_page_setting_on')})
MID.update({k:((.1,.9),) for k in ('setting_name_box','setting_name_box_on')})
MID.update({k:((.25,.7),) for k in ('page_back','list_chara_back','alarm_page_back','alarm_page_back_none','alarm_page_back_on','setting_alarm_setting','setting_your_profile_back','setting_alarm_setting_setiing')})
def layout(d,fn=''):
    d=bytearray(d); p=8; ids=[]
    while p<len(d):
        t,hs,sz=struct.unpack_from('<HHI',d,p)
        if t==0x180: ids=struct.unpack_from('<%dI'%((sz-hs)//4),d,p+hs)
        if t==0x102:
            at={}
            for i in range(struct.unpack_from('<H',d,p+28)[0]):
                q=p+36+20*i; n=struct.unpack_from('<I',d,q+4)[0]
                if n<len(ids): at[ids[n]]=q
            s,w,i=at.get(0x01010119),at.get(0x010100f4),at.get(0x010100d0)   # src, layout_width, id
            h,b=at.get(0x010100f5),at.get(0x01010107)   # layout_height, button
            if fn in ROW and b and h and struct.unpack_from('<i',d,h+16)[0]==-2: d[h+15]=5; struct.pack_into('<I',d,h+16,(round((88/3+2*GAP)*128)<<8)|0x11)
            if fn in TIGHT and s and struct.unpack_from('<I',d,s+16)[0] in (0x7f0200a1,0x7f0200a2,0x7f0200a3):
                for m in (0x010100f8,0x010100fa):   # layout_marginTop, layout_marginBottom
                    if at.get(m) and d[at[m]+15]==5: struct.pack_into('<I',d,at[m]+16,(GAP*128<<8)|0x11)
            for m,v in (DIM.get(fn,{}).get(struct.unpack_from('<I',d,i+16)[0],{}).items() if i else ()):
                assert at.get(m) and (d[at[m]+15]==5 or m==0x010100f4),(fn,hex(m)); d[at[m]+15]=5; struct.pack_into('<I',d,at[m]+16,(v*128<<8)|0x11)
            if h and i and struct.unpack_from('<i',d,h+16)[0]==-2 and struct.unpack_from('<I',d,i+16)[0] in HIGH.get(fn,()): struct.pack_into('<i',d,h+16,-1)
            if w and struct.unpack_from('<i',d,w+16)[0]==-2 and (s and struct.unpack_from('<I',d,s+16)[0] in FILL or i and struct.unpack_from('<I',d,i+16)[0] in WIDE.get(fn,())): struct.pack_into('<i',d,w+16,-1)
        p+=sz
    return bytes(d)
# panels squashed to their rows' height: the rivet circles on their sides (at mid height, as fractions of the picture)
# landed on the row labels. Paint them out with the panel's own colour.
ERASE={'setting_your_profile_back':((.052,.52,.122,.626),(.882,.52,.953,.626)),'setting_alarm_setting':((.052,.402,.122,.58),(.882,.402,.953,.58))}
def png(name,d):
    """add Android's nine-patch marker (npTc)"""
    if name not in MID: return d
    if d[:4]==b'RIFF' or name in ERASE:   # the redrawn art is WebP, which has no room for the marker
        import io; from PIL import Image, ImageDraw
        im=Image.open(io.BytesIO(d)).convert('RGBA'); W,H=im.size
        for x0,y0,x1,y1 in ERASE.get(name,()):
            c=im.getpixel((int(W*(x0+x1)/2),int(H*(y0-.04))))
            ImageDraw.Draw(im).rectangle((int(W*x0),int(H*y0),int(W*x1),int(H*y1)),fill=c)
        b=io.BytesIO(); im.save(b,'PNG',optimize=True); d=b.getvalue()
    assert d[12:16]==b'IHDR'
    w,h=struct.unpack('>II',d[16:24]); x=[int(w*v) for p in MID[name] for v in p]; y=[int(h*v) for p in MIDY.get(name,((0,1),)) for v in p]
    n=(len(x)+1)*(len(y)+1-(y[0]==0)-(y[-1]==h))
    # Res_png_9patch: the offsets are stored little-endian, everything else big-endian
    body=struct.pack('<4B2I',0,len(x),len(y),n,32,32+4*len(x))+struct.pack('>4i',0,0,0,0)+struct.pack('<I',32+4*len(x)+4*len(y))+struct.pack('>%di%di%dI'%(len(x),len(y),n),*x,*y,*[1]*n)
    c=b'npTc'+body; return d[:33]+struct.pack('>I',len(body))+c+struct.pack('>I',zlib.crc32(c))+d[33:]
