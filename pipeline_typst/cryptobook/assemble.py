# -*- coding: utf-8 -*-
"""汇总 LLM 分块译文，规范化为 Typst 章节文件，并生成前言/占位章节。"""
import os, re, glob
from mathfix import fix_math_identifiers
ROOT = r'E:/Translate/work/typst/cryptobook'
OUT = r'E:/Translate/pipeline_typst/cryptobook'
TR = os.path.join(ROOT, 'translated')

CHAPTERS = [
 ('ch10', 415, 449, '公钥工具'),
 ('ch11', 450, 482, '公钥加密'),
 ('ch12', 483, 541, '选择密文安全的公钥加密'),
 ('ch13', 542, 598, '数字签名'),
 ('ch14', 599, 630, '基于哈希的快速签名'),
 ('ch15', 631, 697, '椭圆曲线密码学与配对'),
 ('ch16', 698, 727, '对数论假设的攻击'),
 ('ch21', 869, 937, '认证密钥交换'),
 ('ch22', 938, 1010, '门限密码学'),
 ('ch23', 1011, 1108, '安全多方计算'),
]
KIND = {'定理':'thm','定义':'defn','引理':'lem','推论':'cor','例':'exm','事实':'fact',
        '攻击游戏':'game','协议':'prot','注记':'rem','练习':'exer','证明':'proof'}

def protect_math(s, fn):
    out=[]; parts=s.split('$')
    for i,p in enumerate(parts):
        out.append(fn(p) if i%2==0 else '$'+p+'$')
    return ''.join(out)

def norm_emphasis(s):
    def f(t):
        # 先保护 ** 粗体，再将 Markdown 斜体转为 Typst 斜体
        t = re.sub(r'\*\*([^*\n]+)\*\*', lambda m: '\x00'+m.group(1)+'\x01', t)
        t = re.sub(r'(?<!\*)\*([^*\n]+)\*(?!\*)', lambda m: '_'+m.group(1)+'_', t)
        t = t.replace('\x00','*').replace('\x01','*')
        return t
    return protect_math(s, f)


def fix_eqn_blocks(t):
    def rep(m):
        num, inner = m.group(1), m.group(2).strip()
        if inner.startswith('$'):
            return m.group(0)
        # 去掉包裹在公式外的普通括号/句号造成的排版问题
        return f'#eqn("{num}")[$\n{inner}\n$]'
    return re.sub(r'#eqn\("([^"]+)"\)\[\s*\n(.*?)\n\s*\]', rep, t, flags=re.S)


ENV_RE = re.compile(r'^#(thm|defn|exm|lem|cor|fact|game|prot|rem|exer|proof)\(')
def repair_blocks(t):
    lines = t.splitlines()
    out=[]
    depth=0
    in_math=False
    for ln in lines:
        if ENV_RE.match(ln) and depth>0:
            out.append(']'*depth); depth=0
        if re.match(r'^={2,4}\s', ln) and depth>0:
            out.append(']'*depth); depth=0
        if depth==0 and ln.strip()==']':
            continue
        buf=[]; inm=in_math; instr=False
        i=0
        while i < len(ln):
            ch=ln[i]
            if inm:
                if ch=='$' and (i==0 or ln[i-1]!='\\'): inm=False
                i+=1; continue
            if instr:
                if ch=='"' and (i==0 or ln[i-1]!='\\'): instr=False
                i+=1; continue
            if ch=='$': inm=True; i+=1; continue
            if ch=='"': instr=True; i+=1; continue
            buf.append(ch); i+=1
        in_math=inm
        depth += ''.join(buf).count('[') - ''.join(buf).count(']')
        out.append(ln)
    if depth>0:
        out.append(']'*depth)
    return '\n'.join(out)

def fix_title_quotes(t):
    out=[]
    for line in t.splitlines():
        if 'title: "' in line and '")[' in line:
            pre, rest = line.split('title: "', 1)
            idx = rest.find('")[')
            if idx < 0: out.append(line); continue
            title = rest[:idx]
            if '"' in title:
                title = title.replace('"', '\\"')
            line = pre + 'title: "' + title + '")[' + rest[idx+3:]
        out.append(line)
    return '\n'.join(out)

