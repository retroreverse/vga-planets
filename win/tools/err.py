#!/usr/bin/env python3
"""err.py : OCR the VB3 IDE error screenshot (message box + highlighted source line)."""
import subprocess,os,re; H=os.path.dirname(os.path.abspath(__file__)); p=H+'/../build/vbmake.png'
def ocr(crop,inv=False):
    return ' / '.join(x for x in subprocess.run(f"magick {p} -crop {crop} +repage -resize 300% -colorspace gray png:- | tesseract - - --psm 6 2>/dev/null",shell=True,capture_output=True,text=True).stdout.split('\n') if x.strip())
def main():
    raw=subprocess.run(f"magick {p} -depth 8 rgb:-",shell=True,capture_output=True).stdout; W=1024
    rows={}
    for y in range(140,768):
        n=[x for x in range(96,580) if raw[(y*W+x)*3:(y*W+x)*3+3]==b'\x00\x00\x80']
        if len(n)>=5: rows[y]=n
    ys=[y for y in rows if len(rows[y])>8 or 1]
    ys=[y for y in ys if any(b-a==1 for a,b in zip(rows[y],rows[y][1:]))]
    # highlighted band = run of >=9 rows containing long solid runs
    def solid(n): 
        best=c=1
        for a,b in zip(n,n[1:]): c=c+1 if b-a==1 else 1; best=max(best,c)
        return best
    hl=[y for y in rows if solid(rows[y])>=8]
    if hl:
        y0,y1=min(hl),max(hl); x=min(rows[y0]); print('LINE:',ocr(f'490x{y1-y0+3}+97+{y0-1}'),' [col px',x-99,']')
    print('PROC:',ocr('260x26+320+123')); 
    # message box: light panel (245,245,245)
    pts=[(x,y) for y in range(200,560,4) for x in range(0,1024,4) if raw[(y*W+x)*3]==245]
    if pts: X=[a for a,b in pts]; Y=[b for a,b in pts]; print('MSG:',ocr(f'{max(X)-min(X)-58}x{max(Y)-min(Y)-40}+{min(X)+58}+{min(Y)}'))
if __name__=='__main__': main()
