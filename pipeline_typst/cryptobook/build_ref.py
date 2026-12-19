# -*- coding: utf-8 -*-
"""把参考中文 LaTeX 译文（v0.5）转换为 Typst 章节文件。"""
import os, re, subprocess, sys, json
REF = r'E:/Translate/work/typst/cryptobook/raw/ref-zh'
SCRATCH = r'E:/Translate/work/typst/cryptobook/scratch'
OUT = r'E:/Translate/pipeline_typst/cryptobook'
FILTER = os.path.join(OUT, 'ref_filter.lua')
ENVS = ['theorem','definition','example','lemma','corollary','fact','game','protocol','remark','exercise']
FUNCS = {'theorem':'thm','definition':'defn','example':'exm','lemma':'lem','corollary':'cor','fact':'fact',
         'game':'game','protocol':'prot','remark':'rem','exercise':'exer'}
PREFIX = {'theorem':'theo','definition':'def','example':'exmp','lemma':'lemma','corollary':'cor','fact':'fact',
          'game':'game','protocol':'ptcl','remark':'remark','exercise':'exer'}
CH_FILES = {
 2:'chapters/part1/chapter2/index.tex', 3:'chapters/part1/chapter3/index.tex',
 4:'chapters/part1/chapter4/index.tex', 5:'chapters/part1/chapter5/index.tex',
 6:'chapters/part1/chapter6/index.tex', 7:'chapters/part1/chapter7/index.tex',
 8:'chapters/part1/chapter8/index.tex', 9:'chapters/part1/chapter9/index.tex',
 18:'chapters/part3/chapter18/index.tex', 19:'chapters/part3/chapter19/index.tex',
 20:'chapters/part3/chapter20/index.tex', 'A':'chapters/part-appendix/chapter_a/index.tex',
 'B':'chapters/part-appendix/chapter_b/index.tex',
}

def expand(path):
    s = open(path, encoding='utf-8').read()
    s = re.sub(r'\\input\{figures/[^}]+\}', '', s)
    def rep(m):
        p = os.path.join(REF, m.group(1) + ('' if m.group(1).endswith('.tex') else '.tex'))
        return expand(p)
    return re.sub(r'\\input\{([^}]+)\}', rep, s)

def label_number(lab):
    if ':' in lab:
        pre, suf = lab.split(':', 1)
        if pre == 'eq':
            return '(' + suf.replace('-', '.') + ')'
        return suf.replace('-', '.')
    return lab

def insert_missing_labels(s, ch):
    """为缺少 label 的定理类环境补标签，编号取相邻同前缀编号之间。"""
    for env in ENVS:
        pref = PREFIX[env]
        pat = re.compile(r'\\begin\{' + env + r'\}(\[[^\]]*\])?\s*(\\label\{([^}]+)\})?')
        ms = list(pat.finditer(s))
        # 收集已有标签编号
        nums = []
        for m in ms:
            if m.group(3):
                try: nums.append(int(m.group(3).split(':')[-1].split('-')[-1]))
                except: pass
        # 逐个补
        offset = 0
        for i, m in enumerate(ms):
            if m.group(3):
                continue
            # 后继编号
            nxt = None
            for j in range(i+1, len(ms)):
                if ms[j].group(3):
                    try: nxt = int(ms[j].group(3).split(':')[-1].split('-')[-1])
                    except: pass
                    break
            if nxt is not None:
                num = nxt - 1
            else:
                # 前驱 +1
                prev = None
                for j in range(i-1, -1, -1):
                    if ms[j].group(3):
                        try: prev = int(ms[j].group(3).split(':')[-1].split('-')[-1])
                        except: pass
                        break
                num = (prev or 0) + 1
            lab = f'{pref}:{ch}-{num}'
            pos = m.end()
            s = s[:pos] + r'\label{' + lab + '}' + s[pos:]
            # 重新扫描
            return insert_missing_labels(s, ch)
    return s

def collect_meta(s, ch):
    """返回 label -> (func, number, title) 映射。"""
    meta = {}
    for env in ENVS:
        pat = re.compile(r'\\begin\{' + env + r'\}(\[([^\]]*)\])?\s*(\\label\{([^}]+)\})?')
        for m in pat.finditer(s):
            lab = m.group(4)
            if not lab:
                continue
            title = (m.group(2) or '').strip()
            num = lab.split(':',1)[1].replace('-', '.') if ':' in lab else ''
            meta[lab] = (FUNCS[env], num, title)
    return meta




