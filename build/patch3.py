import re,shutil,subprocess
shutil.rmtree('smali',ignore_errors=True); shutil.copytree('smali.r2','smali')
H='smali/jp/co/evangelion/nervhome/'; N='Ljp/co/evangelion/nervhome/'
class F:
    def __init__(s,n): s.p=H+n+'.smali'; s.t=open(s.p).read()
    def sub(s,a,b,n=1,within=None):
        t=s.t; i,j=0,len(t)
        if within: i=t.index(within); j=t.index('.end method',i)
        seg=t[i:j]; c=seg.count(a); assert c==n,(s.p,a,c)
        s.t=t[:i]+seg.replace(a,b)+t[j:]
    def save(s): open(s.p,'w').write(s.t)
# --- Workspace
w=F('Workspace')
# Commit the scroll position just before PortAnim finishes the visible turn.
for duration in ('0x1c2', '0x190'):
    w.sub('    const/16 v3, '+duration+'\n','    const/16 v3, 0xd2\n',1,'.method private a(IZ)V')
w.sub('invoke-virtual {p0}, Landroid/view/View;->getWidth()I','invoke-static {p0}, Lport/W;->pw(Landroid/view/View;)I',10)
m='.method protected onMeasure(II)V'
w.sub('    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V\n','''    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    invoke-static {p1, p2}, Lport/W;->pageSpec(II)I

    move-result p1
''',1,m)
w.sub('''    iget-boolean v0, p0, %sWorkspace;->j:Z

    if-eqz v0, :cond_5e
'''%N,'''    iget v0, p0, %sWorkspace;->portW:I

    iput v2, p0, %sWorkspace;->portW:I

    if-ne v0, v2, :port_w

    iget-boolean v0, p0, %sWorkspace;->j:Z

    if-eqz v0, :cond_5e

    :port_w
    iput-boolean v1, p0, %sWorkspace;->L:Z

    iput v1, p0, %sWorkspace;->s:I

    iget-boolean v0, p0, %sWorkspace;->D:Z

    if-nez v0, :port_d

    const/4 v0, 0x1

    iput-boolean v0, p0, %sWorkspace;->l:Z

    invoke-virtual {p0, v0}, %sWorkspace;->c(Z)V

    :port_d
    invoke-virtual {p0}, %sWorkspace;->l()I

    move-result v0

    invoke-static {v0}, Lport/W;->align(I)I

    move-result v0

    iput v0, p0, %sWorkspace;->K:I
'''%((N,)*10),1,m)
for d in (-1,1):
    w.sub("    add-int/lit8 v0, v0, %s0x1\n\n    invoke-direct {p0, v0, v1}, %sWorkspace;->a(IZ)V\n"%('-' if d<0 else '',N),"    const/4 v3, %d\n\n    invoke-static {p0, v0, v3}, Lport/W;->turn(Landroid/view/View;II)I\n\n    move-result v0\n\n    invoke-direct {p0, v0, v1}, %sWorkspace;->a(IZ)V\n"%(d,N),1,'.method public final a(I)V')
w.sub("    if-ge v1, v3, :cond_31\n","    invoke-static {p0, v3}, Lport/W;->far(Landroid/view/View;I)Z\n\n    move-result v3\n\n    if-eqz v3, :cond_31\n",1,'.method private a(IZ)V')
w.sub('# instance fields','# instance fields\n.field portW:I\n')
a='.method public final a()V'
w.sub('''    iget v0, p0, %sWorkspace;->c:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x1
'''%N,'''    const/4 v0, 0x1

    invoke-virtual {p0, v0}, %sWorkspace;->c(Z)V
'''%N,1,a)
# never leave the "animating" latch set when the GL surface isn't ready
w.sub('''    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_6a
    const/4 v0, 0x0
''','''    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    goto :port_l

    :cond_6a
    const/4 v0, 0x0

    iput-boolean v0, p0, %sWorkspace;->L:Z

    :port_l
'''%N,1,'.method protected onLayout(ZIIII)V')
g='.method private G()L'
w.sub('''    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0
''','''    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p0}, Lport/W;->side(Landroid/view/View;)I

    move-result v1

    add-int/2addr v0, v1
''',1,g)
w.sub('''    invoke-virtual {p0}, %sWorkspace;->l()I

    move-result v8
'''%N,'''    invoke-virtual {p0}, %sWorkspace;->l()I

    move-result v8

    invoke-static {p0, v8}, Lport/W;->page(Landroid/view/View;I)I

    move-result v8
'''%N,1,'.method private a(IILjava/lang/Object;')
w.sub('''    invoke-virtual {p0}, %sWorkspace;->l()I

    move-result v0
'''%N,'''    invoke-static {p0, v2}, Lport/W;->pageOf(Landroid/view/View;Landroid/view/View;)I

    move-result v0
''',1,'.method final a(%si;)V'%N)
d='.method public final a(%sv;IIIILjava/lang/Object;)V'%N
w.sub('    invoke-direct {p0}, %sWorkspace;->G()'%N,'''    move/from16 v0, p2

    invoke-static {p0, v0}, Lport/W;->dropX(Landroid/view/View;I)I

    move-result v0

    move/from16 p2, v0

    invoke-direct {p0}, %sWorkspace;->G()'''%N,1,d)
