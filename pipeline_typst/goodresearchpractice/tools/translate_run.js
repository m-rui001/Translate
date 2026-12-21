// Batch translator using harness completion()
import fs from 'node:fs';

const DIR = 'E:/Translate/work/typst/goodresearchpractice/translated/';

const SYSTEM = `你是《非临床药理学与生物医学的良好研究实践》（Good Research Practice in Non-Clinical Pharmacology and Biomedicine，Bespalov、Michel、Steckler 编，Springer 2020）的资深中文译者，精通药理学、生物医学研究方法学、统计学与科研质量管理。请把用户给出的每个 <seg id="...">...</seg> 片段译成准确、通顺、符合中文科技图书表达习惯的简体中文。

严格遵守：
1. 输入是若干 <seg id="ID">英文原文</seg>；逐条输出对应的 <seg id="ID">中文译文</seg>，id 必须原样保留、顺序不变、不得遗漏或合并。只输出 <seg> 块，不要任何解释、不要 markdown 代码围栏。
2. 原文中的占位标记 ⟦FN1⟧、⟦FN2⟧ 等必须原样保留在对应位置，不得翻译、改写、删除或调换（它们在排版时替换为脚注）。
3. 文献引用（如 (Mendell et al. 2017; Al-Zaidy et al. 2019)、Author 2018a, b）保留拉丁字母原样，可置于中文括号或原文括号中；人名、机构名、药物名、基因名、软件名、数据库名、法规缩写（FDA、EMA、GLP、GCP、GxP、ALCOA+、FAIR、EQIPD、IMI、RQS、eLN、LIMS、EHR、CRISPR 等）保留原文，首次出现可加中文全称（若原文已给全称，则译全称并保留缩写）。
4. 术语统一：nonclinical 非临床；preclinical 临床前；reproducibility 可重复性；replication 重复（研究）；robustness 稳健性；good research practice 良好研究实践；data integrity 数据完整性；data quality 数据质量；quality standard 质量标准；quality management 质量管理；quality assurance 质量保证；quality control 质量控制；quality system 质量体系；exploratory 探索性；confirmatory 验证性；hypothesis 假设；bias 偏倚；randomization 随机化；blinding 盲法；allocation concealment 分配隐藏；baseline variability 基线变异性；positive control 阳性对照；negative control 阴性对照；sample size 样本量；statistical power 统计功效；P-value P 值；significance 显著性；null hypothesis 原假设；confidence interval 置信区间；effect size 效应量；meta-analysis 荟萃分析；systematic review 系统综述；heterogeneity 异质性；electronic lab notebook 电子实验记录本；data storage 数据存储；data sharing 数据共享；FAIR principles FAIR 原则；minimum information 最低信息；reporting guideline 报告指南；open access 开放获取；open data 开放数据；preregistration 预注册；translational research 转化研究；generalizability 可推广性；animal care and use 动物护理与使用；quality culture 质量文化；risk-based 基于风险的；governance 治理；stakeholders 利益相关方；cost of quality 质量成本；third-party audit 第三方审核；validation 验证；qualification 确认；assay 检测方法/分析方法（视语境）；protocol 方案；study design 研究设计；endpoint 终点；outlier 离群值；transparency 透明度；bias reduction 减少偏倚。
5. 忠实完整：逐句翻译，不增删、不概括、不省略；长难句可拆分但要保留全部信息与逻辑关系；标题、表头、图注、表注、要点列表均照常翻译。
6. 保持原文的简单数字、单位、符号与化学式（如 3 × 9 = 27、P < 0.05、α = 0.05、95% CI、H2O、IC50）；中文标点使用全角，英文与数字两侧按中文排版习惯留空格。若原文为纯编号、符号或无需翻译，可原样输出。
7. 表格单元格要简洁准确，不添加句号（原文有则保留）。`;

const GLOSSARY_EXTRA = {
  c01: 'ALCOA+ principles；EQIPD（欧洲临床前数据质量计划）；GxP；RQS（研究质量标准）；FMEA（失效模式与效应分析）。',
  c12: 'P-value；null hypothesis；three-valued logic；likelihood；Bayes；Neyman-Pearson；Fisher。',
};

function parseSegs(text, expected) {
  const out = {};
  const re = /<seg\s+id="([^"]+)"\s*>([\s\S]*?)<\/seg>/g;
  let m;
  while ((m = re.exec(text)) !== null) {
    out[m[1]] = m[2].trim();
  }
  return out;
}

function validate(seg, zh) {
  if (!zh || !zh.trim()) return 'empty';
  const tokSrc = (seg.src.match(/⟦FN\d+⟧/g) || []).sort().join(',');
  const tokZh = (zh.match(/⟦FN\d+⟧/g) || []).sort().join(',');
  if (tokSrc !== tokZh) return 'fn-token-mismatch';
  const hasCjk = /[\u4e00-\u9fff]/.test(zh);
  if (!hasCjk && /[A-Za-z]{4,}/.test(seg.src) && seg.src.length > 80 && (seg.kind === 'para' || seg.kind === 'abstract')) return 'no-cjk';
  const ratio = zh.length / Math.max(seg.src.length, 1);
  if (seg.src.length > 100 && ratio < 0.12) return 'too-short:' + ratio.toFixed(2);
  if (ratio > 1.6) return 'too-long:' + ratio.toFixed(2);
  return null;
}

