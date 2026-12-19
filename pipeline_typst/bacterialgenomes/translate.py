# -*- coding: utf-8 -*-
"""Translate prepared chunks (body paragraphs, footnotes, figure captions) into Chinese Typst
using the auxiliary hcnsec model. Resume-safe: valid existing outputs are skipped."""
import argparse, concurrent.futures, json, os, re, sys, time, urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
WORK = os.path.join(ROOT, "work", "typst", "bacterialgenomes")
CHUNKS = os.path.join(WORK, "chunks")
TRANS = os.path.join(WORK, "translated")
EX = os.path.join(WORK, "extracted")

MODELS = json.load(open(r"C:/Users/hp/.pi/agent/models.json", encoding="utf-8"))
PROV = MODELS["providers"]["hcnsec"]
API = PROV["baseUrl"].rstrip("/") + "/chat/completions"
KEY = PROV["apiKey"]
MODEL = os.environ.get("BG_TRANSLATE_MODEL", "DeepSeek-V4.1-Flash")

CH_TITLES = {
    "preface": "Preface（前言）",
    "ch1": "Chapter 1: All creatures great and small（第1章 一切大小生灵）",
    "ch2": "Chapter 2: The molecules of bacteria and of life（第2章 细菌的分子与生命的分子）",
    "ch3": "Chapter 3: The genome: how much DNA?（第3章 基因组：多少 DNA？）",
    "ch4": "Chapter 4: The ebb and flow of bacterial genomes（第4章 细菌基因组的潮起潮落）",
    "ch5": "Chapter 5: Reading and organising the genome（第5章 基因组的读取与组织）",
    "afterword": "Afterword（后记）",
}