w.sub('    :goto_28\n','''    :goto_28
    invoke-static {p0, v13}, Lport/W;->page(Landroid/view/View;I)I

    move-result v13

''',1,d)
w.sub('    invoke-direct {p0}, %sWorkspace;->G()'%N,'''    invoke-direct {p0}, %sWorkspace;->F()V

    invoke-direct {p0}, %sWorkspace;->G()'''%(N,N),1,'.method public final a(Ljava/lang/Object;)Z')
w.sub('    .registers 3\n','''    .registers 3

    sget-boolean v0, {N}selector/a/PortAnim;->busy:Z

    if-eqz v0, :port_land

    new-instance v0, {N}PortLand;

    invoke-direct {{v0, p0}}, {N}PortLand;-><init>({N}Workspace;)V

    invoke-static {{v0}}, {N}selector/a/PortAnim;->after(Ljava/lang/Runnable;)V

    return-void

    :port_land
'''.format(N=N),1,a)
w.sub('.method public final c(Z)V\n    .registers 8\n','.method public final c(Z)V\n    .registers 8\n\n    invoke-static {p0, p1}, Lport/W;->pages(Landroid/view/View;Z)V\n')
HID="    invoke-static {p0}, Lport/W;->hide(%sWorkspace;)V\n\n    const/4 %s, 0x1\n\n    iput-boolean %s, p0, %sWorkspace;->J:Z\n"
for mm,r,tmp in (('.method private a(IZ)V','v1','v0'),('.method public final d()V','v0','v1'),('.method public final e()V','v0','v1'),('.method public onTouchEvent(','v2','v0')):
    w.sub("    invoke-virtual {p0, %s}, %sWorkspace;->c(Z)V\n"%(r,N),HID%(N,tmp,tmp,N),1,mm)
w.sub("    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z\n","    invoke-static {p0, v0}, Lport/W;->landed(Landroid/view/View;Ljava/lang/Runnable;)V\n",1,'.method protected onLayout(ZIIII)V')
w.save()
# --- DragLayer
f=F('DragLayer')
f.sub('    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I','    invoke-static {p1}, Lport/W;->touch(Landroid/view/MotionEvent;)V\n\n    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I',1,'.method public onInterceptTouchEvent')
f.sub('    .registers 17\n','    .registers 17\n\n    invoke-static/range {p1 .. p1}, Lport/W;->touch(Landroid/view/MotionEvent;)V\n',1,'.method public onTouchEvent'); f.save()
# --- CellLayout
c=F('CellLayout'); c.t=re.sub(r'\.field private final ([de]):I',r'.field private \1:I',c.t)
m='.method protected onMeasure(II)V'
c.sub('    .registers 25\n','''    .registers 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    iget v3, v0, {N}CellLayout;->g:I

    invoke-static {{v0, v1, v2, v3}}, Lport/W;->cells(Landroid/view/View;III)I

    move-result v3

    iput v3, v0, {N}CellLayout;->d:I

    sget v3, Lport/W;->ch:I

    iput v3, v0, {N}CellLayout;->e:I
'''.format(N=N),1,m)
for l in ('cond_122','cond_15d'): c.sub('    if-le v0, v1, :%s\n'%l,'',1,m)
c.save()
# --- widget host view
b=F('bb')
b.sub('''    iget-object v0, p0, %sbb;->c:Landroid/view/LayoutInflater;
'''%N,'''    new-instance v0, Lport/Tape;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lport/Tape;-><init>(Landroid/content/Context;)V

    return-object v0

    iget-object v0, p0, %sbb;->c:Landroid/view/LayoutInflater;
'''%N,1,'.method protected final getErrorView()')
b.t+='''
.method public final updateAppWidget(Landroid/widget/RemoteViews;)V
    .registers 2
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHostView;->updateAppWidget(Landroid/widget/RemoteViews;)V
    invoke-static {p0}, Lport/W;->dirty(Landroid/view/View;)V
    return-void
.end method
.method protected final onMeasure(II)V
    .registers 8
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
    invoke-static {p0, v0, v1}, Lport/W;->design(Landroid/appwidget/AppWidgetHostView;II)J
    move-result-wide v2
    const-wide/16 v0, 0x0
    cmp-long v0, v2, v0
    if-nez v0, :eva
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetHostView;->onMeasure(II)V
    return-void
    :eva
    const/high16 v1, 0x40000000
    long-to-int v0, v2
    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
    const/16 v4, 0x20
    shr-long/2addr v2, v4
    long-to-int v2, v2
    invoke-static {v2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
    invoke-super {p0, v1, v0}, Landroid/appwidget/AppWidgetHostView;->onMeasure(II)V
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setMeasuredDimension(II)V
    return-void
.end method

.method protected final onLayout(ZIIII)V
    .registers 16
    sub-int v0, p4, p2
    sub-int v1, p5, p3
    invoke-static {p0, v0, v1}, Lport/W;->design(Landroid/appwidget/AppWidgetHostView;II)J
    move-result-wide v6
    const-wide/16 v0, 0x0
    cmp-long v0, v6, v0
    if-nez v0, :eva
    invoke-super/range {p0 .. p5}, Landroid/appwidget/AppWidgetHostView;->onLayout(ZIIII)V
    return-void
    :eva
    long-to-int v5, v6
    const/16 v0, 0x20
    shr-long v0, v6, v0
    long-to-int v4, v0
    const/4 v2, 0x0
    const/4 v3, 0x0
    move-object v0, p0
    move v1, p1
    invoke-super/range {v0 .. v5}, Landroid/appwidget/AppWidgetHostView;->onLayout(ZIIII)V
    invoke-static {p0, v6, v7}, Lport/W;->scale(Landroid/appwidget/AppWidgetHostView;J)V
    return-void
.end method
'''; b.save()
# --- long press on the right-hand page: make it the current page first
l=F('Launcher')
# Use the same grid as CellLayout.onMeasure instead of the stock square widget_size.
l.sub('invoke-virtual {v1, v4, v3}, '+N+'CellLayout;->a(II)[I',
      'invoke-static {v1, v11, v4, v3}, Lport/W;->widgetSpan(Landroid/view/View;Landroid/appwidget/AppWidgetProviderInfo;II)[I')
