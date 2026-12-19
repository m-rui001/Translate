import subprocess,re,os
ref='E:/Translate/work/typst/cryptobook/raw/ref-zh'
out='E:/Translate/work/typst/cryptobook/scratch/test_ch2.typ'
# expand chapter 2
def expand(path):
 s=open(path,encoding='utf-8').read()
 def rep(m):
  p=os.path.join(ref,m.group(1)+'.tex')
  return expand(p)
 s=re.sub(r'\\input\{figures/[^}]+\}', '', s)
 s=re.sub(r'\\input\{([^}]+?)(?:\.tex)?\}',rep,s)
 return s
s=expand(os.path.join(ref,'chapters/part1/chapter2/index.tex'))
# refs
def refsub(m):
 key=m.group(1); lab=key.split(':')[-1]
 return lab.replace('-','.')
s=re.sub(r'\\ref\{([^}]+)\}',refsub,s)
s=re.sub(r'\\eqref\{([^}]+)\}',lambda m:'('+m.group(1).split(':')[-1].replace('-','.')+')',s)
s=re.sub(r'\\cite\{([^}]+)\}',lambda m:'['+m.group(1)+']',s)
# snote title injection
s=re.sub(r'\\begin\{snote\}(\[[^\]]*\])?',lambda m:r'\begin{snote}\textbf{'+((m.group(1) or '[]')[1:-1] or '注')+r'}\par ',s)
open('E:/Translate/work/typst/cryptobook/scratch/ch2_exp.tex','w',encoding='utf-8').write(s)
r=subprocess.run(['pandoc','-f','latex','-t','typst','--lua-filter',r'E:/Translate/pipeline_typst/cryptobook/ref_filter.lua',r'E:/Translate/work/typst/cryptobook/scratch/ch2_exp.tex','-o',out],capture_output=True,text=True,encoding='utf-8')
print('rc',r.returncode, r.stderr[:500])
t=open(out,encoding='utf-8').read()
print(t[:1800])