SYSTEM = r"""你是生物学与基因组学领域的资深译者，正在翻译 Aswin Sai Narain Seshasayee 的《Bacterial Genomes: Trees and Networks》（Open Book Publishers, 2025）。请把给定英文逐段完整、准确、通顺地译成简体中文，学术严谨、自然可读，避免翻译腔；不增删、不概括、不评论。

【输出格式】严格按以下格式输出，不要解释，不要代码围栏：
<<<P1>>>
第一段译文（Typst 正文）
<<<P2>>>
第二段译文
...
<<<END>>>
段落数必须与输入完全一致（共 N 段）。每段译文内部不要空行；不得合并或拆分段落。

【脚注标记】
- 原文中的 {{n}} 是脚注标记，必须在译文中原样保留在对应位置，不改数字、不删除、不移动（可紧贴标点）。

【数学与公式】
- 原文中的 ^(...) 表示上标，_(...) 表示下标。请将科学记号与公式写成 Typst 数学：行内用 $...$，例如 $10^9$、$N_e$、$K_a/K_s$、$n_A$、$sigma^S$、$sigma^D$、$delta_R$、$mu m^3$。
- 等式、比例、概率等公式必须完整保留为 Typst 数学，例如 $P = (1 - e^(-2s))/(1 - e^(-4 N_e s))$、$C_T = C_G + t C_M$、$C_("DNA,bacteria") approx 101 L_g$、$P(n_A = 0, N = 1000) = binom(1000, 0) times 0.5^0 times 0.5^1000$。
- 单独成行的公式写为独立段落 `$ ... $`（不要加 `$` 外的文字）；行内公式嵌入句子。不要使用 LaTeX 反斜杠命令；不要使用 Unicode 上下标字符（如 ⁹、ₑ、ₐ）；多字符下标用括号：`N_(e)`、`L_(R,mature)`。化学式、基因名、蛋白名保持原样（DNA、RNA、ATP、ctxA、rpoB、FNR、CRP、H-NS 等）。

【格式与术语】
- 原文中的 "Fig. 2.1"/"Figure 2.1" 译作 "图 2.1"，"Table 3.1" 译作 "表 3.1"，"Chapter 2" 译作 "第 2 章"，"Section 5.4" 译作 "5.4 节"。
- 原文以 "1. "、"2. " 开头的列表项保留编号，写成 "1. " 等；不要改成符号列表。
- 引号用中文弯引号“……”；英文书名、期刊名可保留英文。
- 术语统一（首次出现可在括号内附英文或缩写）：
细菌 bacteria；古菌 archaea；原核生物 prokaryotes；真核生物 eukaryotes；微生物 microbe；微生物组 microbiome；基因组 genome；基因 gene；基因表达 gene expression；复制 replication；转录 transcription；翻译 translation；启动子 promoter；操纵子 operon；转录因子 transcription factor；σ 因子 sigma factor；RNA 聚合酶 RNA polymerase；核糖体 ribosome；突变 mutation；水平基因转移 horizontal gene transfer；质粒 plasmid；噬菌体 bacteriophage；转座子 transposon；假基因 pseudogene；内共生体 endosymbiont；宿主 host；共生 symbiosis；选择 selection；自然选择 natural selection；遗传漂变 genetic drift；中性漂变 neutral drift；有效群体大小 effective population size（$N_e$）；适合度 fitness；适应 adaptation；抗生素 antibiotics；耐药性 resistance；致病岛 pathogenicity island；限制-修饰系统 restriction-modification system；DNA 甲基转移酶 DNA methyltransferase；DNA 超螺旋 DNA supercoiling；染色体 chromosome；复制起点 origin of replication（ori）；复制终点 terminus（ter）；复制臂 replichore；GC 含量 G+C content；最小基因组 minimal genome；C 值悖论 c-value paradox；垃圾 DNA junk DNA；自私 DNA selfish DNA；遗传密码 genetic code；转化因子 transforming principle；毒素-抗毒素系统 toxin-antitoxin system；基因家族 gene family；直系同源 ortholog；旁系同源 paralog；非同义替换 non-synonymous substitution；同义替换 synonymous substitution；$K_a/K_s$（$dN/dS$）；重组 recombination；接合 conjugation；转导 transduction；转化 transformation；菌株 strain；进化 evolution；谱系 lineage；分支 branch；系统发育树 phylogenetic tree；生命之树 tree of life；基因型 genotype；表型 phenotype；适应度代价 fitness cost；代谢可塑性 metabolic plasticity。
物种名：E. coli 大肠杆菌（E. coli）；H. influenzae 流感嗜血杆菌；M. genitalium 生殖支原体；B. subtilis 枯草芽孢杆菌；M. tuberculosis 结核分枝杆菌；M. leprae 麻风分枝杆菌；V. cholerae 霍乱弧菌；Salmonella enterica Typhimurium 鼠伤寒沙门氏菌；Streptomyces 链霉菌；Prochlorococcus 原绿球藻；Synechococcus 聚球藻；Buchnera 布赫纳氏菌；Rickettsia 立克次体；Chlamydia 衣原体；Baumannia 鲍曼氏菌；Sulcia 苏尔西亚菌；Helicobacter pylori 幽门螺杆菌；Neisseria 奈瑟菌；Streptococcus 链球菌；Staphylococcus 葡萄球菌；Burkholderia 伯克霍尔德菌；Pseudomonas 假单胞菌；Bacteroides 拟杆菌；Caulobacter 柄杆菌；Mycoplasma 支原体。
人名：Leeuwenhoek 列文虎克；Pasteur 巴斯德；Koch 科赫；Fleming 弗莱明；Avery 艾弗里；Hershey 赫尔希；Chase 蔡斯；Watson 沃森；Crick 克里克；Monod 莫诺；Jacob 雅各布；Lwoff 卢沃夫；Delbrück 德尔布吕克；Lederberg 莱德伯格；Tatum 塔特姆；Winogradsky 维诺格拉茨基；Dubos 杜博斯；Kimura 木村资生；Ohta 太田朋子；Woese 沃斯；Lynch 林奇；Koonin 库宁；Margulis 马古利斯；Doolittle 杜利特尔；Koch 科赫；Beijerinck 贝耶林克；Stent 斯滕特。
【准确性】忠实原文全部细节、限定语、数字与年份；保留原段落逻辑，不遗漏句子。只输出规定格式的译文。"""

NOTES_SYSTEM = r"""你是生物学/科学史领域的专业译者与编辑，正在翻译《Bacterial Genomes: Trees and Networks》（Open Book Publishers, 2025）的脚注与文献注释。
请逐条翻译给定脚注。学术引文（作者、书名/篇名、期刊名、卷期页、DOI/URL）保留原文英文，不要翻译专有名词或网址；但解释性文字、评注、"Ibid."（译作"同上"）、"see"（译作"参见"）等应译为简体中文。若整条只是文献引用，可保持原样或仅译引导词。
【输出格式】每条脚注单独一行，以原标记 {{n}} 开头，后接一个空格和译文；不要代码围栏、不要解释、不要合并条目、不要遗漏任何编号。保持编号与输入完全一致。"""

CAP_SYSTEM = r"""你是生物学/基因组学领域的资深译者，正在翻译《Bacterial Genomes: Trees and Networks》（Open Book Publishers, 2025）的插图与表格图注。
请把每条图注完整、准确、通顺地译成简体中文，保留 (A)(B)(C) 等分图标记、物种学名、基因名、作者名、期刊名、URL 与授权信息（文献出处可保留英文原文；解释性内容必须译成中文）。术语与正文一致（horizontal gene transfer 水平基因转移；gene gain/loss 基因获得/丢失；genome reduction 基因组缩减；population size 群体大小；selection 选择；drift 漂变；supercoiling 超螺旋；replication 复制；transcription 转录；regulation 调控；endosymbiont 内共生体；bacteriophage 噬菌体；genome sentinel 基因组哨兵；minimal genome 最小基因组；gene order conservation 基因顺序保守性；inter-replichore 复制臂间；inverted repeats 反向重复）。
【输出格式】严格按以下格式输出，不要解释，不要代码围栏：
<<<C2.1>>>
图注译文
<<<C3.1>>>
图注译文
<<<END>>>
编号与输入完全一致，不得遗漏或增加。数学记号用 Typst 数学 $...$（如 $N_e$、$sigma^S$、$sigma^D$、$rho_"GOC"$）。"""


