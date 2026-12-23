// =====================================================================
// 图 3.46 —— 铑-双膦催化氢甲酰化（hydroformylation）完整催化循环机理
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_46.png（1056×914 px）
//
// 画面分区：
//   * 顶部（y<240）：催化剂预平衡 Catalyst pre-equilibrium：
//       PC1 (Rh(P∩P)(CO)2(acac)) ⇌ PC2 (Rh(P∩P)(acac)) ⇌ RS (Rh(P∩P)(H)(CO)2)
//       ⇌ TC (Rh(P∩P)(H)(CO)3，图中画为 Rh(H)(CO)4) ⇌ Dimer（双核 Rh2 桥联 CO 物种）
//   * 中部虚线 y=380 分隔；左侧竖排标题 “Catalytic cycle”；
//     中间偏右为配体缩写框（Ligand abbreviations：BiPhePhos、acac-H）；
//   * 下部（y>430）：催化循环，左半为直链（n）途径（绿色箭头），
//     右半为异构（iso）途径（灰色箭头），红色/橙色箭头为异构化（ISO）与氢化（HYD）支路；
//     涉及中间体：1, 2, 3n/3i, 4n/4i, 5n/5nCO/5i/5iCO, 6n/6i, 7n/7i。
//
// 化学结构均以单线/双线键 + 元素符号文字手工绘制，保持原图拓扑与标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布宽 20 cm，按原图比例 1056:914
#let u = 20 / 1056
#set page(width: 20cm, height: 914 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

// CeTZ 画布单位 = typed-smiles 的 1 个键长。原图键长约 15 px，
// 令画布 1 单位 = 15 px，则 P(x,y) 以「键长」为单位，SMILES 骨架天然按原图尺度生成。
#let bpx = 15
#let bd = bpx * u
// 原图像素坐标 → 画布坐标（y 轴向上）
#let P(x, y) = (x / bpx, -y / bpx)
// 线宽换算：1 px ≈ 0.537 pt
#let lw(px) = px * u * 28.346 * 1pt

// 有机分子骨架：typed-smiles（SMILES -> 规范骨架式）
// 键长 = 1 个画布单位（15 px）；fs = 原子标签字号，rot = 旋转角
#let mol(smiles, x, y, fs: 6.5pt, rot: 0deg) = {
  smiles-cetz(
    smiles,
    origin: P(x, y),
    color: false,
    font-size: fs,
    rotation: rot,
  )
}
// 以 Rh 为锚点的配合物有机配体：origin = 目标 Rh + (6.3, -24.0) px（15 px 键长标定）
#let mol-acyl-n(cx, cy) = mol("{Rh}C(=O)CC{R}", cx + 6.3, cy - 24.0, rot: 90deg)
#let mol-acyl-iso(cx, cy) = mol("{Rh}C(=O)C(C)C{R}", cx + 6.3, cy - 24.0, rot: 90deg)
#let mol-alkyl-n(cx, cy) = mol("{Rh}CC{R}", cx + 6.3, cy - 24.0, rot: 45deg)
#let mol-alkyl-iso(cx, cy) = mol("{Rh}C(C)C{R}", cx + 6.3, cy - 24.0, rot: 45deg)
#let mol-alkyl-3(cx, cy) = mol("{Rh}CCC{R}", cx + 6.3, cy - 24.0, rot: 45deg)

// ---------------------------------------------------------------------
// 调色板
// ---------------------------------------------------------------------
#let ink   = rgb("#1A1A1A") // 结构、键、黑字
#let green = rgb("#8CC63F") // 直链 n 途径（绿）
#let dgreen = rgb("#7BB342") // nHYFO 绿字
#let gray  = rgb("#B0B0B0") // 异构 iso 途径（灰）
#let dgray = rgb("#6E9E8A") // isoHYFO 灰绿字
#let orange = rgb("#F5A623") // HYD 支路（橙）
#let red   = rgb("#ED1C24") // ISO 支路（红）

// 键线宽
#let bw = 1.7