def strip_block_emph(s):
    out=[]; i=0
    while True:
        j=s.find(r'\emph{', i)
        if j<0:
            out.append(s[i:]); break
        k=j+len(r'\emph{'); depth=1
        while k < len(s) and depth>0:
            if s[k]=='{': depth+=1
            elif s[k]=='}': depth-=1
            k+=1
        if depth!=0:
            out.append(s[j:j+len(r'\emph{')]); i=j+len(r'\emph{'); continue
        content=s[j+len(r'\emph{'):k-1]
        out.append(s[i:j])
        if r'\begin{' in content:
            out.append(content)
        else:
            out.append(s[j:k])
        i=k
    return ''.join(out)

def fix_math_commands(s):
    # 1) 将 {\rm ...} 转为 \mathrm{...}
    out=[]; i=0
    while True:
        j=s.find(r'{\rm', i)
        if j<0:
            out.append(s[i:]); break
        out.append(s[i:j])
        # 找 {\rm 的配对 }
        k=j+2; depth=1
        while k < len(s) and depth>0:
            if s[k]=='{': depth+=1
            elif s[k]=='}': depth-=1
            k+=1
        inner=s[j+4:k-1].lstrip()
        out.append(r'{\mathrm{'+inner+'}}')
        i=k
    s=''.join(out)
    # 2) 删除 \text{...} 参数内部嵌套的 \emph{...} 包装
    out=[]; i=0; key=r'\text{'
    while True:
        j=s.find(key, i)
        if j<0:
            out.append(s[i:]); break
        out.append(s[i:j+len(key)])
        k=j+len(key); depth=1
        while k < len(s) and depth>0:
            if s[k]=='{': depth+=1
            elif s[k]=='}': depth-=1
            k+=1
        arg=s[j+len(key):k-1]
        # 反复去掉 \emph{...}
        changed=True
        while changed:
            changed=False; p=0; buf=[]
            while True:
                q=arg.find(r'\emph{', p)
                if q<0:
                    buf.append(arg[p:]); break
                buf.append(arg[p:q])
                r=q+len(r'\emph{'); dep=1
                while r < len(arg) and dep>0:
                    if arg[r]=='{': dep+=1
                    elif arg[r]=='}': dep-=1
                    r+=1
                buf.append(arg[q+len(r'\emph{'):r-1])
                p=r; changed=True
            arg=''.join(buf)
        for tok in [r'\,', r'\;', r'\:', r'\!']:
            arg = arg.replace(tok, '')
        out.append(arg+'}')
        i=k
    return ''.join(out)

def fix_text_emph(s):
    """把 *行内公式中* 的 \\text{\\emph{...}} 简化为 \\text{...}，避免 pandoc/texmath 解析失败。"""
    key = r'\text{\emph{'
    out = []
    i = 0
    while True:
        j = s.find(key, i)
        if j < 0:
            out.append(s[i:]); break
        out.append(s[i:j])
        # 找到 \text{ 的起止
        start = j + len(r'\text{')
        depth = 1
        k = start
        while k < len(s) and depth > 0:
            if s[k] == '{': depth += 1
            elif s[k] == '}': depth -= 1
            k += 1
        if depth != 0:
            out.append(s[j:j+len(key)]); i = j + len(key); continue
        inner = s[start:k-1]  # \emph{...} 之后的全部
        # 去掉最外层的 \emph{ ... }
        if inner.startswith(r'\emph{'):
            # inner 形如 \emph{...} 或 \emph{...}\,；找出 \emph{ 的配对 }
            dep = 1; m = len(r'\emph{')
            while m < len(inner) and dep > 0:
                if inner[m] == '{': dep += 1
                elif inner[m] == '}': dep -= 1
                m += 1
            content = inner[len(r'\emph{'):m-1] + inner[m:]
        else:
            content = inner
        out.append(r'\text{' + content + '}')
        i = k
    return ''.join(out)

def preprocess(s, ch):
    s = insert_missing_labels(s, ch)
    s = s.replace(r'\begin{quote}', '').replace(r'\end{quote}', '')
    s = fix_text_emph(s)
    s = fix_math_commands(s)
    s = strip_block_emph(s)
    # 去掉 qed 相关宏，避免 Pandoc 数学警告
    s = s.replace(r'\pushQED{\qed}', '').replace(r'\qedhere', '').replace(r'\qed', '')
    # snote 可选标题注入为粗体段首
    def snote_rep(m):
        title = (m.group(1) or '').strip()
        title = title[1:-1] if title.startswith('[') and title.endswith(']') else title
        if not title: title = '注记'
        # 避免标题中的特殊字符破坏 LaTeX
        return r'\begin{snote}\textbf{' + title + r'}\par '
    s = re.sub(r'\\begin\{snote\}(\[[^\]]*\])?', snote_rep, s)
    # 引用替换
    def ref_rep(m):
        return label_number(m.group(1))
    s = re.sub(r'\\eqref\{([^}]+)\}', lambda m: '(' + label_number(m.group(1)).strip('()') + ')', s)
    s = re.sub(r'\\ref\s*\{([^}]+)\}', ref_rep, s)
    s = re.sub(r'\\cite\{([^}]+)\}', lambda m: '[' + m.group(1).replace(',', '; ') + ']', s)
    # 去掉图表/算法中的 input figures 已经完成
    return s