def wrap_plain_math_lines(t):
    out=[]
    for ln in t.splitlines():
        st=ln.strip(); cjk=bool(re.search(r'[\u4e00-\u9fff]', ln))
        if ln.count('$')==1 and ln.rstrip().endswith('$'):
            if cjk:
                ln = ln.rstrip()[:-1]
            elif re.search(r':=|arrow|quad|=', ln):
                ln = ln.rstrip()[:-1]
                ln = ln[:len(ln)-len(ln.lstrip())] + '$ ' + ln.strip() + ' $'
        st=ln.strip()
        if '$' not in ln and st and not st.startswith(('#','//','=','-','+','|','>','[')) and not cjk:
            if ('arrow' in ln) or ('quad ' in ln) or (':=' in ln) or (re.search(r'[\^_=]', ln) and re.search(r'[A-Za-z]', ln)):
                indent = ln[:len(ln)-len(ln.lstrip())]
                out.append(indent + '$ ' + st + ' $'); continue
        out.append(ln)
    return '\n'.join(out)

def fix_math(t):
    # #raw(block, '''...''') -> Typst fenced code block
    t = re.sub(r"#raw\(block,\s*'''(.*?)'''\)",
               lambda m: '```\n' + m.group(1).strip('\n') + '\n```', t, flags=re.S)
    # $ formula #comment[$(15.5)$] $ -> #eqn("15.5")[$ formula $]
    t = re.sub(r'(?m)^\$\s*(.*?)\s*#comment\[\$\((\d+(?:\.\d+)+)\)\$\]\s*\$',
               lambda m: f'#eqn("{m.group(2)}")[$\n{m.group(1).strip()}\n$]', t)
    # cases( $ ... $ ) -> cases( ... )
    t = re.sub(r'cases\(\s*\$\s*(.*?)\s*\$\s*\)',
               lambda m: 'cases(' + m.group(1).strip() + ')', t, flags=re.S)
    t = wrap_plain_math_lines(t)
    t = re.sub(r'(?m)^(\s*)\$\s*(.*?)\s*#\((\d+(?:\.\d+)+)\)\s*\$\s*$', lambda m: f'{m.group(1)}#eqn("{m.group(3)}")[$\n{m.group(2).strip()}\n$]', t)
    for _ in range(3):
        t = re.sub(r'(?m)^\$\s*\n(\s*\$[^\n]*\$)\s*\n\$\s*$', r'\1', t)
    # 清理模型在公式里写的回车/特殊记号
    t = t.replace('$#defn$', '')
    t = t.replace('$#defn', '')
    t = re.sub(r'#quad\s*#\{square\}#', '∎', t)
    t = t.replace('#quad', '∎').replace('#{square}#', '')
    t = t.replace('<-', ' arrow.l ')
    t = t.replace('arrow.l.rarrow.l', 'arrow.l.r.double')
    t = re.sub(r'arrow\.([lr])arrow', r'arrow.\1', t)
    t = re.sub(r'#line\(width:\s*100%,\s*label:\s*\[(.*?)\]\)', r'\1', t, flags=re.S)
    t = re.sub(r'#cite\(<([^>]+)>\)', r'[\1]', t)
    t = t.replace('arrow.l.double[_R]', 'arrow.l.double^(R)')
    for nm in ['proof','thm','defn','exm','lem','cor','fact','game','prot','rem','exer','fig','eqn']:
        t = t.replace(f'#upright("{nm}")', '#'+nm)
    t = t.replace('upright("title"):', 'title:')
    t = t.replace('dot $"', 'dot "').replace('+ $"', '+ "').replace('= $"', '= "')
    # 单行/多行 $$...$$ 与 tag()
    def repl(m):
        inner = m.group(1).strip()
        tag = re.search(r'\\?tag\s*\(([^)]+)\)', inner)
        if tag:
            num = tag.group(1).strip().strip('"')
            inner = re.sub(r'\\?tag\s*\([^)]+\)', '', inner).strip()
            return f'#eqn("{num}")[$\n{inner}\n$]'
        return '$\n' + inner + '\n$'
    t = re.sub(r'\$\$(.*?)\$\$', repl, t, flags=re.S)
    # 单 $ 中带 tag 的行间公式（整行/段）
    def repl2(m):
        inner = m.group(1).strip()
        tag = re.search(r'\\?tag\s*\(([^)]+)\)', inner)
        if tag:
            num = tag.group(1).strip().strip('"')
            inner = re.sub(r'\\?tag\s*\([^)]+\)', '', inner).strip()
            if '\n' in inner or len(inner) > 55 or '=' in inner:
                return f'#eqn("{num}")[$\n{inner}\n$]'
        return m.group(0)
    t = re.sub(r'\$([^$\n]*(?:\n[^$\n]*)*?)\$(?=\s*(?:\n|$))', repl2, t)
    # 常见的不合法转义
    t = t.replace(r'\/', '/')
    t = fix_title_quotes(t)
    t = fix_eqn_blocks(t)
    t = fix_math_identifiers(t)
    # math string subscript: $"Dlog"_g -> $("Dlog")_g
    parts = t.split('$')
    for i in range(1, len(parts), 2):
        parts[i] = re.sub(r'"([^"\n]*)"(_\{?[A-Za-z0-9]+\}?|\^\{?[A-Za-z0-9]+\}?)', r'("\1")\2', parts[i])
        parts[i] = re.sub(r'#upright\("comment"\)', '#comment', parts[i])
    t = '$'.join(parts)
    return t