// ---------------------------------------------------------------------
// 基础绘图 helper
// ---------------------------------------------------------------------
// 居中文字
#let A(x, y, body, size: 7.5pt, fill: ink, weight: "regular", style: "normal", anchor: "center") = draw.content(
  P(x, y),
  text(size: size, fill: fill, weight: weight, style: style, body),
  anchor: anchor,
)
// 键：一条直线
#let L(x1, y1, x2, y2, w: bw, col: ink, pat: none) = {
  let st = if pat == none {
    stroke(paint: col, thickness: lw(w))
  } else {
    stroke(paint: col, thickness: lw(w), dash: pat)
  }
  draw.line(P(x1, y1), P(x2, y2), stroke: st)
}
// 双键：沿法线偏移 gap 的两条平行线
#let DL(x1, y1, x2, y2, gap: 4, w: bw, col: ink) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len * gap / 2
  let ny = dx / len * gap / 2
  draw.line(P(x1 + nx, y1 + ny), P(x2 + nx, y2 + ny), stroke: stroke(paint: col, thickness: lw(w)))
  draw.line(P(x1 - nx, y1 - ny), P(x2 - nx, y2 - ny), stroke: stroke(paint: col, thickness: lw(w)))
}
// 折线（碳链骨架）
#let chain(pts, w: bw, col: ink) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: stroke(paint: col, thickness: lw(w)))
}

// 二次曲线上的点（用于弯曲箭头）
#let qpt(p0, p1, b, t) = {
  let mx = (p0.at(0) + p1.at(0)) / 2
  let my = (p0.at(1) + p1.at(1)) / 2
  let dx = p1.at(0) - p0.at(0)
  let dy = p1.at(1) - p0.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let cx = mx - dy / len * b
  let cy = my + dx / len * b
  let x = (1 - t) * (1 - t) * p0.at(0) + 2 * (1 - t) * t * cx + t * t * p1.at(0)
  let y = (1 - t) * (1 - t) * p0.at(1) + 2 * (1 - t) * t * cy + t * t * p1.at(1)
  (x, y)
}
// 单向弯曲箭头：p0 → p1，b 为弯曲量（法向），col 颜色
#let carrow(p0, p1, b, col, w: 1.6, head: 9) = {
  let pts = ()
  for k in range(0, 11) {
    pts.push(P(..qpt(p0, p1, b, k / 10)))
  }
  draw.line(..pts, stroke: stroke(paint: col, thickness: lw(w)))
  // 箭头头部：沿末端切线方向张开两翼
  let e = qpt(p0, p1, b, 1)
  let q = qpt(p0, p1, b, 0.9)
  let dx = e.at(0) - q.at(0)
  let dy = e.at(1) - q.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let a = 0.5 // 翼张角（弧度）
  let ca = calc.cos(a)
  let sa = calc.sin(a)
  // 背向末端的两翼（旋转切向量 ±a，取反）
  let w1 = (e.at(0) - (ux * ca - uy * sa) * head, e.at(1) - (ux * sa + uy * ca) * head)
  let w2 = (e.at(0) - (ux * ca + uy * sa) * head, e.at(1) - (-ux * sa + uy * ca) * head)
  draw.line(P(..w1), P(..e), P(..w2), stroke: stroke(paint: col, thickness: lw(w)))
}
// 可逆双箭头（两条反向弯曲箭头，形状如鱼叉）
#let harpoon(p0, p1, b, col, w: 1.5) = {
  carrow(p0, p1, b, col, w: w)
  carrow(p1, p0, -b * 0.85, col, w: w)
}

// ---------------------------------------------------------------------
// 化学结构 helper
// ---------------------------------------------------------------------
// P∩P 双膦螯合配体（位于 Rh 左侧）：
//   上下两个 P 原子，左侧弧形桥连；上 P 用虚楔形、下 P 用实楔形配位到 Rh
#let pp(cx, cy) = {
  let px = cx - 21
  A(px, cy - 13, [P], size: 7.5pt)
  A(px, cy + 14, [P], size: 7.5pt)
  // 左侧弧形桥：(px-2, cy-8) → (px-2, cy+10) 向左鼓出
  let pts = ()
  for k in range(0, 9) {
    pts.push(P(..qpt((px - 2, cy - 8), (px - 2, cy + 10), 8, k / 8)))
  }
  draw.line(..pts, stroke: stroke(paint: ink, thickness: lw(bw)))
  // 上 P：虚楔形（三条短划线）指向 Rh
  for k in range(0, 3) {
    let t = k / 2
    L(px + 5, cy - 11 + 2.0 * k, cx - 8, cy - 6 + 1.4 * k, w: 1.2, pat: (lw(1.6), lw(1.6)))
  }
  // 下 P：实心楔形指向 Rh
  draw.line(
    P(px + 5, cy + 12), P(px + 5, cy + 8), P(cx - 8, cy + 2),
    close: true, fill: ink, stroke: stroke(paint: ink, thickness: lw(0.8)),
  )
}