l.sub('''    invoke-direct {p0, v0}, %sLauncher;->b(%si;)V
'''%(N,N),'''    instance-of v2, p1, {N}CellLayout;

    if-eqz v2, :port_nl

    iget-object v2, p0, {N}Launcher;->k:{N}Workspace;

    invoke-virtual {{v2, p1}}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p1

    if-ltz p1, :port_nl

    invoke-virtual {{v2, p1}}, {N}Workspace;->b(I)V

    invoke-static {{v2}}, {N}Workspace;->d({N}Workspace;)V

    :port_nl
    invoke-direct {{p0, v0}}, {N}Launcher;->b({N}i;)V
'''.format(N=N),1,'.method public final onLongClick')
l.sub('''    invoke-direct {v1, p0}, %sag;-><init>(%sLauncher;)V

    invoke-virtual {v0, v1}'''%(N,N),'''    invoke-direct {v1, p0}, %sag;-><init>(%sLauncher;)V

    iget-object v0, p0, %sLauncher;->j:%sDragLayer;

    invoke-virtual {v0, v1}'''%(N,N,N,N),1,'.method public final i()V')
z='.method private z()V'
l.sub('''    invoke-virtual {v0, v1}, %sselector/ScreenSelector;->c(I)V
'''%N,'''    sget-boolean v2, {N}selector/a/PortAnim;->busy:Z

    if-nez v2, :cond_50

    invoke-virtual {{v0, v1}}, {N}selector/ScreenSelector;->c(I)V

    new-instance v0, {N}PortZ;

    invoke-direct {{v0, p0}}, {N}PortZ;-><init>({N}Launcher;)V

    invoke-static {{v0}}, {N}selector/a/PortAnim;->after(Ljava/lang/Runnable;)V

    :cond_50
    return-void
.end method
.method public final portZ()V
    .registers 4

    const/4 v2, 0x0

    iget-boolean v0, p0, {N}Launcher;->L:Z

    if-eqz v0, :cond_50
'''.format(N=N),1,z); 
l.sub('    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V\n','    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V\n\n    invoke-static {p0}, Lport/W;->create(Landroid/app/Activity;)V\n',1)
l.sub('    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V\n','    const/4 v1, 0x0\n\n    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V\n',1)
l.sub('.method public final i()V\n','.method public final i()V\n    .registers 4\n\n    iget-object v0, p0, %sLauncher;->k:%sWorkspace;\n\n    if-eqz v0, :port_go\n\n    iget-boolean v1, p0, %sLauncher;->Q:Z\n\n    if-nez v1, :port_go\n\n    invoke-virtual {v0}, %sWorkspace;->A()Z\n\n    move-result v1\n\n    if-eqz v1, :port_go\n\n    iget-object v1, p0, %sLauncher;->P:%sselector/StereoScreenSelector;\n\n    invoke-static {p0, v0, v1}, Lport/W;->world(%sLauncher;%sWorkspace;%sselector/ScreenSelector;)V\n\n    :port_go\n    return-void\n.end method\n\n.method public final portI()V\n'%((N,)*9))
l.save()
TZ='''.class public final {N}PortZ;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.field final a:{N}Launcher;
.method public constructor <init>({N}Launcher;)V
    .registers 2
    invoke-direct {{p0}}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, {N}PortZ;->a:{N}Launcher;
    return-void
.end method
.method public final run()V
    .registers 2
    iget-object v0, p0, {N}PortZ;->a:{N}Launcher;
    invoke-virtual {{v0}}, {N}Launcher;->portZ()V
    return-void
.end method
'''
Z=TZ.format(N=N).replace('    iget-object v0, p0, '+N+'PortZ;->a','    const/4 v0, 0x0\n    sput v0, Lport/W;->dim:F\n    iget-object v0, p0, '+N+'PortZ;->a')
assert 'dim:F' in Z
open(H+'PortZ.smali','w').write(Z)
open(H+'PortLand.smali','w').write(TZ.format(N=N).replace('PortZ','PortLand').replace('Launcher;->portZ()V','Workspace;->a()V').replace('Launcher','Workspace'))
# --- dock icons fill their buttons
k=F('ActionButton')
k.sub('    invoke-virtual {p0, v3, v0, v3, v3}, Landroid/view/View;->setPadding(IIII)V\n','''    invoke-virtual {p0, v3, v0, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
'''); k.save()
# --- 3D
s=F('selector/ScreenSelector'); h0='.method public final a(IF)V'
h='.method public final a(IF)V'
s.sub('    const v2, 0x3d8f5c29    # 0.07f\n','    invoke-static {p0, p1}, %sselector/a/PortAnim;->deg(%sselector/ScreenSelector;I)F\n\n    move-result v2\n'%(N,N),1,h)
s.sub('    if-gez v3, :cond_43\n','    goto :cond_43\n',1,h)
s.sub('    const v2, 0x3d8f5c29    # 0.07f\n','    invoke-static {p0, p1}, %sselector/a/PortAnim;->deg(%sselector/ScreenSelector;I)F\n\n    move-result v2\n'%(N,N),1,'.method public final a(II)V')
s.sub('    mul-float/2addr v1, v2\n','    mul-float/2addr v1, v2\n\n    invoke-static {v1}, Lport/W;->turn(F)F\n\n    move-result v1\n',1,h)
s.sub('    mul-float v3, v1, v2\n','    mul-float v3, v1, v2\n\n    invoke-static {v3}, Lport/W;->turn(F)F\n\n    move-result v3\n',1,'.method public final a(II)V')
s.sub('    const/4 v6, 0x1\n','    const/4 v6, 0x1\n\n    sget-boolean v0, %sselector/a/PortAnim;->busy:Z\n\n    if-eqz v0, :port_t\n\n    return v6\n\n    :port_t\n'%N,1,'.method public onTouchEvent')
s.sub('    add-int/2addr v0, v4\n','    invoke-static {v4, v0}, Lport/W;->spin(II)I\n\n    move-result v0\n',1,'.method public onTouchEvent')
s.sub('.method private a(IZ)V','.method public final a(IZ)V'); s.t=re.sub(r'invoke-direct (\{[^}]*\}, '+re.escape(N+'selector/ScreenSelector;->a(IZ)V')+')',r'invoke-virtual \1',s.t)
s.save()
si=F('selector/i'); si.sub('    invoke-virtual {v0, v1}, %sselector/ScreenSelector;->a(I)V\n'%N,'    invoke-static {v0, v1}, Lport/W;->land(%sselector/ScreenSelector;I)V\n'%N); si.save()
# end of each 3D frame (W.end: the swipe's start waits for a frame showing the page's picture to be drawn)
k=F('a/i'); k.sub('    :cond_4d\n    return-void\n','    :cond_4d\n    invoke-static {}, Lport/W;->end()V\n\n    return-void\n',within='.method public onDrawFrame'); k.save()
# the long-press add menu: dark, in the launcher's colours (W.menu*)
k=F('ak')
k.sub('    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V\n','    const/4 v2, 0x4\n\n    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V\n',within='.method final a()Landroid/app/Dialog;')   # THEME_DEVICE_DEFAULT_DARK
k.sub('    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;\n','    invoke-static {v0, v1}, Lport/W;->menuTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;\n',within='.method final a()Landroid/app/Dialog;')
k.sub('    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;\n\n    move-result-object v0\n','    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;\n\n    move-result-object v0\n\n    invoke-static {v0}, Lport/W;->menu(Landroid/app/AlertDialog;)V\n',within='.method final a()Landroid/app/Dialog;')
k.save()
k=F('c')
k.sub('    check-cast v1, Landroid/widget/TextView;\n\n    invoke-virtual {v1, v0}, Landroid/view/View;->setTag','    check-cast v1, Landroid/widget/TextView;\n\n    invoke-static {v1}, Lport/W;->menuItem(Landroid/widget/TextView;)V\n\n    invoke-virtual {v1, v0}, Landroid/view/View;->setTag')
k.save()
q=F('selector/a/d'); q.t=re.sub(r'(Landroid/opengl/GLES20;->glDeleteTextures\(I\[II\)V\n)(\s+:cond_17\n)',r'\1\n    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/a/c;->b()Z\n\n    move-result v4\n\2',q.t,count=1); assert 'move-result v4\n\n    :cond_17' in q.t
q.sub('    invoke-static {p2}, '+N+'a/f;->a(Landroid/graphics/Bitmap;)'+N+'a/f;\n\n    move-result-object v1\n','    invoke-static {p2}, '+N+'a/f;->a(Landroid/graphics/Bitmap;)'+N+'a/f;\n\n    move-result-object v1\n\n    invoke-static {}, Lport/W;->mip()V\n');
# the wheel's sonar rings and wireframe globe: 2048 px art from res/raw (vec/globe.py), mipmapped so it stays smooth far and near
for fld, raw in (('e', '0x7f060004'), ('d', '0x7f060003'), ('c', '0x7f060002')):   # soner_up, soner_down, soner
    q.sub('    sget v1, %sbw;->%s:I\n\n    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;\n\n    move-result-object v1\n\n    invoke-static {v1}, %sa/f;->a(Landroid/graphics/Bitmap;)%sa/f;\n\n    move-result-object v1\n' % (N, fld, N, N),
          '    const v1, %s\n\n    invoke-static {p0, v1}, Lport/W;->hd(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;\n\n    move-result-object v1\n\n    invoke-static {v1}, %sa/f;->a(Landroid/graphics/Bitmap;)%sa/f;\n\n    move-result-object v1\n\n    invoke-static {}, Lport/W;->mip()V\n' % (raw, N, N))