def wrap_theorems(t):
    """把 Markdown 粗体定理标签段落包装为 #thm 等环境。"""
    lines = t.splitlines()
    out = []
    i = 0
    label_re = re.compile(r'^\s*\*\*(定理|定义|引理|推论|例|事实|攻击游戏|协议|注记|练习|证明)\s*([0-9A-Z]+(?:\.[0-9]+)*)?\s*(?:[（(]([^）)]*) [）)])?\s*[.。]?\*\*\s*[.。：:]?\s*(.*)$')
    # 上面的正则里（标题）可能没有空格，改为更宽松
    label_re = re.compile(r'^\s*\*\*(定理|定义|引理|推论|例|事实|攻击游戏|协议|注记|练习|证明)\s*([0-9A-Z]+(?:\.[0-9]+)*)?\s*(?:[（(]([^）)]*)[）)])?\s*[.。]?\*\*\s*[.。：:]?\s*(.*)$')
    stop_re = re.compile(r'^\s*(\*\*(定理|定义|引理|推论|例|事实|攻击游戏|协议|注记|练习|证明)\s*[0-9A-Z]*|={2,4}\s|#fig\(|#(thm|defn|exm|lem|cor|fact|game|prot|rem|exer|proof)\()')
    while i < len(lines):
        m = label_re.match(lines[i])
        if not m or (m.group(1) != '证明' and not m.group(2)):
            out.append(lines[i]); i += 1; continue
        kind, num, title, rest = m.group(1), m.group(2) or '', (m.group(3) or '').strip(), m.group(4)
        buf = [rest] if rest else []
        i += 1
        while i < len(lines):
            if stop_re.match(lines[i]):
                break
            buf.append(lines[i]); i += 1
        body = '\n'.join(buf).strip()
        if kind == '证明':
            out.append('#proof[\n' + body + '\n]')
        else:
            fn = KIND.get(kind, 'thm')
            args = f'"{num}"'
            if title:
                args += f', title: "{title}"'
            out.append(f'#{fn}({args})[\n' + body + '\n]')
        out.append('')
    return '\n'.join(out)

