# -*- coding: utf-8 -*-
"""调用 hc 网关（auto）并行翻译切分后的单元，校验占位符与结构。"""
import os, re, json, sys, time, argparse, urllib.request, threading, random
from concurrent.futures import ThreadPoolExecutor, as_completed

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
UNITS_DIR = os.path.join(ROOT, "work", "typst", "underactuated", "units")
PREPARED_DIR = os.path.join(ROOT, "work", "typst", "underactuated", "prepared")
CHUNKS_DIR = os.path.join(ROOT, "work", "typst", "underactuated", "chunks")
TRANS_DIR = os.path.join(ROOT, "work", "typst", "underactuated", "translated")
LOGS_DIR = os.path.join(ROOT, "work", "typst", "underactuated", "logs")
for d in (CHUNKS_DIR, TRANS_DIR, LOGS_DIR):
    os.makedirs(d, exist_ok=True)

BASE = "https://api.hcnsec.cn/v1/chat/completions"
KEY = "sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH"
MODEL = "auto"

SYSTEM = """你是机器人学与控制理论教材的专业译者，正在把 Russ Tedrake 的《Underactuated Robotics: Algorithms for Walking, Running, Swimming, Flying, and Manipulation》译成自然、准确、流畅的简体中文。

【输出格式】输入包含若干翻译单元，格式为：
<<<U0>>>
文本
<<<END>>>
<<<U1>>>
文本
<<<END>>>
你必须严格按相同顺序输出全部单元，保留每个 `<<<U#>>>` 与 `<<<END>>>` 标记（编号不得改动），只输出译文，不要解释、不要代码围栏、不要增删单元。

【翻译要求】
1. 完整、准确地翻译每一句，不增删、不概括、不合并单元；保持教材口吻，用自然的中文，避免翻译腔。
2. 原文的 Markdown 格式要保留：**加粗**、*斜体*、`代码`、[链接文字](占位符)；不要改变链接的方括号/圆括号结构。
3. 数学公式已替换为占位符 ⟦M#⟧，图片为 ⟦I#⟧，行内代码为 ⟦K#⟧，链接 URL 为 ⟦U#⟧，文献引用为 ⟦C#⟧。必须原样保留每个占位符（含 ⟦ ⟧ 和编号），不得翻译、改写、增删、拆分或改变顺序。
4. 保持原文中的专有名词、软件名、函数/方法名、课程代号与缩写：Drake、Python、NumPy、Julia、Colab、Jupyter、LQR、HJB、RRT、PRM、iLQR、DDP、MPC、ZMP、LCP、GCS、SOS、SDP、SLIP、Acrobot、Pendubot、Cart-Pole、Rimless Wheel、Compass Gait 等；必要时在首次出现处以“中文（English，ABBR）”形式括注。
5. 中文术语统一使用：
underactuated 欠驱动；fully actuated 全驱动；underactuation 欠驱动；dynamics 动力学；equation of motion 运动方程；generalized coordinates 广义坐标；state 状态；control 控制；feedback 反馈；controller 控制器；policy 策略；trajectory 轨迹；trajectory optimization 轨迹优化；cost 代价；cost-to-go 代价函数；value function 价值函数；dynamic programming 动态规划；Bellman equation 贝尔曼方程；value iteration 价值迭代；policy iteration 策略迭代；LQR 线性二次型调节器（LQR）；Riccati equation 黎卡提方程；Lyapunov 李雅普诺夫；stable 稳定；asymptotically stable 渐近稳定；region of attraction 吸引域；invariant set 不变集；sum-of-squares 平方和（SOS）；semidefinite program 半正定规划（SDP）；convex 凸；constraint 约束；objective 目标函数；collocation 配点法；direct transcription 直接转录；shooting method 打靶法；model predictive control 模型预测控制（MPC）；differential dynamic programming 微分动态规划（DDP）；iterative LQR 迭代 LQR（iLQR）；feedback linearization 反馈线性化；partial feedback linearization 部分反馈线性化（PFL）；controllability 可控性；stabilizability 可镇定性；observability 可观测性；linearization 线性化；equilibrium 平衡点；fixed point 不动点；limit cycle 极限环；hybrid system 混合系统；guard 守卫；reset map 重置映射；impact 碰撞；contact 接触；friction 摩擦；stochastic 随机；robust control 鲁棒控制；uncertainty 不确定性；disturbance 扰动；probability distribution 概率分布；Gaussian 高斯；Kalman filter 卡尔曼滤波；extended Kalman filter 扩展卡尔曼滤波；belief 信念；state estimation 状态估计；system identification 系统辨识；least squares 最小二乘；motion planning 运动规划；sampling-based planning 基于采样的规划；probabilistic roadmap 概率路图（PRM）；rapidly-exploring random tree 快速扩展随机树（RRT）；completeness 完备性；collision-free 无碰撞；configuration space 构型空间；manipulator 机械臂；manipulation 操作；quadrotor 四旋翼；pendulum 摆；cart-pole 小车-摆；acrobot 体操机器人（Acrobot）；rimless wheel 无轮缘轮；compass gait 罗盘步态；SLIP 弹簧负载倒立摆（SLIP）；zero moment point 零力矩点（ZMP）；centroidal dynamics 质心动力学；linear complementarity problem 线性互补问题（LCP）；notebook 笔记本；exercise 习题；example 例；theorem 定理；definition 定义；proof 证明；section 节；figure 图；equation 方程。
6. 保持中文标点；原文中的数字、编号、年份、公式引用编号（如 (1.2)）保持不变。
7. 英文缩写与专有名词可保留；除技术名词、代码、公式占位符外不要保留整句英文。"""