q.sub('    invoke-static {p0, v1}, %sa/f;->a(Landroid/content/res/Resources;I)%sa/f;\n\n    move-result-object v1\n' % (N, N),
      '    invoke-static {p0, v1}, %sa/f;->a(Landroid/content/res/Resources;I)%sa/f;\n\n    move-result-object v1\n\n    invoke-static {}, Lport/W;->mip()V\n' % (N, N))
q.sub('    invoke-static {p0, v6}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;\n\n    move-result-object v6\n\n    invoke-static {v6}, '+N+'a/f;->a(Landroid/graphics/Bitmap;)'+N+'a/f;\n\n    move-result-object v6\n',
      '    invoke-static {p0, v6}, Lport/W;->jt(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;\n\n    move-result-object v6\n\n    invoke-static {v6}, '+N+'a/f;->a(Landroid/graphics/Bitmap;)'+N+'a/f;\n\n    move-result-object v6\n\n    invoke-static {}, Lport/W;->mip()V\n')   # node labels: HD (W.jt), mipmapped
D=N+'selector/a/d;'; A=N+'selector/a/a;'; E=N+'selector/a/e;'
for a in ('a(FFF)V','b(I)V'):
    q.t=q.t.replace('.method private '+a,'.method public final '+a); q.t=re.sub(r'invoke-direct (\{[^}]*\}, '+re.escape(D+'->'+a)+')',r'invoke-virtual \1',q.t)