def convert_chunk(s):
    s = s.strip()
    # 去掉代码围栏
    s = re.sub(r'^```[a-zA-Z]*\s*\n', '', s)
    s = re.sub(r'\n```\s*$', '', s)
    s = re.sub(r'```[a-zA-Z]*\n?', '', s)
    # 去掉模型说明/页码
    s = re.sub(r'(?m)^\s*(?:===== )?原书第\s*\d+\s*页(?:\s*=====)?\s*$', '', s)
    # 处理 Markdown 图块：# 图 15.1 ... *图 15.1：...*
    lines = s.splitlines(); out = []; i = 0
    while i < len(lines):
        m = re.match(r'^\s*#\s*图\s*([0-9]+\.[0-9]+(?:-[a-z])?|[0-9]+-[0-9]+)\b\s*$', lines[i])
        if m:
            fid = m.group(1).replace('-', '.') if '-' in m.group(1) and '.' not in m.group(1) else m.group(1)
            num = m.group(1)
            j = i + 1; buf = []; caption = ''
            while j < len(lines) and j < i + 12:
                ln = lines[j].strip()
                cm = re.match(r'^\*?图\s*' + re.escape(num) + r'[：:]\s*(.*?)\*?$', ln)
                if cm:
                    caption = cm.group(1).strip(); j += 1; break
                if ln: buf.append(ln)
                j += 1
            if caption:
                cap = ' '.join(buf + ([caption] if caption else []))
                cap = re.sub(r'^(?:图\s*' + re.escape(num) + r'[：:]\s*)', '', cap)
                out.append(f'#fig("fig:{num.replace(".", "-")}")[{cap}]')
                i = j; continue
        out.append(lines[i]); i += 1
    s = '\n'.join(out)
    # 去掉章标题
    s = re.sub(r'(?m)^\s*#\s*第\s*\d+\s*章\s*$', '', s)
    # 标题：先处理 == / = / ## 形式
    lines = s.splitlines(); out=[]
    for ln in lines:
        m = re.match(r'^\s*(={1,4}|#{1,4})\s+(.*?)\s*$', ln)
        if m:
            mark, title = m.group(1), m.group(2)
            title = re.sub(r'^\d+(?:\.\d+)*[\.、]?\s*', '', title).strip()
            if not title: continue
            # 纯章标题（“第 15 章”“椭圆曲线密码学与配对”等）已在上面去掉；此处按层级
            lvl = len(mark)
            if ln.lstrip().startswith('#'):
                lvl = len(mark) - 1 if len(mark) >= 2 else 1
            # 映射：一级/二级 -> 节 ==；三级 -> 小节 ===；四级 -> 小段 ====
            if lvl <= 2: out.append('== ' + title)
            elif lvl == 3: out.append('=== ' + title)
            else: out.append('==== ' + title)
        else:
            out.append(ln)
    s = '\n'.join(out)
    # 章标题（# 椭圆曲线密码学与配对 等仍为 # 且不是 ==）
    s = re.sub(r'(?m)^#\s+(?!图)([^\n]{1,40})\s*$', lambda m: m.group(0), s)
    # #fig 只保留一个图号前缀；去掉 caption 开头的“图 X.Y：”
    def figfix(m):
        fid = m.group(1); cap = m.group(2)
        cap = re.sub(r'^\s*图\s*\d+(?:\.\d+)?(?:-[a-z])?\s*[：:]\s*', '', cap)
        return f'#fig("{fid}")[{cap.strip()}]'
    s = re.sub(r'#fig\("([^"]+)"\)\[(.*?)\]', figfix, s, flags=re.S)
    # 修复 #fig(...) 后紧跟的多段说明：保留
    s = fix_math(s)
    s = norm_emphasis(s)
    s = wrap_theorems(s)
    s = re.sub(r'\n{3,}', '\n\n', s)
    return s.strip()

def assemble(ch, a, b, title):
    d = os.path.join(TR, ch)
    files = {}
    for fn in glob.glob(os.path.join(d, 'p*.typ')):
        m = re.match(r'p(\d+)-(\d+)\.typ$', os.path.basename(fn))
        if m and os.path.getsize(fn) > 2:
            files[int(m.group(1))] = fn
    # 按页覆盖拼接；如果后续更大块与旧块重叠，优先用覆盖该起始页的块
    parts = []; p = a
    while p <= b:
        if p in files:
            fn = files[p]
            m = re.match(r'p(\d+)-(\d+)\.typ$', os.path.basename(fn))
            q = int(m.group(2))
            parts.append(open(fn, encoding='utf-8').read())
            p = q + 1
        else:
            p += 1
    body = '\n\n'.join(parts)
    body = convert_chunk(body)
    # 去掉开头可能残留的章标题行
    body = re.sub(r'^\s*#\s*(第\s*\d+\s*章|' + re.escape(title) + r')\s*\n+', '', body)
    body = re.sub(r'^\s*#[ \t]+[^\n]{1,50}\n+', '', body, count=1)
    for nm in ['proof','thm','defn','exm','lem','cor','fact','game','prot','rem','exer','fig','eqn']:
        body = body.replace(f'#upright("{nm}")', '#'+nm)
    body = body.replace('upright("title"):', 'title:')
    body = body.replace('upright("proof")(title:', '#proof(title:')
    body = body.replace('\\"', '"')
    body = body.replace('cal(V)_cal(A$', 'cal(V)_cal(A)$')
    body = body.replace('#emph[// ', '#emph[')
    body = body.replace('#exn(', '#exer(')
    body = fix_title_quotes(body)
    body = body.replace('\\\\"', '\\"')
    body = body.replace('arrow.l.from(arrow.bar)', 'arrow.l.r')
    body = body.replace('arrowst.l.r.random', 'arrow.l.r').replace('arrow.l.r.random', 'arrow.l.r')
    body = body.replace('plus.circle', 'xor')
    body = body.replace('\\upright("left")', '(').replace('\\upright("right")', ')')
    body = re.sub(r'\\frac\{([^{}]*)\}\{([^{}]*)\}', r'((\1)/(\2))', body)
    body = re.sub(r'\{#[^}]+\}', '', body)
    lines0 = body.splitlines(); out0=[]
    for ln in lines0:
        # stray $ ... $ wrapping a table cell row like: $ [], [arrow.l.long], [], $
        mt = re.match(r'^(\s*)\$\s*((?:\[\]|\[[^\]]*\])(?:\s*,\s*(?:\[\]|\[[^\]]*\]))*\,?)\s*\$\s*$', ln)
        if mt and '],' in mt.group(2):
            out0.append(mt.group(1) + mt.group(2))
            continue
        mm = re.match(r'^\s*(.*?)\s*#\((\d+(?:\.\d+)+)\)\s*$', ln)
        if mm and '$' not in ln:
            out0.append(f'#eqn("{mm.group(2)}")[$\n{mm.group(1).strip()}\n$]')
        else:
            out0.append(ln)
    body = '\n'.join(out0)
    lines = body.splitlines()
    for k, ln in enumerate(lines):
        if ln.count('$') >= 3 and ln.count('$') % 2 == 1 and ln.rstrip().endswith('$'):
            lines[k] = ln.rstrip()[:-1]
    body = '\n'.join(lines)
    body = repair_blocks(body)
    if body.count('$') % 2 == 1:
        body += '\n$'
    header = '#import "style.typ": *\n// 由原书 PDF 分块翻译整理\n\n= ' + title + '\n\n'
    open(os.path.join(OUT, ch + '.typ'), 'w', encoding='utf-8').write(header + body.strip() + '\n')
    print('assembled', ch, len(body), 'pages', len(parts))

