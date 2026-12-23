import sys, math, os, numpy as np
from PIL import Image, ImageDraw
d = sys.argv[1]; out = sys.argv[2]
names = sorted(f[:-4] for f in os.listdir(d) if f.endswith('.obj'))
def load(n):
    V=[];T=[];F=[];mtl=open(f'{d}/{n}.mtl').read().split('\n')
    tex=None;kd=(0.8,0.8,0.8)
    for l in mtl:
        if l.startswith('map_Kd'): tex=np.asarray(Image.open(f'{d}/'+l.split()[1]).convert('RGB'))
        if l.startswith('Kd'): kd=tuple(float(x) for x in l.split()[1:4])
    for l in open(f'{d}/{n}.obj'):
        p=l.split()
        if not p: continue
        if p[0]=='v': V.append([float(x) for x in p[1:4]])
        elif p[0]=='vt': T.append([float(x) for x in p[1:3]])
        elif p[0]=='f': F.append([int(x.split('/')[0])-1 for x in p[1:4]])
    return np.array(V),np.array(T),np.array(F),tex,kd
def Rz(a): c,s=math.cos(a),math.sin(a); return np.array([[c,-s,0],[s,c,0],[0,0,1]])
def Rx(a): c,s=math.cos(a),math.sin(a); return np.array([[1,0,0],[0,c,-s],[0,s,c]])
CW,CH=240,220; cols=4; rows=math.ceil(len(names)/cols)
img=Image.new('RGB',(cols*CW,rows*CH),(34,36,42)); dr=ImageDraw.Draw(img)
L=np.array([0.4,-0.5,0.75]); L/=np.linalg.norm(L)
for i,n in enumerate(names):
    V,T,F,tex,kd=load(n)
    Q=V@Rz(math.radians(-35)).T@Rx(math.radians(-55)).T
    tri=Q[F]; nrm=np.cross(tri[:,1]-tri[:,0],tri[:,2]-tri[:,0]); nl=np.linalg.norm(nrm,axis=1)+1e-9; nrm/=nl[:,None]
    # rotate normals like the verts; light in view space
    lit=np.clip(nrm@np.array([0.3,-0.5,0.8]),0,1)*0.75+0.25
    order=np.argsort(tri[:,:,1].mean(1))[::-1]  # far (large y) first; view looks along +y
    cx=(i%cols)*CW+CW//2; cy=(i//cols)*CH+CH//2+6; sc=88
    for k in order:
        if nrm[k,1]>0.0: pass
        if tex is not None and len(T):
            uv=T[F[k]].mean(0); h,w=tex.shape[:2]; c=tex[min(h-1,max(0,int((1-uv[1])*h))),min(w-1,max(0,int(uv[0]*w))) ]/255.0
        else: c=np.array(kd)
        c=tuple(int(min(255,255*v*lit[k])) for v in c)
        dr.polygon([(cx+tri[k,j,0]*sc, cy-tri[k,j,2]*sc) for j in range(3)],fill=c)
    dr.text((cx-CW//2+8,cy-CH//2+4),f'{n}  ({len(F)} tris)',fill=(230,230,230))
img.save(out)