q.sub('.method public final a(FFF)V\n    .registers 11\n','.method public final a(FFF)V\n    .registers 11\n\n    invoke-static {p2}, %sselector/a/PortAnim;->dist(F)F\n\n    move-result p2\n\n    invoke-static {p3}, %sselector/a/PortAnim;->high(F)F\n\n    move-result p3\n'%(N,N))
q.sub('    const v5, 0x3c75c28f    # 0.015f\n\n    mul-float/2addr v2, v5\n','    const v5, 0x3c75c28f    # 0.015f\n\n    mul-float/2addr v2, v5\n\n    invoke-static {v2}, %sselector/a/PortAnim;->lift(F)F\n\n    move-result v2\n'%N)
q.sub('.method private static a(I)F','.method public static a(I)F')
h='.method public final a(IIF%s%s)V'%(E,A)
q.sub('    .registers 16\n','''    .registers 16

    invoke-static/range {p0 .. p5}, %sselector/a/PortAnim;->page(%sIIF%s%s)Z

    move-result v0

    if-eqz v0, :port_b

    return-void

    :port_b
'''%(N,D,E,A),1,h)
q.sub('const-wide/16 v8, 0x29','const-wide/16 v8, 0x8',1,h)
q.sub('const/high16 v0, 0x40000000    # 2.0f','const v0, 0x3ecccccd    # 0.4f',1,h)
for n,o in (('a',1),('b',0)):
    q.sub('    .registers 11\n','''    .registers 11

    const/4 v0, %d

    invoke-static {p0, p1, v0, p2}, %sselector/a/PortAnim;->zoom(%sIZ%s)V

    return-void
'''%(o,N,D,A),1,'.method public final %s(I%s)V'%(n,A))
q.sub('    const v1, 0x3f828f5c    # 1.02f\n','    sget v1, Lport/W;->R:F\n',2)
q.sub('    const-wide v8, 0x3ff051eb80000000L    # 1.0199999809265137\n','    sget v8, Lport/W;->R:F\n\n    float-to-double v8, v8\n')
q.sub('    const-wide v8, -0x400fae1480000000L    # -1.0199999809265137\n','    sget v8, Lport/W;->R:F\n\n    neg-float v8, v8\n\n    float-to-double v8, v8\n')
h='.method public final a(IFL'
q.sub("    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F\n\n    move-result v4\n","    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F\n\n    move-result v4\n\n    invoke-static {p1, p2, v4, p3}, %sselector/a/PortAnim;->near(IFF%s)F\n\n    move-result v4\n"%(N,E),1,h)
q.sub("    rem-float/2addr v6, v7\n\n    const v7, 0x3c8efa35\n","    rem-float/2addr v6, v7\n\n    invoke-static {v2, p1, p2, p3}, %sselector/a/PortAnim;->card(IIF%s)F\n\n    move-result v6\n\n    const v7, 0x3c8efa35\n"%(N,E),1,h)
q.sub("    const v0, 0x424db6db\n\n    neg-int v1, v3\n\n    int-to-float v1, v1\n\n    mul-float/2addr v0, v1\n\n    const/high16 v1, 0x43b40000    # 360.0f\n\n    add-float/2addr v0, v1\n","    invoke-static {v3, p1, p2, p3}, %sselector/a/PortAnim;->card(IIF%s)F\n\n    move-result v0\n\n    const/high16 v1, 0x43b40000    # 360.0f\n"%(N,E),1,h)
q.save()
jw=F('selector/j'); jw.sub('    add-int/lit8 v0, v1, -0x1\n','    const/4 v0, -0x1\n\n    invoke-static {v1, v0}, Lport/W;->spin(II)I\n\n    move-result v0\n',1,'doInBackground'); jw.save()
r=F('a/f'); i=r.t.index('.method public static a(Landroid/view/View;)'); j=r.t.index('.end method',i)
r.t=r.t[:i]+'''.method public static a(Landroid/view/View;)Landroid/graphics/Bitmap;
    .registers 2
    invoke-static {p0}, Lport/W;->snap(Landroid/view/View;)Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
'''+r.t[j:]
r.t=r.t.replace('const/high16 v3, 0x46180000    # 9728.0f','const v3, 0x46180400'); r.save()
g=F('a/i')
g.sub('''    int-to-float v0, p2

    sget v1, %sa/i;->o:F
'''%N,'''    invoke-static {p2, p3}, Lport/W;->surface(II)F

    move-result v5

    int-to-float v0, p2

    mul-float/2addr v0, v5

    sget v1, %sa/i;->o:F
'''%N,1,'.method public onSurfaceChanged')
g.sub('    int-to-float v0, p3\n','    int-to-float v0, p3\n\n    mul-float/2addr v0, v5\n',1,'.method public onSurfaceChanged');
dm='.method public onDrawFrame'
g.sub('''    const/16 v1, 0x4100

    invoke-static {v1}, Landroid/opengl/GLES20;->glClear(I)V

''','',1,dm)
g.sub('    const-string v1, "glUseProgram"\n','    iget-object v2, p0, %sa/i;->p:%sa/h;\n\n    iget-object v2, v2, %sa/h;->a:%sa/a;\n\n    iget-object v2, v2, %sa/a;->d:[F\n\n    invoke-static {v1, v2}, Lport/W;->begin(I[F)V\n\n    const-string v1, "glUseProgram"\n'%((N,)*5),1,dm)
g.sub('    iget-object v1, v1, %sa/h;->e:[I\n'%N,'    iget-object v1, v1, %sa/h;->e:[I\n\n    invoke-static {v1}, Lport/W;->order([I)[I\n\n    move-result-object v1\n'%N,1,dm)   # cards away from the front go behind the globe (W.order)
g.sub('    aget v3, v1, v0\n','    aget v3, v1, v0\n\n    invoke-static {v3}, Lport/W;->obj(I)Z\n\n    move-result v4\n\n    if-eqz v4, :cond_4a\n',1,dm)
g.save()
# card refresh also refreshes the neighbour that shows this page on its right half
ck=F('ck')
ck.t=ck.t.replace('.method constructor','.method public constructor').replace('.class final','.class public final')
ck.sub('    invoke-static {}, Ljava/lang/System;->gc()V\n','''    sget-boolean v2, Lport/W;->two:Z

    if-eqz v2, :port_one

    add-int/lit8 v1, v1, 0x6

    rem-int/lit8 v1, v1, 0x7

    iget-object v2, p0, %sck;->b:%sWorkspace;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, %sselector/ScreenSelector;->a(ILandroid/view/View;)V

    :port_one
'''%(N,N,N)); ck.save()