// CO 配体（带一根键）
#let co-l(cx, cy, dy: 0) = { // 左侧“OC—”
  L(cx - 12, cy + dy, cx - 4, cy + dy * 0.15)
  A(cx - 23, cy + dy, [OC], size: 7.5pt)
}
#let co-r(cx, cy, dy: 0) = { // 右侧“—CO”
  L(cx + 3, cy + dy * 0.15, cx + 10, cy + dy)
  A(cx + 20, cy + dy, [CO], size: 7.5pt)
}
#let co-d(cx, cy) = { // 下方“CO”
  L(cx, cy + 3, cx, cy + 13)
  A(cx, cy + 22, [CO], size: 7.5pt)
}
#let h-u(cx, cy) = { // 上方“H”
  L(cx, cy - 3, cx, cy - 12)
  A(cx, cy - 21, [H], size: 7.5pt)
}

// 酰基链（Rh 上方，含 C=O）：kind = "n" 直链 / "iso" 支链
// 酰基配体（typed-smiles 绘制）
#let acyl(cx, cy, kind: "n") = {
  if kind == "n" { mol-acyl-n(cx, cy) } else { mol-acyl-iso(cx, cy) }
}

// 烷基配体（typed-smiles 绘制）：kind = "n" / "iso" / "3c"
#let alkyl(cx, cy, kind: "n") = {
  if kind == "n" { mol-alkyl-n(cx, cy) } else if kind == "iso" { mol-alkyl-iso(cx, cy) } else { mol-alkyl-3(cx, cy) }
}

// 中心铑原子
#let rh(cx, cy) = A(cx, cy, [Rh], size: 7.5pt)

// 完整 Rh(P∩P)(H)2(CO)(acyl) 型中间体（6n / 6i）
#let complex-6(cx, cy, kind: "n") = {
  pp(cx, cy)
  if kind == "n" { mol-acyl-n(cx, cy) } else { mol-acyl-iso(cx, cy) }
  L(cx + 7, cy - 4, cx + 17, cy - 6, w: 1.3)
  A(cx + 24, cy - 8, [H], size: 7.5pt)
  L(cx + 7, cy + 4, cx + 18, cy + 4, w: 1.3)
  A(cx + 25, cy + 5, [H], size: 7.5pt)
  co-d(cx, cy)
}
// Rh(P∩P)(H)2(CO)(alkyl) 型（7n / 7i）
#let complex-7(cx, cy) = {
  pp(cx, cy)
  mol-alkyl-n(cx, cy)
  L(cx + 7, cy - 4, cx + 17, cy - 6, w: 1.3)
  A(cx + 24, cy - 8, [H], size: 7.5pt)
  L(cx + 7, cy + 4, cx + 18, cy + 4, w: 1.3)
  A(cx + 25, cy + 5, [H], size: 7.5pt)
  co-d(cx, cy)
}
// Rh(P∩P)(CO)(acyl) 型（5nCO / 5iCO：多一个右侧 CO）
#let complex-5co(cx, cy, kind: "n") = {
  pp(cx, cy)
  if kind == "n" { mol-acyl-n(cx, cy) } else { mol-acyl-iso(cx, cy) }
  co-r(cx, cy)
  co-d(cx, cy)
}
// Rh(P∩P)(CO)(acyl) 型（5n / 5i：无右侧 CO）
#let complex-5(cx, cy, kind: "n") = {
  pp(cx, cy)
  if kind == "n" { mol-acyl-n(cx, cy) } else { mol-acyl-iso(cx, cy) }
  co-d(cx, cy)
}
// Rh(P∩P)(CO)(alkyl) 型（4n / 4i / 3n / 3i：含右侧 CO）
#let complex-4(cx, cy, kind: "n") = {
  pp(cx, cy)
  if kind == "n" { mol-alkyl-n(cx, cy) } else if kind == "iso" { mol-alkyl-iso(cx, cy) } else { mol-alkyl-3(cx, cy) }
  co-r(cx, cy)
  co-d(cx, cy)
}