function makeBatches(segs, maxChars = 3600, maxN = 12) {
  const batches = [];
  let cur = [], size = 0;
  for (const s of segs) {
    const extra = s.src.length + 45;
    if (cur.length && (size + extra > maxChars || cur.length >= maxN)) {
      batches.push(cur); cur = []; size = 0;
    }
    cur.push(s); size += extra;
  }
  if (cur.length) batches.push(cur);
  return batches;
}

export async function run(chList, opts = {}) {
  const tblMode = fs.existsSync(DIR + 'use_tables.flag');
  const todo = JSON.parse(fs.readFileSync(DIR + (tblMode ? 'todo_tables.json' : (opts.todoFile || 'todo.json')), 'utf8'));
  const report = [];
  for (const ch of chList) {
    const segs = todo.filter(x => x.ch === ch || x.id.startsWith(ch + '.'));
    const cacheFile = DIR + (tblMode ? 'cachetbl_' : (opts.prefix || 'cache_')) + ch + '.json';
    let cache = fs.existsSync(cacheFile) ? JSON.parse(fs.readFileSync(cacheFile, 'utf8')) : {};
    const todoSegs = segs.filter(s => !cache[s.id]);
    if (!todoSegs.length) { report.push([ch, 'cached', segs.length]); continue; }
    const sys = SYSTEM + (GLOSSARY_EXTRA[ch] ? `\n8. 本章补充术语：${GLOSSARY_EXTRA[ch]}` : '');
    const batches = makeBatches(todoSegs, opts.maxChars || 3600, opts.maxN || 12);
    let failed = [];
    const t0 = Date.now();
    const doBatch = async (batch) => {
      const user = batch.map(s => `<seg id="${s.id}">${s.src}</seg>`).join('\n');
      let res;
      try {
        res = await completion(user, { system: sys }).wait();
      } catch (e) {
        return { batch, err: String(e && e.message || e) };
      }
      const parsed = parseSegs(String(res));
      const good = [], bad = [];
      for (const s of batch) {
        const zh = parsed[s.id];
        if (zh && !validate(s, zh)) good.push([s.id, zh]);
        else bad.push(s);
      }
      return { batch, good, bad };
    };
    // concurrency pool
    const CONC = opts.conc || 8;
    let idx = 0;
    const results = [];
    const workers = Array.from({ length: CONC }, async () => {
      while (idx < batches.length) {
        const i = idx++;
        const r = await doBatch(batches[i]);
        results.push(r);
        if (r.good) for (const [id, zh] of r.good) cache[id] = zh;
        if (r.bad && r.bad.length) failed.push(...r.bad);
        if (r.err) { /* whole batch failed -> retry below */ failed.push(...batches[i]); }
      }
    });
    await Promise.all(workers);
    fs.writeFileSync(cacheFile, JSON.stringify(cache, null, 1));
    // retry failed individually (3 rounds, limited concurrency)
    let faillog = [];
    for (let round = 0; round < 3 && failed.length; round++) {
      const uniq = [...new Map(failed.map(s => [s.id, s])).values()];
      failed = [];
      let q = 0;
      const rr2 = [];
      const workers2 = Array.from({ length: 4 }, async () => {
        while (q < uniq.length) {
          const s = uniq[q++];
          const user = `<seg id="${s.id}">${s.src}</seg>`;
          try {
            const r = await completion(user, { system: sys }).wait();
            const parsed = parseSegs(String(r));
            const zh = parsed[s.id];
            if (zh && !validate(s, zh)) rr2.push({ ok: [s.id, zh] });
            else rr2.push({ bad: s, got: zh || String(r).slice(0, 160) });
          } catch (e) { rr2.push({ bad: s, err: String(e && e.message || e) }); }
        }
      });
      await Promise.all(workers2);
      for (const rr of rr2) {
        if (rr.ok) cache[rr.ok[0]] = rr.ok[1];
        else { failed.push(rr.bad); faillog.push({ id: rr.bad.id, got: rr.got, err: rr.err }); }
      }
      fs.writeFileSync(cacheFile, JSON.stringify(cache, null, 1));
    }
    const missing = failed.map(s => s.id);
    if (missing.length) fs.writeFileSync(DIR + 'faillog_' + ch + '.json', JSON.stringify(faillog, null, 1));
    report.push({ ch, total: segs.length, done: segs.filter(s => cache[s.id]).length, missing, sec: Math.round((Date.now() - t0) / 100) / 10 });
  }
  return report;
}