# --- Unfolded, the half beside the lone page is empty: nothing there takes a touch, so Android never asks
# onInterceptTouchEvent about the moves, and it is what decides that a drag is a swipe. Ask it ourselves.
w=F('Workspace')
w.sub('''    :pswitch_4a
    iget v0, p0, %sWorkspace;->s:I
'''%N,'''    :pswitch_4a
    iget v0, p0, %sWorkspace;->s:I

    if-nez v0, :port_decided

    invoke-virtual {p0, p1}, %sWorkspace;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    :port_decided
    iget v0, p0, %sWorkspace;->s:I
'''%(N,N,N),1,'.method public onTouchEvent('); w.save()
# --- ready the 3D scene as soon as the screen is touched
a=F('Workspace')
a.sub('# instance fields', '# instance fields\n.field private swipes:Lport/PageTouch;')
a.t+='''
.method public final portResume(I)V
    .registers 4

    # The previous destination is the new origin, even before computeScroll commits it.
    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->k:I
    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I
    invoke-static {p0, v0, p1}, Lport/W;->turn(Landroid/view/View;II)I
    move-result v0
    const/4 v1, 0x1
    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->a(IZ)V
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->swipes:Lport/PageTouch;
    if-nez v0, :ready
    new-instance v0, Lport/PageTouch;
    invoke-direct {v0, p0}, Lport/PageTouch;-><init>(Ljp/co/evangelion/nervhome/Workspace;)V
    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->swipes:Lport/PageTouch;

    :ready
    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Workspace;->L:Z
    invoke-virtual {v0, p1, v1}, Lport/PageTouch;->touch(Landroid/view/MotionEvent;Z)Z
    move-result v0
    if-eqz v0, :normal
    return v0

    :normal
    invoke-static {p0, p1}, Lport/W;->down(Ljp/co/evangelion/nervhome/Workspace;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method
'''; a.save()

