"""Prints a drawing in the website's two inks, black and orange.

    python3 halftone.py <in.png> <out.png> <width> <dot pitch> <line> [ink|print]

The pitch and the thickest line are in pixels of the finished picture.
print: white paper where the drawing is, an orange spot, black on top.
ink:   black only and see-through elsewhere, for the fighter on the cover.
Needs Pillow, NumPy and SciPy."""
import sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd
src,out,W,P,LN=sys.argv[1],sys.argv[2],int(sys.argv[3]),float(sys.argv[4]),int(sys.argv[5])
kind=sys.argv[6] if len(sys.argv)>6 else 'print'
SS=2
im=Image.open(src).convert('RGBA'); w=W*SS; h=round(im.height*w/im.width)
a=np.asarray(im.resize((w,h),Image.LANCZOS)).astype(np.float32)/255
al=a[...,3:4]; rgb=a[...,:3]*al+(1-al)
L=(rgb*np.array([.299,.587,.114],np.float32)).sum(-1); ink=1-L
mx,mn=rgb.max(-1),rgb.min(-1); sat=(mx-mn)/np.maximum(mx,1e-3)
r,g,b=rgb[...,0],rgb[...,1],rgb[...,2]
if kind=='print':
    orange=((sat>.35)&(r>=g*.98)&(g>=b)&(r>.5)).astype(np.float32)
    orange=nd.gaussian_filter(nd.binary_opening(orange>.5,iterations=2).astype(np.float32),1.2)
    ink=np.where(orange>.5,np.clip((ink-.45)*1.2,0,1),ink)
# Shading is what's left when thin dark lines are taken out; lines are the rest.
k=LN*SS|1
tone_src=nd.gaussian_filter(nd.grey_opening(ink,size=(k,k)),P*.35)
lines=np.clip((ink-tone_src-.18)/.16,0,1)
solid=np.clip((ink-.80)/.08,0,1)
yy,xx=np.mgrid[0:h,0:w].astype(np.float32); q=2*np.pi/(P*SS)*np.cos(np.pi/4)
t=(np.cos((xx+yy)*q)+np.cos((xx-yy)*q))/4+.5
tone=np.clip((tone_src-.09)/.74,0,1)
dots=np.clip((tone-(1-t))/.10+.5,0,1)*(tone>.015)
K=np.maximum(np.maximum(dots,lines),solid)
def shrink(m): return Image.fromarray((np.clip(m,0,1)*255).astype(np.uint8)).resize((W,round(h/SS)),Image.LANCZOS)
def layer(m,c): o=Image.new('RGBA',m.size,c+(0,)); o.putalpha(m); return o
o=Image.new('RGBA',(W,round(h/SS)),(255,255,255,0))
if kind=='print':
    drawn=nd.binary_closing(al[...,0]>.45,iterations=3)
    o=layer(shrink(drawn.astype(np.float32)),(255,255,255))
    o.alpha_composite(layer(shrink(orange),(255,106,31)))
    o.alpha_composite(layer(shrink(K),(0,0,0)))
else: o=layer(shrink(K),(0,0,0))
o.save(out)
