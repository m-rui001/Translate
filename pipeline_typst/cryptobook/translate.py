# -*- coding: utf-8 -*-
"""用免费辅助模型翻译原书指定章节为 Typst 正文片段（按页分块、可续跑）。"""
import os, re, json, time, sys, threading, requests
from concurrent.futures import ThreadPoolExecutor, as_completed
ROOT = r'E:/Translate/work/typst/cryptobook'
EX = os.path.join(ROOT, 'extracted')
OUT = os.path.join(ROOT, 'translated')
os.makedirs(OUT, exist_ok=True)
MODELS = json.load(open(r'C:/Users/hp/.pi/agent/models.json', encoding='utf-8'))
P = MODELS['providers']['hcnsec']
PROXIES = {'http': 'http://127.0.0.1:7897', 'https': 'http://127.0.0.1:7897'}
MODEL = os.environ.get('CRYPTO_TRANSLATE_MODEL', 'glm-5.3-flash')

TASKS = [
 ('ch01', 1, 18, 'Introduction（引言）'),
 ('ch10', 415, 449, 'Public key tools（公钥工具）'),
 ('ch11', 450, 482, 'Public key encryption（公钥加密）'),
 ('ch12', 483, 541, 'Chosen ciphertext secure public key encryption（选择密文安全的公钥加密）'),
 ('ch13', 542, 598, 'Digital signatures（数字签名）'),
 ('ch14', 599, 630, 'Fast hash-based signatures（基于哈希的快速签名）'),
 ('ch15', 631, 697, 'Elliptic curve cryptography and pairings（椭圆曲线密码学与配对）'),
 ('ch16', 698, 727, 'Attacks on number theoretic assumptions（对数论假设的攻击）'),
 ('ch21', 869, 937, 'Authenticated Key Exchange（认证密钥交换）'),
 ('ch22', 938, 1010, 'Threshold cryptography（门限密码学）'),
 ('ch23', 1011, 1108, 'Secure multi-party computation（安全多方计算）'),
]
PAGE_CHUNK = int(os.environ.get('CRYPTO_PAGE_CHUNK', '4'))

SYSTEM = '''你是密码学教材的专业译者。把下面英文原文逐段准确、完整地译成自然、通顺的学术中文，直接输出 Typst 0.15 正文片段（不要 markdown 代码围栏，不要解释）。

严格格式约定：
1. 不要输出章标题（如“Chapter 15”及其后的章名），也不要输出页码或“原书第 N 页”标记。节标题写 `== 标题`，小节写 `=== 标题`，更小标题写 `==== 标题`；标题中不要写节号（Typst 会自动编号）。
2. 数学公式用 Typst 数学：行内 `$...$`，独立公式 `$ ... $`。原文有编号的独立公式写成 `#eqn("15.3")[$ ... $]`，编号必须与原文一致。不要保留 LaTeX 反斜杠命令（如 \\frac、\\mathcal）；用 Typst 写法（frac、cal、bold、upright、sans、sum、product、integral、arrow.r、arrow.l、eq.not、lt.eq、gt.eq、times、dot、dots.h、thin、quad 等）。
3. 定理类环境（编号必须与原文一致）：
   - `#thm("15.1", title: "标题")[ ... ]`，无标题则省略 `title: "..."`；
   - `#lem` 引理、`#cor` 推论、`#defn` 定义、`#exm` 例、`#fact` 事实、`#game` 攻击游戏、`#rem` 注记、`#exer` 练习、`#prot` 协议，用法同 `#thm`；
   - 证明写成 `#proof[ ... ]`。
4. 图：在原文图题处输出 `#fig("fig:15-1")[图题译文]`，编号与原文一致；子图题可写在图题里。不要编造图的内容，后续配图。
5. 列表用 `- `（无序）或 `+ `（有序）；算法/协议框可用 `#boxed[ ... ]`；表格可用简单 `#table(columns: (...), ...)`，如难排版可改成对齐的列表，但不得丢失数据。
6. 每个自然段之间空一行，不要手写缩进。必须保留全部内容：每段、公式、定理、证明、例子、练习（含所有小问、提示）、脚注、图题。不要总结、不要省略、不要评论。
7. 人名和算法名保留英文（Alice、Bob、ElGamal、RSA、Diffie-Hellman、Schnorr、Merkle 等）；术语首次出现可写“中文（English）”，之后用中文或通用缩写。统一术语：adversary 对手；challenger 挑战者；attack game 攻击游戏；advantage 优势；negligible 可忽略不计；efficient 有效；cipher 密码；plaintext 明文；ciphertext 密文；key 密钥；semantic security 语义安全；message authentication code 消息认证码（MAC）；collision resistant hash function 抗碰撞哈希函数；authenticated encryption 认证加密；public key encryption 公钥加密；digital signature 数字签名；trapdoor function 陷门函数；discrete log 离散对数；elliptic curve 椭圆曲线；pairing 配对；Sigma protocol Sigma 协议；zero-knowledge 零知识；authenticated key exchange 认证密钥交换；threshold cryptography 门限密码学；secure multi-party computation 安全多方计算；random oracle 随机预言机；reduction 归约；oracle 预言机。
8. 正文中的 `#` 写成 `\\#`。只输出 Typst 正文，语法必须有效、可直接编译。'''