# --- other apps' icons in the launcher's style
a=F('be'); a.sub('    invoke-virtual {p2, p0}, Landroid/content/pm/PackageItemInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;\n\n    move-result-object v0\n','    invoke-virtual {p2, p0}, Landroid/content/pm/PackageItemInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;\n\n    move-result-object v0\n\n    invoke-static {v0, p2, p1}, Lport/Icon;->theme(Landroid/graphics/drawable/Drawable;Landroid/content/pm/ActivityInfo;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;\n\n    move-result-object v0\n'); a.save()

# --- app drawer: grid sized to the screen
X='extended/drawer/'; DR='Lport/Drawer;'
a=F(X+'a')
a.sub('    const/4 v0, 0x4\n\n    invoke-virtual {v1, v0}, Landroid/widget/GridView;->setNumColumns(I)V\n','    sget v0, Lport/Drawer;->cols:I\n\n    invoke-virtual {v1, v0}, Landroid/widget/GridView;->setNumColumns(I)V\n')
def sh(s):   # 20-per-page arithmetic -> Drawer.per
    s,n=re.subn(r'    (mul-int|div-int|rem-int|add-int)/lit8 (\w+), (\w+), 0x14\n',lambda m:'    sget v9, Lport/Drawer;->per:I\n\n    %s %s, %s, v9\n'%(m[1],m[2],m[3]),s)
    s,k=re.subn(r'    const/16 (\w+), 0x14\n',r'    sget \1, Lport/Drawer;->per:I\n',s); return s,n,k
