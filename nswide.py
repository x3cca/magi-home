"""NERV Staff on the unfolded screen: its panels were cut to the old phone's width. Let them fill the row, stretching only their plain middle."""
import struct,zlib
# panels that size themselves by their picture -> fill the row
FILL={0x7f0200a4,0x7f020056,0x7f020102,0x7f0200f9}
# picture -> the part (of its width) that may stretch
MID={k:(.25,.7) for k in ('list_chara_back','alarm_page_back','alarm_page_back_none','alarm_page_back_on','setting_alarm_setting','setting_your_profile_back','setting_alarm_setting_setiing')}
def layout(d):
    d=bytearray(d); p=8; ids=[]
    while p<len(d):
        t,hs,sz=struct.unpack_from('<HHI',d,p)
        if t==0x180: ids=struct.unpack_from('<%dI'%((sz-hs)//4),d,p+hs)
        if t==0x102:
            at={}
            for i in range(struct.unpack_from('<H',d,p+28)[0]):
                q=p+36+20*i; n=struct.unpack_from('<I',d,q+4)[0]
                if n<len(ids): at[ids[n]]=q
            s,w=at.get(0x01010119),at.get(0x010100f4)   # src, layout_width
            if s and w and struct.unpack_from('<I',d,s+16)[0] in FILL and struct.unpack_from('<i',d,w+16)[0]==-2: struct.pack_into('<i',d,w+16,-1)
        p+=sz
    return bytes(d)
def png(name,d):
    """add Android's nine-patch marker (npTc)"""
    if name not in MID: return d
    if d[:4]==b'RIFF':   # the redrawn art is WebP, which has no room for the marker
        import io; from PIL import Image
        b=io.BytesIO(); Image.open(io.BytesIO(d)).save(b,'PNG',optimize=True); d=b.getvalue()
    assert d[12:16]==b'IHDR'
    w,h=struct.unpack('>II',d[16:24]); a,b=(int(w*x) for x in MID[name])
    # Res_png_9patch: the offsets are stored little-endian, everything else big-endian
    body=struct.pack('<4B2I',0,2,2,3,32,40)+struct.pack('>4i',0,0,0,0)+struct.pack('<I',48)+struct.pack('>4i3I',a,b,0,h,1,1,1)
    c=b'npTc'+body; return d[:33]+struct.pack('>I',len(body))+c+struct.pack('>I',zlib.crc32(c))+d[33:]