def load_chapter(cid):
    units = json.load(open(os.path.join(UNITS_DIR, cid + ".json"), encoding="utf-8"))
    prep = json.load(open(os.path.join(PREPARED_DIR, cid + ".json"), encoding="utf-8"))
    return units, prep


def make_chunks(cid, unit_list, target_chars=2400, max_units=28):
    chunks = []
    cur = []
    size = 0
    for u in unit_list:
        L = len(u["text"])
        if cur and (size + L > target_chars or len(cur) >= max_units):
            chunks.append(cur); cur = []; size = 0
        cur.append(u); size += L
    if cur:
        chunks.append(cur)
    path = os.path.join(CHUNKS_DIR, cid + ".json")
    json.dump([[u["id"] for u in ch] for ch in chunks], open(path, "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)
    return chunks


def placeholder_multiset(s):
    return sorted(re.findall(r"⟦[A-Z]\d+⟧", s))


def has_cjk(s):
    return bool(re.search(r"[\u4e00-\u9fff]", s))


def clean_cjk(s):
    # 仅用于统计
    return len(re.findall(r"[\u4e00-\u9fff]", s))


def call_api(model, user_prompt, max_tokens=9000, temperature=0.2, timeout=180):
    body = {
        "model": model,
        "reasoning_effort": "low",
        "temperature": temperature,
        "max_tokens": max_tokens,
        "messages": [
            {"role": "system", "content": SYSTEM},
            {"role": "user", "content": user_prompt},
        ],
    }
    req = urllib.request.Request(BASE, data=json.dumps(body).encode("utf-8"), headers={
        "Content-Type": "application/json",
        "Authorization": "Bearer " + KEY,
    })
    with urllib.request.urlopen(req, timeout=timeout) as r:
        d = json.load(r)
    c = d["choices"][0]["message"].get("content") or ""
    return c


def parse_units(content, n):
    # 去掉可能的代码围栏
    c = content.strip()
    c = re.sub(r"^```[a-zA-Z]*\s*\n", "", c)
    c = re.sub(r"\n```\s*$", "", c)
    # 标准化标记
    pat = re.compile(r"<<<\s*U\s*(\d+)\s*>>>\s*(.*?)\s*<<<\s*END\s*>>>", re.S)
    found = {}
    for m in pat.finditer(c):
        idx = int(m.group(1))
        if idx not in found:
            found[idx] = m.group(2).strip()
    if len(found) != n:
        # 尝试宽松回退：按 <<<END>>> 分割
        parts = re.split(r"<<<\s*END\s*>>>", c)
        nums = [int(x) for x in re.findall(r"<<<\s*U\s*(\d+)\s*>>>", c)]
        if len(nums) == n and len(parts) >= n:
            found = {}
            for i, idx in enumerate(nums):
                seg = parts[i]
                seg = re.sub(r"^.*?<<<\s*U\s*\d+\s*>>>", "", seg, flags=re.S).strip()
                found[idx] = seg
    return found


def validate_unit(src, dst):
    if not dst or len(dst.strip()) < 1:
        return False, "empty"
    # 占位符多重集合一致
    ps, pd = placeholder_multiset(src), placeholder_multiset(dst)
    if ps != pd:
        missing = [x for x in ps if ps.count(x) > pd.count(x)]
        extra = [x for x in pd if pd.count(x) > ps.count(x)]
        return False, f"placeholder mismatch missing={missing[:5]} extra={extra[:5]}"
    if re.search(r"\\ref\{|\\eqref\{|\\label\{", dst):
        return False, "raw ref/label"
    # 含较多英文单词时应出现中文
    words = len(re.findall(r"[A-Za-z]{3,}", re.sub(r"⟦[A-Z]\d+⟧", "", src)))
    if words >= 3 and not has_cjk(dst):
        return False, "no CJK"
    return True, ""


def translate_chunk(cid, chap_title, idx, chunk_units, model):
    out_path = os.path.join(TRANS_DIR, f"{cid}_{idx:03d}.json")
    if os.path.exists(out_path):
        try:
            old = json.load(open(out_path, encoding="utf-8"))
            if all(u["id"] in old for u in chunk_units):
                return out_path, "cached"
        except Exception:
            pass
    prompt_lines = [f"章节：{chap_title}（{cid}）", f"请翻译以下 {len(chunk_units)} 个单元，严格按原标记输出：", ""]
    for i, u in enumerate(chunk_units):
        prompt_lines.append(f"<<<U{i}>>>")
        prompt_lines.append(u["text"])
        prompt_lines.append("<<<END>>>")
    prompt = "\n".join(prompt_lines)
    last_err = ""
    for attempt in range(5):
        try:
            if attempt > 0:
                prompt2 = prompt + "\n\n注意：必须完整输出全部标记！每个 ⟦X#⟧ 占位符必须原样保留且与原文一致，不得翻译或删除。"
            else:
                prompt2 = prompt
            content = call_api(model, prompt2, max_tokens=9000, temperature=0.2 if attempt < 2 else 0.05,
                               timeout=240)
            found = parse_units(content, len(chunk_units))
            res = {}
            errs = []
            for i, u in enumerate(chunk_units):
                if i not in found:
                    errs.append(f"U{i} missing")
                    continue
                ok, msg = validate_unit(u["text"], found[i])
                if not ok:
                    errs.append(f"U{i} {msg}")
                    continue
                res[u["id"]] = found[i]
            if not errs and len(res) == len(chunk_units):
                json.dump(res, open(out_path, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
                return out_path, f"ok {len(res)}"
            last_err = "; ".join(errs[:4])
        except Exception as e:
            last_err = repr(e)
        time.sleep(2 + 2 * attempt + random.random())
    # 逐单元回退翻译
    res = {}
    for u in chunk_units:
        try:
            content = call_api(model, f"章节：{chap_title}\n请把以下单元译成中文，只输出译文，不要保留 <<< >>> 标记，保留全部 ⟦X#⟧ 占位符：\n\n" + u["text"],
                               max_tokens=4000, temperature=0.1, timeout=180)
            c = content.strip()
            c = re.sub(r"^```[a-zA-Z]*\s*\n", "", c)
            c = re.sub(r"\n```\s*$", "", c)
            c = re.sub(r"^<<<\s*U?\d+\s*>>>\s*", "", c)
            c = re.sub(r"\s*<<<\s*END\s*>>>\s*$", "", c)
            ok, msg = validate_unit(u["text"], c)
            if ok:
                res[u["id"]] = c
            else:
                last_err += f" | fallback {u['id']} {msg}"
        except Exception as e:
            last_err += f" | fallback {u['id']} {repr(e)}"
    if len(res) == len(chunk_units):
        json.dump(res, open(out_path, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
        return out_path, f"ok-fallback {len(res)}"
    return out_path, f"FAIL {last_err}"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--chapters", nargs="+", default=None)
    ap.add_argument("--workers", type=int, default=12)
    ap.add_argument("--model", default=MODEL)
    ap.add_argument("--target", type=int, default=2400)
    ap.add_argument("--max-units", type=int, default=28)
    args = ap.parse_args()

    manifest = json.load(open(os.path.join(PREPARED_DIR, "_labels.json"), encoding="utf-8")) if os.path.exists(os.path.join(PREPARED_DIR, "_labels.json")) else {}
    chapter_ids = args.chapters
    if not chapter_ids:
        chapter_ids = [x for x in json.load(open(os.path.join(ROOT, "work", "typst", "underactuated", "extracted", "_manifest.json"), encoding="utf-8"))]
        chapter_ids = [x["id"] for x in chapter_ids]
    jobs = []
    for cid in chapter_ids:
        units, prep = load_chapter(cid)
        chunks = make_chunks(cid, units, args.target, args.max_units)
        for i, ch in enumerate(chunks):
            jobs.append((cid, prep["title_en"], i, ch))
    print(f"{len(jobs)} chunks, {args.workers} workers, model={args.model}")
    done = 0; failed = []
    t0 = time.time()
    with ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = {ex.submit(translate_chunk, *job, args.model): job for job in jobs}
        for fut in as_completed(futs):
            job = futs[fut]
            try:
                path, status = fut.result()
            except Exception as e:
                path, status = "", f"EXC {repr(e)}"
            done += 1
            if "FAIL" in status or "EXC" in status:
                failed.append((job[0], job[2], status))
                print(f"[{done}/{len(jobs)}] {job[0]} #{job[2]} {status}", flush=True)
            elif done % 20 == 0:
                print(f"[{done}/{len(jobs)}] {time.time()-t0:.0f}s {job[0]} #{job[2]} {status}", flush=True)
    print(f"done {done} in {time.time()-t0:.0f}s; failed={len(failed)}")
    for f in failed[:40]:
        print("FAIL", f)


if __name__ == "__main__":
    main()
