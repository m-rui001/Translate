// ============================================================
//  CeTZ 重绘的关键示意图（中文标注；参照原书插图）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------- 图 1.1 全球甘薯前十大生产国（2018–2022 年均，吨） ----------
#let cetz-fig1-1() = canvas({
  import draw: *
  let data = (
    ("中国内地", 49.6), ("马拉维", 6.5), ("尼日利亚", 4.1), ("坦桑尼亚", 4.0), ("安哥拉", 1.7),
    ("印度尼西亚", 1.6), ("埃塞俄比亚", 1.4), ("美国", 1.3), ("卢旺达", 1.2), ("越南", 1.1)
  )
  let W = 11.0
  let H = 4.6
  let n = data.len()
  let bw = W / n
  let ymax = 55.0
  let blue = rgb("#3b6cb0")
  // 网格与 y 轴刻度（百万，单位：万吨）
  for k in range(0, 6) {
    let y = H * k / 5
    line((0, y), (W + 0.15, y), stroke: (paint: luma(215), thickness: 0.45pt))
    content((-0.85, y), text(size: 7.5pt)[#(k * 10)])
  }
  // 柱
  for (i, d) in data.enumerate() {
    let v = d.at(1)
    let h = H * v / ymax
    let x0 = i * bw + bw * 0.22
    rect((x0, 0), (x0 + bw * 0.56, h), fill: blue, stroke: none)
    content((x0 + bw * 0.28, h + 0.26), text(size: 6.8pt, fill: luma(40))[#v])
    content((x0 + bw * 0.28, -0.42), text(size: 6.9pt, fill: luma(25))[#d.at(0)], angle: 28deg)
  }
  // 坐标轴
  line((0, 0), (W + 0.15, 0), stroke: (paint: luma(90), thickness: 0.7pt))
  line((0, 0), (0, H + 0.15), stroke: (paint: luma(90), thickness: 0.7pt))
  content((-1.15, H / 2), text(size: 8pt)[产量（百万吨）], angle: 90deg)
  content((W / 2, H + 0.95), text(size: 9pt, weight: "bold")[甘薯产量（2018–2022 年）：全球前十大生产国])
})

// ---------- 图 1.2 甘薯产量地区占比（2018–2022） ----------
#let cetz-fig1-2() = canvas({
  import draw: *
  let data = (("亚洲", 81, rgb("#3b6cb0")), ("非洲", 16, rgb("#d9873a")), ("美洲", 2, rgb("#7fa86b")), ("大洋洲", 1, rgb("#9a7fb5")))
  let cx = 0.0
  let cy = 0.0
  let R = 1.55
  let ang = 90deg
  for d in data {
    let sweep = d.at(1) / 100 * 360deg
    let n = int(calc.max(4, d.at(1) * 1.2))
    let pts = ((cx, cy),)
    for k in range(n + 1) {
      let a = ang - sweep * k / n
      pts.push((cx + R * calc.cos(a), cy + R * calc.sin(a)))
    }
    line(..pts, close: true, fill: d.at(2), stroke: (paint: white, thickness: 0.8pt))
    ang -= sweep
  }
  circle((cx, cy), radius: 0.55, fill: white, stroke: none)
  // 图例
  let lx = 2.55
  content((lx, 1.15), text(size: 8.6pt, weight: "bold")[地区占比])
  for (i, d) in data.enumerate() {
    let yy = 0.65 - i * 0.5
    rect((lx, yy - 0.1), (lx + 0.28, yy + 0.12), fill: d.at(2), stroke: none)
    content((lx + 1.05, yy), text(size: 8.2pt)[#d.at(0)　#d.at(1)%])
  }
  content((0, -2.15), text(size: 8.8pt, weight: "bold")[2018–2022 年甘薯产量的地区占比])
})

// ============================================================
//  占位：其余重绘图见后续定义
// ============================================================

// ---------- 图 4.1 分子标记技术发明时间线 ----------
#let cetz-fig4-1() = canvas({
  import draw: *
  let W = 15.0
  let y0 = 0
  let x(yr) = (yr - 1960) / (2020 - 1960) * W
  // 三代标记的底色带
  rect((0, 0.16), (W * 0.22, 0.58), fill: rgb("#dbe7f3"), stroke: none)
  rect((W * 0.24, 0.16), (W * 0.62, 0.58), fill: rgb("#e4f0dc"), stroke: none)
  rect((W * 0.64, 0.16), (W, 0.58), fill: rgb("#f6e4cf"), stroke: none)
  content((W * 0.11, 0.37), text(size: 8pt, weight: "bold", fill: rgb("#3b6cb0"))[第一代标记])
  content((W * 0.43, 0.37), text(size: 8pt, weight: "bold", fill: rgb("#4f7a3a"))[第二代标记])
  content((W * 0.82, 0.37), text(size: 8pt, weight: "bold", fill: rgb("#b0652a"))[第三代标记])
  // 时间轴与年份刻度
  line((0, y0), (W, y0), stroke: (paint: luma(60), thickness: 1.2pt))
  for yr in range(1960, 2021, step: 10) {
    line((x(yr), y0 - 0.12), (x(yr), y0 + 0.12), stroke: 0.7pt)
    content((x(yr), y0 - 0.38), text(size: 7.5pt)[#yr])
  }
  // 标记节点：三行错落排列，避免标签重叠
  let marks = (
    (1966, "同工酶", "Lewontin & Hubby", 1.42, 0.0),
    (1969, "RFLP", "Pardue & Gall", 2.20, 0.0),
    (1990, "RAPD", "Williams 等", 1.42, 0.0),
    (1994, "SSR/ISSR", "Zietkiewicz 等", 2.20, 0.0),
    (1995, "AFLP", "Vos 等", 1.42, 0.0),
    (1998, "SNP 芯片", "Pinkel 等", 2.20, 0.0),
    (2008, "GBS", "Baird 等", 1.42, -0.35),
    (2011, "GBS", "Elshire 等", 2.20, -0.35),
    (2012, "ddRADseq", "Peterson 等", 1.42, 0.35),
    (2013, "SLAF-seq", "Sun 等", 2.20, 0.35),
    (2018, "GBSpoly", "Wadl 等", 1.42, 0.0),
  )
  for m in marks {
    let yr = m.at(0); let nm = m.at(1); let ref = m.at(2); let yy = m.at(3); let dx = m.at(4)
    let px = x(yr)
    let cx = px + dx
    line((px, y0), (cx, yy - 0.30), stroke: (paint: luma(130), thickness: 0.6pt))
    circle((px, y0), radius: 0.08, fill: rgb("#b0652a"), stroke: none)
    rect((cx - 0.95, yy - 0.30), (cx + 0.95, yy + 0.32), fill: white, stroke: (paint: luma(150), thickness: 0.5pt), radius: 0.04)
    content((cx, yy + 0.12), text(size: 7.2pt, weight: "bold")[#nm])
    content((cx, yy - 0.11), text(size: 6.0pt, fill: luma(70))[#yr · #ref])
  }
})

// ---------- 图 5.2 甘薯平衡配子示意 ----------
#let cetz-fig5-2() = canvas({
  import draw: *
  let cols = (rgb("#3b6cb0"), rgb("#d9873a"))
  for g in range(15) {
    let cx = g * 0.86 + 0.45
    // 6 条同源染色体（3 条来自亲本 A，3 条来自亲本 B）
    for k in range(6) {
      let parent = if k < 3 { 0 } else { 1 }
      let x = cx - 0.30 + k * 0.12
      let is_chosen = (k == 0 or k == 1 or k == 4)
      let col = if is_chosen { cols.at(parent) } else { cols.at(parent).lighten(65%) }
      rect((x, 0), (x + 0.075, 1.35), fill: col, stroke: (paint: luma(110), thickness: 0.35pt))
    }
    // 配子中保留的 3 条用方框强调
    rect((cx - 0.34, -0.16), (cx - 0.34 + 0.25, 1.5), fill: none, stroke: (paint: rgb("#b0652a"), thickness: 0.9pt))
    rect((cx + 0.12, -0.16), (cx + 0.12 + 0.075, 1.5), fill: none, stroke: (paint: rgb("#b0652a"), thickness: 0.9pt))
    content((cx - 0.05, -0.45), text(size: 6.8pt)[#(g + 1)])
  }
  // 图例
  rect((0.2, 2.15), (0.55, 2.4), fill: cols.at(0), stroke: none)
  content((0.72, 2.27), text(size: 7.2pt)[来自亲本一的同源染色体], anchor: "west")
  rect((4.7, 2.15), (5.05, 2.4), fill: cols.at(1), stroke: none)
  content((5.22, 2.27), text(size: 7.2pt)[来自亲本二的同源染色体], anchor: "west")
  rect((9.1, 2.15), (9.45, 2.4), fill: cols.at(0).lighten(65%), stroke: none)
  content((9.62, 2.27), text(size: 7.2pt)[未进入该配子的同源染色体], anchor: "west")
  content((0.2, 2.85), text(size: 8.0pt, weight: "bold")[15 个同源群 × 3 条 = 45 条（n = 3x = 45）])
  content((15 * 0.86 / 2, -1.0), text(size: 8.8pt, weight: "bold")[平衡配子：15 个同源群各 3 条拷贝])
})

// ---------- 图 9.2 贮藏根形成与库强模型 ----------
#let cetz-fig9-2() = canvas({
  import draw: *
  let box(x, y, w, h, title, body, col, fillc) = {
    rect((x, y), (x + w, y + h), fill: fillc, stroke: (paint: col, thickness: 1.0pt), radius: 0.08)
    content((x + w / 2, y + h - 0.28), text(size: 8pt, weight: "bold", fill: col)[#title])
    content((x + w / 2, y + h / 2 - 0.16), text(size: 6.8pt, fill: luma(30))[#body])
  }
  let arrow(a, b, col: luma(70)) = line(a, b, stroke: (paint: col, thickness: 1.0pt), mark: (end: "stealth", fill: col, scale: 0.5))
  // 环境与地上部
  box(0.2, 7.55, 3.6, 1.25, [外部环境线索], [温度、水分、肥力；管理措施], rgb("#b0652a"), rgb("#f8eee2"))
  box(6.4, 7.55, 4.4, 1.25, [地上部来源信号], [蔗糖输入；光合产物分配], rgb("#4f7a3a"), rgb("#edf5e8"))
  // 两条不定根发育路径
  box(0.2, 4.55, 4.2, 1.85, [最佳土壤条件中的不定根], [发育出最佳侧根构型：\ 主根长、侧根多且密], rgb("#3b6cb0"), rgb("#e7eff8"))
  box(0.2, 1.65, 4.2, 1.85, [边际土壤条件中的不定根], [侧根构型欠佳，库强低，\ 竞争碳分配能力不足], rgb("#8a6d9c"), rgb("#f2edf6"))
  box(5.6, 4.55, 3.0, 1.85, [库强升高], [竞争同化物能力强], rgb("#3b6cb0"), rgb("#e7eff8"))
  box(5.6, 1.65, 3.0, 1.85, [库强降低], [不能成为贮藏根], rgb("#8a6d9c"), rgb("#f2edf6"))
  box(9.6, 3.3, 4.2, 2.0, [维管形成层活跃], [次生生长启动，\ 碳流向淀粉合成，\ 形成贮藏根], rgb("#4f7a3a"), rgb("#edf5e8"))
  box(9.6, 0.45, 4.2, 1.6, [木质化 / 非贮藏根], [碳流向木质素合成，\ 形成细根或铅笔根], rgb("#8a6d9c"), rgb("#f2edf6"))
  // 箭头
  arrow((2.3, 7.5), (2.3, 6.5))
  arrow((2.3, 4.5), (5.6, 5.5))
  arrow((8.65, 5.5), (9.6, 4.6))
  arrow((2.3, 1.6), (5.6, 2.55), col: rgb("#8a6d9c"))
  arrow((8.65, 2.55), (9.6, 1.5), col: rgb("#8a6d9c"))
  arrow((7.4, 7.5), (8.2, 6.45), col: rgb("#4f7a3a"))
  arrow((8.2, 6.45), (11.0, 5.35), col: rgb("#4f7a3a"))
  content((8.35, 6.85), text(size: 6.8pt, fill: rgb("#4f7a3a"))[蔗糖信号], anchor: "west")
  content((5.0, 0.55), text(size: 7.6pt, weight: "bold")[同一植株内不定根经历贮藏根形成的能力不同（库强差异）])
})

// ---------- 图 10.1 基因编辑工具示意 ----------
#let cetz-fig10-1() = canvas({
  import draw: *
  let dna(y, x0, x1) = {
    line((x0, y), (x1, y), stroke: (paint: rgb("#3b6cb0"), thickness: 1.6pt))
    line((x0, y - 0.14), (x1, y - 0.14), stroke: (paint: rgb("#7fa6d4"), thickness: 1.0pt))
    for k in range(int((x1 - x0) / 0.22)) {
      let x = x0 + k * 0.22 + 0.05
      line((x, y), (x, y - 0.14), stroke: (paint: luma(150), thickness: 0.4pt))
    }
  }
  let panel(x, y, w, h, lab, title) = {
    rect((x, y), (x + w, y + h), fill: rgb("#fbf7f1"), stroke: (paint: luma(170), thickness: 0.7pt), radius: 0.08)
    content((x + 0.22, y + h - 0.32), text(size: 8.0pt, weight: "bold", fill: rgb("#7a4a1f"))[#lab　#title], anchor: "west")
  }
  // A 大范围核酸酶
  panel(0.0, 4.6, 6.6, 3.8, "A", [大范围核酸酶])
  content((3.3, 7.35), text(size: 6.4pt)[识别位点 12—40 bp], anchor: "center")
  dna(6.35, 0.5, 6.1)
  circle((2.7, 6.78), radius: (0.55, 0.30), fill: rgb("#e9c9a5"), stroke: 0.7pt + rgb("#8a5a2a"))
  circle((3.9, 6.78), radius: (0.55, 0.30), fill: rgb("#e9c9a5"), stroke: 0.7pt + rgb("#8a5a2a"))
  content((2.7, 6.78), text(size: 6.6pt)[单体])
  content((3.9, 6.78), text(size: 6.6pt)[单体])
  line((3.25, 6.05), (3.25, 5.55), stroke: (paint: rgb("#b03a2e"), thickness: 1.0pt))
  line((3.35, 6.05), (3.35, 5.55), stroke: (paint: rgb("#b03a2e"), thickness: 1.0pt))
  content((3.3, 5.15), text(size: 6.4pt, fill: rgb("#b03a2e"))[产生黏性双链断裂（DSB）], anchor: "center")
  // B ZFN
  panel(6.9, 4.6, 6.6, 3.8, "B", [锌指核酸酶 ZFN])
  content((10.2, 7.35), text(size: 6.4pt)[3—6 个锌指重复，识别 9—18 nt], anchor: "center")
  dna(6.35, 7.3, 13.3)
  for k in range(4) {
    let x = 8.05 + k * 0.33
    rect((x, 6.52), (x + 0.28, 6.82), fill: rgb("#bcd3ee"), stroke: 0.5pt + rgb("#3b6cb0"), radius: 0.04)
  }
  rect((9.45, 6.5), (10.0, 6.84), fill: rgb("#e9c9a5"), stroke: 0.6pt + rgb("#8a5a2a"), radius: 0.04)
  content((9.72, 6.67), text(size: 5.6pt)[Fok I])
  rect((10.2, 6.5), (10.75, 6.84), fill: rgb("#e9c9a5"), stroke: 0.6pt + rgb("#8a5a2a"), radius: 0.04)
  content((10.47, 6.67), text(size: 5.6pt)[Fok I])
  for k in range(4) {
    let x = 10.9 + k * 0.33
    rect((x, 6.52), (x + 0.28, 6.82), fill: rgb("#bcd3ee"), stroke: 0.5pt + rgb("#3b6cb0"), radius: 0.04)
  }
  line((10.2, 6.1), (10.2, 5.6), stroke: (paint: rgb("#b03a2e"), thickness: 1.0pt))
  content((10.2, 5.15), text(size: 6.4pt, fill: rgb("#b03a2e"))[以二聚体形式在靶位点切割], anchor: "center")
  // C TALEN
  panel(0.0, 0.2, 6.6, 3.8, "C", [转录激活因子样效应物核酸酶 TALEN])
  content((3.3, 3.15), text(size: 6.2pt)[约 20 个 TALE 重复，每个重复含 33—34 个氨基酸], anchor: "center")
  for k in range(10) {
    let x = 1.1 + k * 0.38
    rect((x, 2.35), (x + 0.30, 2.62), fill: rgb("#c7e0c0"), stroke: 0.45pt + rgb("#4f7a3a"), radius: 0.03)
  }
  rect((4.95, 2.32), (5.55, 2.65), fill: rgb("#e9c9a5"), stroke: 0.6pt + rgb("#8a5a2a"), radius: 0.04)
  content((5.25, 2.48), text(size: 5.6pt)[Fok I])
  dna(1.85, 0.5, 6.1)
  line((3.3, 1.65), (3.3, 1.3), stroke: (paint: rgb("#b03a2e"), thickness: 1.0pt))
  content((3.3, 0.98), text(size: 6.3pt, fill: rgb("#b03a2e"))[二聚体酶，每个亚基含 DNA 结合域与 Fok I 域], anchor: "center")
  content((3.3, 0.52), text(size: 6.0pt, fill: luma(90))[RVD 第 12、13 位决定识别单个核苷酸], anchor: "center")
  // D CRISPR/Cas9
  panel(6.9, 0.2, 6.6, 3.8, "D", [CRISPR/Cas9])
  content((10.2, 3.15), text(size: 6.2pt)[Cas9 核酸内切酶由 gRNA 引导至靶位点], anchor: "center")
  dna(2.05, 7.3, 13.3)
  circle((9.3, 2.45), radius: (0.8, 0.42), fill: rgb("#d8e7f7"), stroke: (paint: rgb("#3b6cb0"), thickness: 0.8pt))
  content((9.3, 2.45), text(size: 6.8pt, weight: "bold")[Cas9])
  line((9.95, 2.6), (10.8, 2.78), stroke: (paint: rgb("#b03a2e"), thickness: 1.2pt))
  content((11.0, 2.9), text(size: 6.0pt, fill: rgb("#b03a2e"))[gRNA 5′ 端 20 nt], anchor: "west")
  rect((10.85, 2.2), (11.45, 2.44), fill: rgb("#f3d5cf"), stroke: 0.5pt + rgb("#b03a2e"))
  content((11.15, 2.32), text(size: 5.6pt)[PAM])
  line((10.3, 1.85), (10.3, 1.45), stroke: (paint: rgb("#b03a2e"), thickness: 1.0pt))
  content((10.2, 1.1), text(size: 6.3pt, fill: rgb("#b03a2e"))[Cas9 切割靶 DNA，触发 NHEJ / HDR 修复], anchor: "center")
  content((10.2, 0.55), text(size: 6.0pt, fill: luma(90))[可用于基因破坏、插入、置换、碱基编辑与表达调控], anchor: "center")
})

// ---------- 图 11.1 数字育种生态系统往返循环 ----------
#let cetz-fig11-1() = canvas({
  import draw: *
  let cx = 5.4
  let cy = 3.1
  // 中央数据库（圆柱示意）
  rect((cx - 1.15, cy - 1.05), (cx + 1.15, cy + 1.05), fill: rgb("#f3e6d4"), stroke: (paint: rgb("#7a4a1f"), thickness: 1.0pt), radius: 0.1)
  circle((cx, cy + 1.05), radius: (1.15, 0.28), fill: rgb("#e8d2b5"), stroke: (paint: rgb("#7a4a1f"), thickness: 1.0pt))
  content((cx, cy + 0.25), text(size: 8.4pt, weight: "bold", fill: rgb("#7a4a1f"))[Sweetpotatobase])
  content((cx, cy - 0.25), text(size: 7.2pt)[中央育种数据库])
  content((cx, cy - 0.66), text(size: 6.8pt, fill: luma(80))[存储 · 组合 · 分发数据])
  // 环绕节点
  let nodes = (
    (cx, 6.85, [试验设计 \ 性状本体], rgb("#b0652a")),
    (10.2, 5.55, [Field Book \ 表型采集], rgb("#3b6cb0")),
    (10.2, 3.1, [Coordinate \ 样品与基因型], rgb("#4f7a3a")),
    (10.2, 0.65, [Intercross \ 杂交记录], rgb("#8a5a2a")),
    (cx, -0.65 + 1.0, [数据分析 \ 决策与选择], rgb("#8a6d9c")),
    (0.6, 0.65, [BrAPI \ 自动传输], rgb("#b03a2e")),
    (0.6, 3.1, [条形码标签 \ 身份跟踪], rgb("#b0652a")),
    (0.6, 5.55, [标准操作程序 \ 术语标准化], rgb("#4f7a3a")),
  )
  for nd in nodes {
    let (px, py, txt, col) = nd
    rect((px - 1.15, py - 0.45), (px + 1.15, py + 0.45), fill: white, stroke: (paint: col, thickness: 1.0pt), radius: 0.08)
    content((px, py), text(size: 7.0pt, fill: col)[#txt])
  }
  // 循环箭头（顺时针）
  let arrows = (
    ((cx + 0.0, 6.4), (8.9, 5.9)),
    ((10.2, 5.1), (10.2, 3.65)),
    ((10.2, 2.65), (10.2, 1.2)),
    ((8.9, 0.55), (6.62, 0.38)),
    ((4.18, 0.38), (1.85, 0.55)),
    ((0.6, 1.2), (0.6, 2.65)),
    ((0.6, 3.65), (0.6, 5.1)),
    ((1.85, 5.75), (4.28, 6.72)),
  )
  for (a, b) in arrows {
    line(a, b, stroke: (paint: luma(90), thickness: 1.1pt), mark: (end: "stealth", fill: luma(90), scale: 0.6))
  }
  // 数据上传/下载双向标注
  content((7.35, 6.35), text(size: 6.6pt, fill: luma(80))[导出布局与性状], angle: -18deg)
  content((7.35, 0.05), text(size: 6.6pt, fill: luma(80))[上传采集数据], angle: -18deg)
  content((cx, 7.72), text(size: 8.8pt, weight: "bold")[数字育种生态系统中的往返循环（roundtripping）])
})

// ---------- 图 12.1 经典与加速育种方案 ----------
#let cetz-fig12-1() = canvas({
  import draw: *
  let stage(x, w, y, col, title, body) = {
    rect((x, y), (x + w, y + 1.15), fill: col.lighten(80%), stroke: (paint: col, thickness: 0.9pt), radius: 0.06)
    content((x + w / 2, y + 0.78), text(size: 7.0pt, weight: "bold", fill: col)[#title])
    content((x + w / 2, y + 0.32), text(size: 5.8pt, fill: luma(40))[#body])
  }
  let arrow(a, b, col: luma(80)) = line(a, b, stroke: (paint: col, thickness: 0.9pt), mark: (end: "stealth", fill: col, scale: 0.5))
  let W = 17.0
  let xs = (0.15, 2.98, 5.81, 8.64, 11.47, 14.30)
  let w = 2.6
  // 经典方案
  content((0.15, 6.75), text(size: 8.4pt, weight: "bold", fill: rgb("#3b6cb0"))[经典育种方案（约 8 年）], anchor: "west")
  let yc = 5.05
  let cl = rgb("#3b6cb0")
  stage(xs.at(0), w, yc, cl, [杂交], [多亲本杂交圃])
  stage(xs.at(1), w, yc, cl, [实生苗圃], [5—10 万株幼苗筛选])
  stage(xs.at(2), w, yc, cl, [早期试验], [少数关键性状])
  stage(xs.at(3), w, yc, cl, [高级试验], [多环境、多性状])
  stage(xs.at(4), w, yc, cl, [国家与农户试验], [约 40 个性状评价])
  stage(xs.at(5), w, yc, cl, [释放品种], [鉴定下一轮亲本])
  for i in range(5) { arrow((xs.at(i) + w, yc + 0.57), (xs.at(i + 1), yc + 0.57)) }
  for i in range(6) { content((xs.at(i) + w / 2, yc - 0.32), text(size: 6.6pt, fill: luma(90))[第 #(i + 1) 年]) }
  // 加速方案
  content((0.15, 3.85), text(size: 8.4pt, weight: "bold", fill: rgb("#4f7a3a"))[加速育种方案：融合基因组辅助选择（约 2—3 年）], anchor: "west")
  let ya = 2.2
  let cg = rgb("#4f7a3a")
  stage(xs.at(0), w, ya, cg, [杂交], [目标亲本组合])
  stage(xs.at(1), w, ya, cg, [实生苗早期基因分型], [SNP 剂量判定 \ GEBV 预测])
  stage(xs.at(3), w, ya, cg, [精选品系验证], [少量优良品系 \ 多环境试验])
  stage(xs.at(4), w, ya, cg, [释放品种], [缩短周期 \ 提高遗传增益])
  arrow((xs.at(0) + w, ya + 0.57), (xs.at(1), ya + 0.57))
  arrow((xs.at(1) + w, ya + 0.57), (xs.at(3), ya + 0.57), col: cg)
  arrow((xs.at(3) + w, ya + 0.57), (xs.at(4), ya + 0.57), col: cg)
  // 基因组选择循环框
  rect((5.81, 0.55), (14.30, 1.65), fill: rgb("#edf5e8"), stroke: (paint: cg, thickness: 0.9pt), radius: 0.08)
  content((10.05, 1.23), text(size: 7.0pt, fill: cg)[训练群体 → 基因组预测模型 → 早期选择与亲本组配 → 更新训练群体], anchor: "center")
  content((10.05, 0.87), text(size: 6.6pt, fill: luma(80))[基因组估计育种值（GEBV）贯穿各育种环节], anchor: "center")
  content((W / 2, 0.15), text(size: 6.2pt, fill: luma(90))[注：依据原图 B. Yada（2014）博士论文方案重绘并简化], anchor: "center")
})