def convert(s, ch):
    meta = collect_meta(s, ch)
    s = preprocess(s, ch)
    tex = os.path.join(SCRATCH, f'ch{ch}_exp.tex')
    typ = os.path.join(SCRATCH, f'ch{ch}_raw.typ')
    open(tex, 'w', encoding='utf-8').write(s)
    r = subprocess.run(['pandoc','-f','latex','-t','typst','--lua-filter',FILTER,tex,'-o',typ],
                       capture_output=True, text=True, encoding='utf-8')
    if r.returncode != 0:
        print('PANDOC ERR ch', ch, r.stderr[:1000]); return None
    t = open(typ, encoding='utf-8').read()
    # 防止中文引用残缺
    t = t.replace('\\"', '”')
    t = re.sub(r'#(thm|defn|exm|lem|cor|fact|game|prot|rem|exer)\("([^"]+)"\)\[',
               lambda m: remap_env(t, m, meta), t)
    return t, meta

def remap_env(t, m, meta):
    # 单个环境头的替换（占位实现，稍后由 remap_all 处理）
    return m.group(0)

def remap_all(t, meta):
    def rep(m):
        fn, lab = m.group(1), m.group(2)
        if lab in meta:
            f2, num, title = meta[lab]
            title_part = f', title: "{title}"' if title else ''
            return f'#{f2}("{num}"{title_part})['
        return m.group(0)
    return re.sub(r'#(thm|defn|exm|lem|cor|fact|game|prot|rem|exer)\("([^"]+)"\)\[', rep, t)

def postprocess(t, ch, meta):
    t = remap_all(t, meta)
    # 带 label 的行间公式 -> #eqn("2.1")[$ ... $]
    def eq_rep(m):
        lab = m.group(1)
        num = lab.split(':')[-1].replace('-', '.')
        return f'#eqn("{num}")[${m.group(0)[1:m.group(0).rfind("$")]}$]'
    # 匹配 $...$<eq:label>：先处理单行，再处理多行
    t = re.sub(r'(?m)^\s*\$(.*)\$<eq:([^>]+)>\s*$', lambda m: f'#eqn("{m.group(2).split(":")[-1].replace("-", ".")}")[${m.group(1)}$]', t)
    t = re.sub(r'\$([^$]*?)\$<eq:([^>]+)>', lambda m: f'#eqn("{m.group(2).split(":")[-1].replace("-", ".")}")[${m.group(1)}$]', t, flags=re.S)
    # 删除其余 label 标记
    t = re.sub(r'<[A-Za-z][^<>\n]*:[^<>\n]*>', '', t)
    t = re.sub(r'(?<=[\s$])sect(?=[\s$])', 'without', t)
    t = re.sub(r'(?m)^\s*<[^>\n]+>\s*$', '', t)
    # 清理 Pandoc 转义括号（Typst 里 \( 实际按普通括号渲染，但可去掉反斜杠）
    t = t.replace(r'#scale(x: 120%, y: 120%)[\(]', '(')
    t = t.replace(r'#scale(x: 120%, y: 120%)[\)]', ')')
    t = t.replace(r'#scale(x: 180%, y: 180%)[\|]', '|')
    t = t.replace(r'\(', '(').replace(r'\)', ')')
    t = t.replace(r'\[', '[').replace(r'\]', ']').replace(r'\|', '|')
    # 删除孤立空 block 标签
    t = t.replace('~◻', '').replace('◻', '∎').replace('∎', '')
    t = re.sub(r'\n{3,}', '\n\n', t)
    return t.strip() + '\n'

def build_one(ch):
    ch = int(ch) if str(ch).isdigit() else str(ch)
    path = os.path.join(REF, CH_FILES[ch])
    s = expand(path)
    meta = collect_meta(insert_missing_labels(s, ch), ch)
    out = convert(s, ch)
    if out is None: return False
    t, _ = out
    t = postprocess(t, ch, meta)
    name = f'ch{int(ch):02d}.typ' if str(ch).isdigit() else f'app{ch}.typ'
    open(os.path.join(OUT, name), 'w', encoding='utf-8').write('#import "style.typ": *\n// 依据参考中文译本整理（原书 v0.6 结构）\n' + t)
    print('built', name, len(t))
    return True

if __name__ == '__main__':
    targets = sys.argv[1:] or ['2','3','4','5','6','7','8','9','18','19','20','A','B']
    for ch in targets:
        build_one(ch)