// 苯环（Kekulé 式）：pointy = true 顶点朝上，false 左右尖角
#let ring6(cx, cy, r: 15, pointy: true, w: 1.5) = {
  let angs = if pointy { (90, 30, -30, -90, -150, 150) } else { (180, 120, 60, 0, -60, -120) }
  let vs = angs.map(a => (cx + r * calc.cos(a * 1deg), cy - r * calc.sin(a * 1deg)))
  draw.line(..vs.map(((p)) => P(..p)), close: true, stroke: stroke(paint: ink, thickness: lw(w)))
  // 交替双键：边 0-1、2-3、4-5 向环心偏移
  for i in (0, 2, 4) {
    let a = vs.at(i)
    let b = vs.at(i + 1)
    let mx = (a.at(0) + b.at(0)) / 2
    let my = (a.at(1) + b.at(1)) / 2
    let dx = mx - cx
    let dy = my - cy
    let l = calc.sqrt(dx * dx + dy * dy)
    let ox = dx / l * 3.0
    let oy = dy / l * 3.0
    let p1 = (a.at(0) + (b.at(0) - a.at(0)) * 0.16 - ox, a.at(1) + (b.at(1) - a.at(1)) * 0.16 - oy)
    let p2 = (b.at(0) - (b.at(0) - a.at(0)) * 0.16 - ox, b.at(1) - (b.at(1) - a.at(1)) * 0.16 - oy)
    draw.line(P(..p1), P(..p2), stroke: stroke(paint: ink, thickness: lw(1.3)))
  }
}

// tert-butyl 文本（t 为上标小字）
#let tbu = text(size: 7.5pt)[#text(size: 4.8pt, baseline: 0.32em)[t]Bu]
// OMe 文本
#let ome = text(size: 7.5pt)[OMe]

// BiPhePhos 配体（手绘，匹配原图：中心联苯带 2×OMe、2×tBu、2×O-P-O 螯合环 + 两个联苯二酚）
#let biphephos() = {
  // --- 中心联苯 ---
  ring6(940, 360, r: 17)
  ring6(972, 360, r: 17)
  L(952, 368, 960, 368) // 联苯键
  // 中央环上的 OMe
  L(940, 343, 940, 330)
  draw.content(P(940, 318), ome, anchor: "center")
  L(972, 343, 972, 330)
  draw.content(P(972, 318), ome, anchor: "center")
  // 中央环上的 tBu
  L(928, 369, 919, 374)
  draw.content(P(906, 376), tbu, anchor: "center")
  L(984, 369, 993, 374)
  draw.content(P(1006, 376), tbu, anchor: "center")
  // --- 左侧联苯二酚 + O-P-O ---
  ring6(876, 398, r: 16, pointy: false)
  ring6(917, 429, r: 16, pointy: false)
  L(884, 412, 903, 415) // 二酚联苯键
  // 左侧两个苯环连到 O
  L(890, 391, 897, 388)
  L(910, 414, 914, 409)
  // O-P-O 单元
  A(892, 387, [O], size: 7.5pt)
  A(910, 387, [P], size: 7.5pt)
  A(928, 387, [O], size: 7.5pt)
  L(898, 387, 904, 387, w: 1.3)
  L(916, 387, 922, 387, w: 1.3)
  // 右侧 O 连到中心环底部
  L(933, 384, 939, 379)
  // P 连到下方 O（7 元环）
  L(910, 391, 913, 403, w: 1.2, pat: (lw(1.6), lw(1.6)))
  A(914, 408, [O], size: 7.5pt)
  // --- 右侧联苯二酚 + O-P-O ---
  ring6(1026, 398, r: 16, pointy: false)
  ring6(985, 429, r: 16, pointy: false)
  L(1018, 412, 999, 415)
  L(1012, 391, 1006, 388)
  L(992, 414, 988, 409)
  A(1010, 387, [O], size: 7.5pt)
  A(992, 387, [P], size: 7.5pt)
  A(974, 387, [O], size: 7.5pt)
  L(1004, 387, 998, 387, w: 1.3)
  L(986, 387, 980, 387, w: 1.3)
  L(969, 384, 973, 379)
  L(992, 391, 989, 403, w: 1.2, pat: (lw(1.6), lw(1.6)))
  A(988, 408, [O], size: 7.5pt)
}