def build_prompt(ch, title, start, end, text):
    return f'''章节：{ch}《{title}》（原书第 {start}–{end} 页）。请翻译以下原文，输出 Typst 正文片段：\n\n<<<原文开始>>>\n{text}\n<<<原文结束>>>'''

def call_api(prompt, retries=4):
    url = P['baseUrl'].rstrip('/') + '/chat/completions'
    headers = {'Authorization': 'Bearer ' + P['apiKey'], 'Content-Type': 'application/json'}
    data = {
        'model': MODEL,
        'messages': [{'role': 'system', 'content': SYSTEM}, {'role': 'user', 'content': prompt}],
        'max_tokens': 14000,
        'temperature': 0.15,
    }
    last = None
    for a in range(retries):
        try:
            r = requests.post(url, headers=headers, json=data, proxies=PROXIES, timeout=240)
            if r.status_code != 200:
                last = f'HTTP {r.status_code}: {r.text[:300]}'
                time.sleep(2 + a*2); continue
            j = r.json()
            if 'choices' not in j:
                last = str(j)[:300]; time.sleep(2 + a*2); continue
            c = j['choices'][0]['message'].get('content') or ''
            c = c.strip()
            if c.startswith('```'):
                c = re.sub(r'^```[a-zA-Z]*\s*', '', c)
                c = re.sub(r'\s*```$', '', c).strip()
            if len(c) < 200:
                last = f'too short ({len(c)}): {c[:100]}'
                time.sleep(2 + a*2); continue
            return c, j.get('usage', {})
        except Exception as e:
            last = repr(e)[:300]; time.sleep(2 + a*2)
    raise RuntimeError('API failed: ' + str(last))

def chunks_for(start, end, size):
    out = []
    p = start
    while p <= end:
        q = min(end, p + size - 1)
        out.append((p, q)); p = q + 1
    return out

def run_chunk(ch, title, pages, pages_map, p, q, force=False):
    d = os.path.join(OUT, ch); os.makedirs(d, exist_ok=True)
    fn = os.path.join(d, f'p{p:04d}-{q:04d}.typ')
    if os.path.exists(fn) and not force and os.path.getsize(fn) > 300:
        return fn, 'cached'
    text = []
    for n in range(p, q+1):
        text.append(pages_map.get(str(n), ''))
    src = '\n\n'.join(text)
    prompt = build_prompt(ch, title, p, q, src)
    c, usage = call_api(prompt)
    open(fn, 'w', encoding='utf-8').write(c.strip() + '\n')
    return fn, f'{len(c)} chars'

def main():
    pages = json.load(open(os.path.join(EX, 'pages.json'), encoding='utf-8'))
    args = sys.argv[1:]
    force = '--force' in args
    only = [a for a in args if not a.startswith('--')]
    tasks = [t for t in TASKS if not only or t[0] in only]
    jobs = []
    for ch, a, b, title in tasks:
        for p, q in chunks_for(a, b, PAGE_CHUNK):
            jobs.append((ch, title, p, q))
    print('jobs', len(jobs), 'workers', 14, flush=True)
    with ThreadPoolExecutor(max_workers=14) as ex:
        futs = {ex.submit(run_chunk, ch, title, None, pages, p, q, force): (ch, p, q) for ch, title, p, q in jobs}
        ok = 0
        for fut in as_completed(futs):
            ch, p, q = futs[fut]
            try:
                fn, msg = fut.result(); ok += 1
                print(f'[{ok}/{len(jobs)}] {ch} p{p}-{q}: {msg}', flush=True)
            except Exception as e:
                print(f'[FAIL] {ch} p{p}-{q}: {e}', flush=True)

if __name__ == '__main__':
    main()