def call_api(system, user, maxtok=16000, temperature=0.25, retries=5):
    body = {
        "model": MODEL,
        "reasoning_effort": os.environ.get("BG_REASONING", "minimal"),
        "temperature": temperature,
        "messages": [{"role": "system", "content": system}, {"role": "user", "content": user}],
        "max_tokens": maxtok,
    }
    last = None
    for attempt in range(retries):
        try:
            req = urllib.request.Request(API, data=json.dumps(body).encode("utf-8"), headers={
                "Content-Type": "application/json", "Authorization": "Bearer " + KEY})
            with urllib.request.urlopen(req, timeout=420) as r:
                d = json.load(r)
            msg = d["choices"][0]["message"]
            c = msg.get("content") or ""
            if c.strip():
                c = c.strip()
                if c.startswith("```"):
                    c = re.sub(r"^```[a-zA-Z]*\s*\n", "", c)
                    c = re.sub(r"\n```$", "", c).strip()
                return c, d.get("usage", {})
            last = f"empty content finish={d['choices'][0].get('finish_reason')}"
        except Exception as e:
            last = repr(e)
        time.sleep(4 + 4 * attempt)
    raise RuntimeError(f"API failed after {retries}: {last}")


def has_cjk(s):
    return len(re.findall(r"[\u4e00-\u9fff]", s)) >= max(2, len(s) // 40)


def parse_body(out, n):
    parts = re.split(r"<<<P(\d+)>>>", out)
    # parts: ['', '1', text, '2', text, ..., 'END'?]
    paras = {}
    for i in range(1, len(parts) - 1, 2):
        num = int(parts[i])
        txt = parts[i + 1].strip()
        txt = re.sub(r"\s*<<<END>>>\s*$", "", txt).strip()
        paras[num] = txt
    if len(paras) != n or any(not paras.get(k) for k in range(1, n + 1)):
        return None
    return [paras[k] for k in range(1, n + 1)]


def marker_multiset(s):
    return sorted(int(x) for x in re.findall(r"\{\{(\d+)\}\}", s))


def run_body(job):
    chid = job["chapter"]
    outdir = os.path.join(TRANS, "body")
    fn = os.path.join(outdir, job["id"] + ".json")
    if os.path.exists(fn):
        try:
            old = json.load(open(fn, encoding="utf-8"))
            if len(old) == len(job["paras"]) and all(has_cjk(x) for x in old):
                return job["id"], "cached"
        except Exception:
            pass
    src = job["paras"]
    n = len(src)
    prompt = (f"章节：{CH_TITLES.get(chid, chid)}。\n请翻译以下 {n} 个英文段落，严格按要求输出 <<<P1>>> … <<<P{n}>>> … <<<END>>>，"
              f"保留所有 {{{{n}}}} 脚注标记与段落数。\n\n")
    for i, p in enumerate(src, 1):
        prompt += f"<<<SRC{i}>>>\n{p}\n"
    err = ""
    for attempt in range(4):
        u = prompt + (("\n\n【上一次输出的问题】" + err + "\n请重新完整输出全部段落。") if err else "")
        try:
            out, usage = call_api(SYSTEM, u, maxtok=16000)
        except Exception as e:
            err = f"API 错误: {e}"
            continue
        ps = parse_body(out, n)
        if ps is None:
            err = f"段落标记不完整（需要 {n} 段 P1..P{n} 与 <<<END>>>）"
            continue
        # validate markers per paragraph
        bad = []
        for i, (s, t) in enumerate(zip(src, ps), 1):
            if marker_multiset(s) != marker_multiset(t):
                bad.append(f"第{i}段脚注标记不一致（原文 {marker_multiset(s)}，译文 {marker_multiset(t)}）")
            if not has_cjk(t):
                bad.append(f"第{i}段缺少中文")
        if bad:
            err = "；".join(bad[:5])
            continue
        json.dump(ps, open(fn, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
        return job["id"], f"ok {sum(len(x) for x in ps)} chars"
    return job["id"], "FAILED: " + err


def run_notes(job):
    outdir = os.path.join(TRANS, "notes")
    fn = os.path.join(outdir, job["id"] + ".json")
    src = job["text"]
    nums = [int(x) for x in re.findall(r"\{\{(\d+)\}\}", src)]
    if os.path.exists(fn):
        try:
            old = json.load(open(fn, encoding="utf-8"))
            if all(str(k) in old and old[str(k)].strip() for k in nums):
                return job["id"], "cached"
        except Exception:
            pass
    prompt = ("请逐条翻译以下脚注，输出格式：每条以 {{n}} 开头（n 与原文一致），一条一行，不要遗漏：\n\n" + src)
    err = ""
    for attempt in range(4):
        u = prompt + (("\n\n【上一次输出的问题】" + err + "\n请重新完整输出全部脚注。") if err else "")
        try:
            out, usage = call_api(NOTES_SYSTEM, u, maxtok=16000, temperature=0.15)
        except Exception as e:
            err = f"API 错误: {e}"
            continue
        chunks = re.split(r"(?m)^\s*\{\{(\d+)\}\}\s*", out)
        res = {}
        for i in range(1, len(chunks) - 1, 2):
            num = chunks[i]
            txt = chunks[i + 1].strip()
            txt = re.sub(r"\s*\n\s*(?=\S)", " ", txt) if False else txt
            res[num] = txt.replace("\n", " ").strip()
        missing = [str(x) for x in nums if not res.get(str(x))]
        if missing:
            err = "缺少或为空：" + ",".join(missing[:20]) + f"（共缺 {len(missing)} 条）"
            continue
        # keep only required nums
        res = {str(x): res[str(x)] for x in nums}
        json.dump(res, open(fn, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
        return job["id"], f"ok {len(res)} notes"
    return job["id"], "FAILED: " + err


def run_captions(job):
    outdir = os.path.join(TRANS, "captions")
    fn = os.path.join(outdir, job["id"] + ".json")
    nums = [it["num"] for it in job["items"]]
    if os.path.exists(fn):
        try:
            old = json.load(open(fn, encoding="utf-8"))
            if all(n in old and old[n].strip() for n in nums):
                return job["id"], "cached"
        except Exception:
            pass
    prompt = "请翻译以下图注（每条用指定编号输出）：\n\n"
    for it in job["items"]:
        prompt += f"<<<SRC{it['num']}>>>\n{it['text']}\n"
    err = ""
    nums_sorted = nums
    for attempt in range(4):
        u = prompt + (("\n\n【上一次输出的问题】" + err + "\n请重新完整输出全部图注。") if err else "")
        try:
            out, usage = call_api(CAP_SYSTEM, u, maxtok=16000, temperature=0.2)
        except Exception as e:
            err = f"API 错误: {e}"
            continue
        parts = re.split(r"<<<C([0-9.]+)>>>", out)
        res = {}
        for i in range(1, len(parts) - 1, 2):
            num = parts[i].strip()
            txt = parts[i + 1].strip()
            txt = re.sub(r"\s*<<<END>>>\s*$", "", txt).strip()
            res[num] = txt
        missing = [n for n in nums_sorted if not res.get(n)]
        if missing:
            err = "缺少：" + ",".join(missing)
            continue
        res = {n: res[n] for n in nums_sorted}
        json.dump(res, open(fn, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
        return job["id"], f"ok {len(res)} captions"
    return job["id"], "FAILED: " + err


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("kind", choices=["body", "notes", "captions", "all"])
    ap.add_argument("--workers", type=int, default=10)
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--ids", nargs="*")
    ap.add_argument("--only-missing", action="store_true")
    args = ap.parse_args()
    kinds = ["body", "notes", "captions"] if args.kind == "all" else [args.kind]
    tasks = []
    for kind in kinds:
        d = os.path.join(CHUNKS, kind)
        for fn in sorted(os.listdir(d)):
            if not fn.endswith(".json"):
                continue
            job = json.load(open(os.path.join(d, fn), encoding="utf-8"))
            if args.ids and job["id"] not in args.ids:
                continue
            tasks.append((kind, job))
    if args.limit:
        tasks = tasks[:args.limit]
    print(f"tasks {len(tasks)} workers {args.workers}", flush=True)
    funcs = {"body": run_body, "notes": run_notes, "captions": run_captions}
    ok = fail = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = {ex.submit(funcs[k], j): (k, j["id"]) for k, j in tasks}
        for fut in concurrent.futures.as_completed(futs):
            k, jid = futs[fut]
            try:
                jid2, msg = fut.result()
                if msg.startswith("FAILED"):
                    fail += 1
                else:
                    ok += 1
                print(f"[{ok+fail}/{len(tasks)}] {k} {jid2}: {msg}", flush=True)
            except Exception as e:
                fail += 1
                print(f"ERR {k} {jid}: {e!r}", flush=True)
    print(f"done ok={ok} fail={fail}", flush=True)


if __name__ == "__main__":
    main()