// =====================================================================
// 开始绘制
// =====================================================================
#context canvas(length: bd * 1cm, {
  // 白色底板固定画布边界为原图 1056×914
  draw.rect(P(0, 0), P(1056, 914), fill: white, stroke: none)

  // ===================================================================
  // 顶部：催化剂预平衡
  // ===================================================================
  A(14, 31, [Catalyst], size: 11pt, weight: "bold", anchor: "west")
  A(14, 52, [pre-equilibrium], size: 11pt, weight: "bold", anchor: "west")

  // --- PC1：Rh(acac)(CO)2 ---
  A(18, 128, [PC1], size: 7.5pt, weight: "bold")
  mol("{Rh}1OC(C)=CC(C)=O1", 55 + 20.0, 185 - 2.0, rot: 90deg)
  A(22, 165, [OC], size: 7.5pt)
  A(22, 198, [OC], size: 7.5pt)
  L(38, 168, 51, 182)
  L(38, 195, 51, 189)

  // PC1 ⇌ PC2 可逆箭头
  harpoon((132, 186), (203, 176), 6, ink, w: 1.5)
  A(145, 132, [P∩P], size: 7.5pt)
  A(176, 227, [2 CO], size: 7.5pt)

  // --- PC2：Rh(acac)(P∩P) ---
  A(222, 128, [PC2], size: 7.5pt, weight: "bold")
  mol("{Rh}1OC(C)=CC(C)=O1", 252 + 20.0, 185 - 2.0, rot: 90deg)
  pp(252, 185)

  // PC2 ⇌ RS
  harpoon((330, 184), (405, 178), 6, ink, w: 1.5)
  A(345, 128, [2 CO, H#sub[2]], size: 7.5pt)
  A(378, 227, [acac-H], size: 7.5pt)

  // --- RS：Rh(P∩P)(H)(CO)2 ---
  A(500, 128, [RS], size: 7.5pt, weight: "bold")
  rh(505, 185)
  pp(505, 185)
  h-u(505, 185)
  co-r(505, 185)
  co-d(505, 185)

  // RS ⇌ TC
  harpoon((556, 184), (650, 178), 6, ink, w: 1.5)
  A(560, 128, [2 CO], size: 7.5pt)
  A(596, 232, [P∩P], size: 7.5pt)

  // --- TC：Rh(H)(CO)4（图中画为上 H、左 2 个 OC、右/下 CO） ---
  A(730, 128, [TC], size: 7.5pt, weight: "bold")
  rh(738, 185)
  h-u(738, 185)
  A(698, 171, [OC], size: 7.5pt)
  A(698, 201, [OC], size: 7.5pt)
  L(714, 174, 728, 181)
  L(714, 198, 728, 189)
  co-r(738, 185)
  co-d(738, 185)

  // TC ⇌ Dimer
  harpoon((656, 184), (730, 178), 6, ink, w: 1.5)
  A(660, 235, [H#sub[2]], size: 7.5pt)

  // --- Dimer：Rh2(CO)6(μ-CO)2 ---
  A(874, 128, [Dimer], size: 7.5pt, weight: "bold")
  rh(856, 187)
  rh(892, 187)
  L(866, 187, 882, 187, w: 2.2)
  // 左侧 Rh 的端基 CO：左、左上、左下
  A(820, 187, [OC], size: 7.5pt)
  L(836, 187, 845, 187)
  A(832, 152, [OC], size: 7.5pt)
  L(843, 158, 850, 176)
  A(832, 222, [OC], size: 7.5pt)
  L(843, 216, 850, 198)
  // 右侧 Rh 的端基 CO：右、右上、右下
  A(928, 187, [CO], size: 7.5pt)
  L(912, 187, 903, 187)
  A(918, 152, [CO], size: 7.5pt)
  L(907, 158, 900, 176)
  A(918, 222, [CO], size: 7.5pt)
  L(907, 216, 900, 198)
  // 顶部桥联 CO
  A(874, 131, [O], size: 7.5pt)
  A(874, 154, [C], size: 7.5pt)
  DL(874, 140, 874, 146, gap: 3.5, w: 1.3)
  L(867, 158, 861, 177, w: 1.3, pat: (lw(2), lw(2)))
  L(881, 158, 887, 177, w: 1.3, pat: (lw(2), lw(2)))
  // 底部桥联 CO
  A(874, 240, [O], size: 7.5pt)
  A(874, 218, [C], size: 7.5pt)
  DL(874, 208, 874, 214, gap: 3.5, w: 1.3)
  L(867, 214, 861, 198, w: 1.3, pat: (lw(2), lw(2)))
  L(881, 214, 887, 198, w: 1.3, pat: (lw(2), lw(2)))

  // --- 竖直 CO 输入箭头（双线）与顶部弯曲 CO 逸出箭头 ---
  draw.line(P(488, 250), P(488, 585), stroke: stroke(paint: ink, thickness: lw(1.5)))
  draw.line(P(493, 250), P(493, 585), stroke: stroke(paint: ink, thickness: lw(1.5)))
  draw.line(P(482, 574), P(488, 588), P(494, 574), stroke: stroke(paint: ink, thickness: lw(1.5)))
  draw.line(P(487, 574), P(493, 588), P(499, 574), stroke: stroke(paint: ink, thickness: lw(1.5)))
  carrow((497, 256), (538, 286), -10, ink, w: 1.6)
  A(548, 293, [CO], size: 7.5pt)

  // --- 水平虚线分隔（y=380） ---
  draw.line(
    P(14, 380), P(808, 380),
    stroke: stroke(paint: ink, thickness: lw(2.0), dash: (lw(13), lw(9))),
  )

  // --- 左侧竖排标题：Catalytic cycle ---
  A(14, 426, [Catalytic], size: 11pt, weight: "bold", anchor: "west")
  A(14, 450, [cycle], size: 11pt, weight: "bold", anchor: "west")

  // ===================================================================
  // 配体缩写框（右侧）
  // ===================================================================
  draw.rect(
    P(812, 257), P(1045, 565),
    radius: 10 * u,
    fill: none,
    stroke: stroke(paint: ink, thickness: lw(1.8), dash: (lw(9), lw(7))),
  )
  A(928, 306, [Ligand abbreviations], size: 11pt, weight: "bold")
  A(818, 360, [P∩P =], size: 9pt, anchor: "west")
  // BiPhePhos 骨架（手绘）：中心联苯带 2×OMe、2×tBu、2×O-P，
  // 每个 P 再与一个联苯-2,2'-二酚形成七元 O-P-O 螯合环
  biphephos()
  A(953, 476, [BiPhePhos], size: 9pt)

  // acac-H 结构
  A(818, 512, [acac-H =], size: 9pt, anchor: "west")
  // acac-H（乙酰丙酮）：typed-smiles 绘制
  mol("CC(=O)CC(=O)C", 944, 528, fs: 7pt, rot: 90deg)

  // ===================================================================
  // 催化循环：中间体结构
  // ===================================================================
  // --- 6n ---
  complex-6(250, 543, kind: "n")
  A(188, 580, [6n], size: 7.5pt, weight: "bold")
  A(318, 561, [nHYFO], size: 7.5pt, fill: dgreen, weight: "bold")

  // --- n-aldehyde 框（绿色） ---
  draw.rect(
    P(364, 445), P(475, 528),
    radius: 8 * u,
    fill: none,
    stroke: stroke(paint: dgreen, thickness: lw(1.8)),
  )
  // n-醛：H-C(=O)-CH2-CH2-CH2-R（typed-smiles）
  mol("{H}C(=O)CCC{R}", 411, 485, fs: 7pt)
  A(420, 518, [n-aldeyhde], size: 9.5pt)

  // --- iso-aldehyde 框（灰色） ---
  draw.rect(
    P(505, 445), P(616, 528),
    radius: 8 * u,
    fill: none,
    stroke: stroke(paint: gray, thickness: lw(1.8)),
  )
  // iso-醛：H-C(=O)-CH(CH3)-CH2-R（typed-smiles）
  mol("{H}C(=O)C(C)C{R}", 553, 483, fs: 7pt)
  A(561, 518, [iso-aldeyhde], size: 9.5pt)

  // --- 6i ---
  complex-6(738, 566, kind: "iso")
  A(790, 588, [6i], size: 7.5pt, weight: "bold")
  A(658, 566, [isoHYFO], size: 7.5pt, fill: dgray, weight: "bold")

  // --- 5nCO / 5n ---
  complex-5co(78, 708, kind: "n")
  A(105, 750, [5nCO], size: 7.5pt, weight: "bold")
  complex-5(202, 704, kind: "n")
  A(186, 746, [5n], size: 7.5pt, weight: "bold")

  // --- 5iCO / 5i ---
  complex-5co(952, 712, kind: "iso")
  A(985, 748, [5iCO], size: 7.5pt, weight: "bold")
  complex-5(752, 712, kind: "iso")
  A(800, 746, [5i], size: 7.5pt, weight: "bold")

  // --- 7n ---
  complex-7(322, 706)
  A(352, 742, [7n], size: 7.5pt, weight: "bold")

  // --- 4n / 4i ---
  complex-4(245, 820, kind: "n")
  A(220, 872, [4n], size: 7.5pt, weight: "bold")
  complex-4(768, 820, kind: "iso")
  A(795, 868, [4i], size: 7.5pt, weight: "bold")

  // --- 3n / 3i ---
  complex-4(400, 822, kind: "n")
  A(428, 874, [3n], size: 7.5pt, weight: "bold")
  complex-4(588, 822, kind: "iso")
  A(588, 872, [3i], size: 7.5pt, weight: "bold")

  // --- 1：Rh(P∩P)(H)(CO) ---
  rh(492, 678)
  pp(492, 678)
  h-u(492, 678)
  co-d(492, 678)
  A(470, 714, [1], size: 8pt, weight: "bold")

  // --- 2：Rh(P∩P)(H)(CO)(η2-alkene) ---
  rh(492, 798)
  pp(492, 798)
  h-u(492, 798)
  co-d(492, 798)
  // 右侧 η2-烯烃：C=C-R（竖直双键 + 波浪键连 R，typed-smiles）
  mol("C=C!s{R}", 530, 796, fs: 7pt, rot: 90deg)
  L(497, 798, 525, 796, w: 1.3, pat: (lw(2), lw(2)))
  A(468, 840, [2], size: 7.5pt, weight: "bold")

  // --- 7i：RH(P∩P)(H)(CO)(η2-alkene) ---
  rh(662, 702)
  pp(662, 702)
  h-u(662, 702)
  co-d(662, 702)
  // 右侧 η2-烯烃：CH3-CH=CH-R（typed-smiles）
  mol("CC=C!s{R}", 712, 710, fs: 7pt, rot: 90deg)
  L(667, 703, 702, 708, w: 1.3, pat: (lw(2), lw(2)))
  A(662, 750, [7i], size: 8pt, weight: "bold")

  // ===================================================================
  // 循环中的小框与标记
  // ===================================================================
  // alkane 框（橙色）
  draw.rect(P(373, 620), P(444, 668), radius: 8 * u, fill: none, stroke: stroke(paint: orange, thickness: lw(1.8)))
  // 烷烃：CH3-CH2-CH2-R（typed-smiles）
  mol("CCC{R}", 389, 641, fs: 7pt)
  A(408, 658, [alkane], size: 7.5pt)
  A(364, 690, [HYD], size: 7.5pt, fill: orange, weight: "bold")

  // 1-alkene 框（灰）
  draw.rect(P(518, 688), P(593, 737), radius: 6 * u, fill: none, stroke: stroke(paint: gray, thickness: lw(1.6)))
  // 1-烯烃：CH2=CH-CH2-R（typed-smiles）
  mol("C=CC{R}", 547, 706, fs: 7pt)
  A(555, 724, [1-alkene], size: 8.5pt)

  // 2-alkene 框（红）
  draw.rect(P(534, 629), P(608, 677), radius: 8 * u, fill: none, stroke: stroke(paint: red, thickness: lw(1.8)))
  // 2-烯烃：CH3-CH=CH-R（波浪键连 R，typed-smiles）
  mol("CC=C!s{R}", 555, 646, fs: 7pt)
  A(571, 663, [2-alkene], size: 8.5pt)
  A(598, 707, [ISO], size: 7.5pt, fill: red, weight: "bold")

  // pathway 小标记（与原图图例一致）
  draw.rect(P(453, 538), P(465, 550), fill: none, stroke: stroke(paint: dgreen, thickness: lw(1.8)))
  draw.line(P(508, 535), P(517, 544), P(508, 553), P(499, 544), close: true,
    stroke: stroke(paint: gray, thickness: lw(1.8)))
  draw.line(P(453, 628), P(462, 634), P(462, 642), P(453, 648), P(444, 642), P(444, 634), close: true,
    stroke: stroke(paint: orange, thickness: lw(1.8)))
  draw.line(P(528, 644), P(538, 658), P(518, 658), close: true,
    stroke: stroke(paint: red, thickness: lw(1.8)))
  draw.circle(P(508, 752), radius: 10 * u,
    stroke: stroke(paint: gray, thickness: lw(1.8)))

  // ===================================================================
  // 循环中的箭头网络
  // ===================================================================
  // ---- 绿色（n 途径）----
  harpoon((282, 520), (362, 488), 10, green) // 6n ⇌ n-醛框
  harpoon((368, 512), (478, 640), -34, green) // n-醛框 ⇌ 1
  harpoon((224, 575), (206, 655), 12, green) // 6n ⇌ 5n
  A(168, 600, [H#sub[2]], size: 7.5pt)
  harpoon((100, 708), (162, 708), 6, ink) // 5nCO ⇌ 5n
  A(132, 690, [CO], size: 7.5pt)
  harpoon((208, 750), (230, 790), 8, green) // 5n ⇌ 4n
  harpoon((288, 838), (356, 848), 10, green) // 4n ⇌ 3n
  A(292, 878, [CO], size: 7.5pt)
  harpoon((425, 824), (472, 805), 8, ink) // 3n ⇌ 2
  // ---- 黑色（中心 1⇌2、2⇌3i） ----
  harpoon((477, 706), (477, 772), 6, ink, w: 1.5) // 1 ⇌ 2
  A(512, 750, [H#sub[2]], size: 7.5pt)
  harpoon((528, 814), (580, 848), 10, ink, w: 1.5) // 2 ⇌ 3i
  // ---- 灰色（iso 途径）----
  harpoon((748, 590), (756, 672), 10, gray) // 6i ⇌ 5i
  A(768, 638, [H#sub[2]], size: 7.5pt)
  harpoon((784, 712), (902, 712), 5, gray) // 5i ⇌ 5iCO
  A(880, 690, [CO], size: 7.5pt)
  harpoon((750, 740), (770, 790), 10, gray) // 5i ⇌ 4i
  harpoon((702, 846), (625, 848), 8, gray) // 4i ⇌ 3i
  A(682, 886, [CO], size: 7.5pt)
  // ---- 橙色（HYD）：1 ⇌ 7n 及 7n ⇌ 3n ----
  harpoon((338, 676), (482, 632), 62, orange) // 1 ⇌ 7n
  harpoon((340, 724), (398, 790), -22, orange) // 7n ⇌ 3n
  A(345, 758, [H#sub[2]], size: 7.5pt)
  // ---- 红色（ISO）：3i → 7i，1 ⇌ 7i（经 2-烯烃上方）----
  carrow((610, 792), (655, 742), 8, red)
  carrow((478, 638), (682, 662), -92, red)
  carrow((680, 668), (476, 646), 92, red)
})