for sig,regs in (('.method public final a(Landroid/view/ViewGroup;I)Ljava/lang/Object;',0),('.method public final a(Ljava/util/List;)V',0)):
    i=a.t.index(sig); j=a.t.index('.end method',i); m=a.t[i:j]
    r=int(re.search(r'\.registers (\d+)',m)[1]); par=3 if 'ViewGroup' in sig else 2
    # params move up: copy them down first
    loc=r-par; free=10
    m=m.replace('.registers %d'%r,'.registers %d'%(free+par+1),1)
    pre=''.join('    move-object/from16 v%d, p%d\n\n'%(0,0) for _ in ()) 
    m=re.sub(r'\bp(\d)\b',r'p\1',m)
    m,n,k=sh(m); print(sig[:60],'regs',r,'->',free+par+1,n,k)
    a.t=a.t[:i]+m+a.t[j:]
a.sub('    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;\n','    check-cast p3, Landroid/widget/GridView;\n\n    invoke-virtual {p3}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;\n\n    move-result-object p3\n\n    invoke-interface {v0, p3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z\n')
a.t=a.t.replace('.field private b:Ljava/util/List;','.field public b:Ljava/util/List;').replace('.field private e:I','.field public e:I').replace('.field private final f:','.field public final f:'); a.save()
a=F(X+'b')
a.sub('    const/16 v0, 0xdf\n\n    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setHeight(I)V\n','    invoke-static {p2}, Lport/Drawer;->cell(Landroid/widget/TextView;)V\n')
a.sub('    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V\n','    invoke-static {v1}, Lport/Drawer;->icon(Landroid/graphics/drawable/Drawable;)V\n')
a.sub('    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V\n',''); a.save()
a=F(X+'DrawerCell'); a.sub('    if-eqz v1, :cond_15\n','    goto :cond_15\n'); a.save()
a=F(X+'DrawerIndicator')
a.sub('    iget v0, p0, %sextended/drawer/DrawerIndicator;->d:I\n\n    move v2, v0\n'%N,'    iget v0, p0, %sextended/drawer/DrawerIndicator;->c:I\n\n    invoke-static {p0, v0}, Lport/Drawer;->dots(Landroid/view/View;I)I\n\n    move-result v0\n\n    move v2, v0\n'%N); a.save()
a=F(X+'MagiDrawer')
a.sub('    div-int/lit8 v1, v1, 0x14\n\n    add-int/lit8 v1, v1, 0x1\n','    invoke-static {v1}, Lport/Drawer;->pages(I)I\n\n    move-result v1\n')
a.t+="""
.method protected onMeasure(II)V
    .registers 3
    invoke-static {p0, p1, p2}, Lport/Drawer;->fit({M}II)V
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V
    return-void
.end method

.method public final portFit()V
    .registers 4
    iget-object v0, p0, {M}->h:{A}
    iget-object v1, v0, {A}->f:Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->clear()V
    iget-object v1, v0, {A}->b:Ljava/util/List;
    if-eqz v1, :no
    invoke-virtual {v0, v1}, {A}->a(Ljava/util/List;)V
    iget-object v1, p0, {M}->g:Landroid/support/v4/view/ViewPager;
    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->a(Landroid/support/v4/view/i;)V
    iget-object v1, p0, {M}->i:{I}
    iget v2, v0, {A}->e:I
    invoke-virtual {v1, v2}, {I}->b(I)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, {I}->a(I)V
    :no
    return-void
.end method
""".replace('{M}',N+X+'MagiDrawer;').replace('{A}',N+X+'a;').replace('{I}',N+X+'DrawerIndicator;'); a.save()
a=F('extended/ScreenItemView'); i=a.t.index('.method public draw('); SV=N+'extended/ScreenItemView;'
a.t=a.t[:i]+'''.method public draw(Landroid/graphics/Canvas;)V
    .registers 7
    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    iget-object v0, p0, %s->c:Ljava/lang/String;
    iget-object v1, p0, %s->e:Landroid/graphics/drawable/Drawable;
    iget-object v2, p0, %s->b:Landroid/graphics/Paint;
    invoke-static {p0, p1, v0, v1, v2}, Lport/W;->item(Landroid/view/View;Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/Paint;)V
    return-void
.end method
'''%(SV,SV,SV); a.save()
a=F('cb'); n0=a.t.count('Landroid/content/res/Resources;->getDimension(I)F'); print('icon size sites',n0)
a.t=re.sub(r'(Landroid/content/res/Resources;->getDimension\(I\)F\s+move-result (\w+)\n)',r'\1\n    const/high16 v1, 0x3fb00000    # 1.375f\n\n    mul-float/2addr \2, v1\n',a.t); 
m=re.search(r'\.method static b\(Landroid/graphics/drawable/Drawable;Landroid/content/Context;\)Landroid/graphics/drawable/Drawable;.*?\.end method',a.t,re.S)
a.t=a.t[:m.start()]+'''.method static b(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .registers 3

    invoke-static {p0, p1}, Lport/W;->dock(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method'''+a.t[m.end():]
a.save()
subprocess.run(['./build/jb.sh'],check=True)