def write_front():
    # 前言：取已翻译的封面/前言，截到目录前
    p = os.path.join(TR, 'ch01', 'p0001-0004.typ')
    s = open(p, encoding='utf-8').read() if os.path.exists(p) else ''
    s = s.split('== 目录')[0]
    s = re.sub(r'^A Graduate Course.*?\n.*?\n.*?\n', '', s, flags=re.S)
    s = s.replace('== 前言', '#heading(level: 1, outlined: false)[前言]')
    s = norm_emphasis(fix_math(s))
    open(os.path.join(OUT, 'preface.typ'), 'w', encoding='utf-8').write(
        '#import "style.typ": *\n// 前言\n' + s.strip() + '\n')
    # 第 1 章：原书正文缺省（仅目录列出）
    open(os.path.join(OUT, 'ch01.typ'), 'w', encoding='utf-8').write('''#import "style.typ": *

= 引言

#note[原书第 0.6 版（2023 年 1 月）的正文中未印出第 1 章的内容：目录列有本章及以下两节标题，但正文直接从第 2 章开始。这里保留原书目录中的节标题，以存其目。]

== 历史密码

== 全书使用的术语
''')
    # 第 17 章：原书仅列目录标题（正文缺省）
    open(os.path.join(OUT, 'ch17.typ'), 'w', encoding='utf-8').write('''#import "style.typ": *

= 基于格的后量子密码学

#note[原书第 0.6 版（2023 年 1 月）中，第 17 章仅列入目录与节标题，正文尚未写出（原书前言称少数小节 forthcoming）。以下保留原书目录所列各节标题。]

== 整数格

== 格上的困难问题

=== SIS 问题

=== 学习有误差（LWE）问题

=== 环上 LWE 问题

== 从格中进行陷门采样

== 基于格问题的签名

== 基于格的公钥加密

== 全同态加密

== 一个有趣的应用：使用格分解整数

== 笔记

== 练习
''')
    # 附录 C、D：原书“待写”
    open(os.path.join(OUT, 'appC.typ'), 'w', encoding='utf-8').write('''#import "style.typ": *

= 基本复杂性理论

#note[原书第 0.6 版此附录为“待写”（To be written）。]
''')
    open(os.path.join(OUT, 'appD.typ'), 'w', encoding='utf-8').write('''#import "style.typ": *

= 概率性算法

#note[原书第 0.6 版此附录为“待写”（To be written）。]
''')

if __name__ == '__main__':
    write_front()
    for ch, a, b, title in CHAPTERS:
        if os.path.isdir(os.path.join(TR, ch)):
            assemble(ch, a, b, title)
