// =====================================================================
// 图 3.50 —— 铑催化烯烃氢甲酰化反应中各类 Rh 配合物的组成式 + 方法精度对比
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_50.png（1015×1365 px）
//
// 画面结构（自上而下 5 行反应式 + 底部柱状图）：
//   第 1 行：RhCl(PPh3)3 的氧化加成（H2）→ RhH2Cl(PPh3)2；
//             NHC 修饰的 Cp*Rh(NHC)(CO)I 经 MeI 氧化加成 → Rh(NHC)(I)2(Ac) 型配合物；
//   第 2 行：Cp*Rh(CO) + 丙烷 C3H8 → Cp*Rh(CO)(H)(C3H7)；
//             β-二酮 Rh(COD) 配合物 + COD → Rh(β-diketonate)(COD)；
//   第 3 行：Cp*Rh(C2H4)2 与 C2H4 的平衡；2 RhCl(CO)2 → 氯桥联二聚体 [RhCl(CO)2]2；
//   第 4 行：Rh(diphosphine)(H) + H2 → RhH3(diphosphine)；
//            双膦配体 XantPhos 与 BiPhePhos 的结构式；
//   第 5 行（底部）：不同 DFT 方法对反应能垒的平均绝对偏差（MAD in kJ/mol）柱状图。
// 坐标：原图像素（左上原点、y 向下）→ P(x, y)；原子符号与键长均按原图位置摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let u = 24 / 1015
#set page(width: 24cm, height: 1365 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线宽
// ---------------------------------------------------------------------
#let c-green = rgb("#89C763") // Rh 元素符号的绿色
#let c-ink   = rgb("#1A1A1A") // 键线、普通元素符号
#let c-red   = rgb("#F0454C") // 柱顶数值
#let c-bar   = rgb("#6D6E70") // 柱体灰色
#let c-grid  = rgb("#BFBFBF") // 图表水平网格线

// 有机骨架统一用 typed-smiles 绘制（SMILES → 骨架式）。
// origin 为分子包围盒中心，s 为相对 30pt 键长的缩放（bond≈1.058·s cm）。
#let mol(o, smi, name: none, s: 0.6, font: 11pt, rot: 0deg, mirror: none, ab: none) = {
  draw.scale(s, origin: o)
  smiles-cetz(
    smi, name: name, origin: o, color: false, font-size: font, rotation: rot, mirror: mirror,
    abbreviate: ab, atom-colors: ("{Rh}": c-green),
  )
  draw.scale(1 / s, origin: o)
}

#let bond-stroke = stroke(paint: c-ink, thickness: 1.5pt)
#let arrow-stroke = stroke(paint: c-ink, thickness: 1.5pt)

// ---------------------------------------------------------------------
// 通用绘图辅助
// ---------------------------------------------------------------------

// 原子/基团文字：普通黑色，居中于 (x, y)
#let txt(x, y, body, fill: c-ink, size: 15pt) = draw.content(
  P(x, y),
  text(font: "Arial", size: size, fill: fill, body),
  anchor: "center",
)

// 带下标的基团符号（如 PPh₃、H₂、C₃H₇）：下标由 #sub 实现
#let sym(x, y, main, sb: none, size: 15pt) = {
  let body = if sb == none { text(font: "Arial", size: size, main) } else { text(font: "Arial", size: size)[#main#sub(sb)] }
  draw.content(P(x, y), body, anchor: "center")
}

// 绿色 Rh 原子符号
#let rh(x, y, size: 16pt) = txt(x, y, [Rh], fill: c-green, size: size)

// 普通键：两点间直线
#let bond(x1, y1, x2, y2, w: 1.5pt) = draw.line(P(x1, y1), P(x2, y2), stroke: stroke(paint: c-ink, thickness: w))

// 实楔形键：尖端 (x0,y0)，宽端在 (x1,y1)，半宽 half
#let wedge(x0, y0, x1, y1, half: 5.5) = {
  // 垂直于键轴的单位法向量
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len * half
  let ny = dx / len * half
  draw.line(P(x0, y0), P(x1 + nx, y1 + ny), P(x1 - nx, y1 - ny), close: true, fill: c-ink, stroke: none)
}

// 虚线楔形键（指向纸内）：尖端 (x0,y0)，宽端在 (x1,y1)，半宽 half，共 n 条短横线
#let hash-wedge(x0, y0, x1, y1, half: 6, n: 5) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  for i in range(1, n + 1) {
    let t = i / n
    let cx = x0 + dx * t
    let cy = y0 + dy * t
    let h = half * t
    draw.line(P(cx - nx * h, cy - ny * h), P(cx + nx * h, cy + ny * h), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  }
}

// 反应箭头：自 (x0,y) 到 (x1,y)，开口双线箭头
#let rxn-arrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: arrow-stroke)
  draw.line(P(x1 - 15, y - 8), P(x1, y), P(x1 - 15, y + 8), stroke: arrow-stroke)
}

// 弧线（连接两个 P 原子，表示双齿螯合配体的骨架）：圆心 (cx,cy)、半径 r、角度 a0→a1
#let arc-chem(cx, cy, r, a0, a1) = {
  draw.arc(
    P(cx + r * calc.cos(a0), cy - r * calc.sin(a0)),
    start: a0,
    stop: a1,
    radius: (r * u, r * u),
    stroke: stroke(paint: c-ink, thickness: 1.5pt),
  )
}

// ---------------------------------------------------------------------
// 第 1 行：RhCl(PPh3)3 + H2；Cp*Rh(NHC)(CO)I + MeI
// ---------------------------------------------------------------------
#let row1() = {
  // --- 左：RhCl(PPh3)3 ---
  txt(46, 116, [Cl])
  bond(68, 116, 90, 116)
  rh(104, 116)
  // 两个 PPh3 配体：右上一个虚线楔形、右下一个实楔形
  hash-wedge(122, 113, 140, 103, half: 6, n: 4)
  sym(163, 98, [PPh], sb: [3])
  wedge(124, 129, 140, 140, half: 6)
  sym(164, 139, [PPh], sb: [3])
  // “+ H2”
  sym(208, 117, [#text("+") H], sb: [2], size: 16pt)
  rxn-arrow(240, 300, 117)
  // --- 左：产物 RhH2Cl(PPh3)2 ---
  txt(382, 64, [H])
  bond(382, 76, 382, 106)
  txt(350, 117, [H])
  bond(362, 117, 370, 117)
  rh(384, 117)
  txt(385, 171, [Cl])
  bond(384, 129, 384, 158)
  hash-wedge(396, 111, 417, 101, half: 6, n: 4)
  sym(440, 97, [PPh], sb: [3])
  wedge(397, 128, 419, 140, half: 6)
  sym(441, 138, [PPh], sb: [3])

  // --- 右：Cp*Rh(NHC)(CO)I ---
  // NHC（1,3-二甲基咪唑-2-亚基）五元环：SMILES CN1C=CN(C)C1
  // 旋转 90° 使环外卡宾碳（atom-6）朝下，经该原子与 Rh 成键
  mol(P(574, 55), "{Me}N1C=CN({Me})C1", name: "nhc1", s: 0.95, font: 11pt, rot: 90deg)
  draw.line("nhc1.atom-6", P(580, 109), stroke: bond-stroke)
  rh(580, 119)
  // I（右上，虚线楔形）
  hash-wedge(594, 113, 607, 105, half: 5, n: 4)
  txt(620, 103, [I])
  // OC（左下，实楔形）
  wedge(561, 130, 548, 141, half: 5)
  txt(534, 144, [OC])
  // 右侧 “+ MeI” 与箭头
  sym(700, 112, [#text("+") MeI], size: 16pt)
  rxn-arrow(748, 820, 112)
  // 产物：Rh(NHC)2(I)2(Ac)（上下各一个 NHC，左侧 I、右侧 Ac）
  // 上方 NHC（卡宾碳朝下，rot 90°）与下方 NHC（卡宾碳朝上，rot 270°）
  mol(P(916, 55), "{Me}N1C=CN({Me})C1", name: "nhc2", s: 0.95, font: 11pt, rot: 90deg)
  draw.line("nhc2.atom-6", P(922, 109), stroke: bond-stroke)
  rh(922, 119)
  mol(P(916, 204), "{Me}N1C=CN({Me})C1", name: "nhc3", s: 0.95, font: 11pt, rot: 270deg)
  draw.line("nhc3.atom-6", P(922, 130), stroke: bond-stroke)
  txt(972, 118, [Ac])
  bond(940, 118, 956, 118)
  // 左上 I（虚线楔形）
  hash-wedge(908, 112, 897, 105, half: 4.5, n: 4)
  txt(889, 100, [I])
  // 左下 I（实楔形）
  wedge(910, 127, 899, 137, half: 4.5)
  txt(889, 138, [I])
}

// ---------------------------------------------------------------------
// 第 2 行：Cp*Rh(CO) + 丙烷；β-二酮 Rh(COD) 配合物 + COD
// ---------------------------------------------------------------------
#let row2() = {
  // --- 左：Cp*Rh(CO) ---
  // Cp*（五甲基环戊二烯基）：SMILES CC1C(C)=C(C)C(C)=C1C
  mol(P(125, 282), "CC1C(C)=C(C)C(C)=C1C", s: 0.64, font: 11pt)
  rh(125, 346)
  bond(125, 308, 125, 338)
  wedge(112, 353, 96, 372, half: 5)
  txt(80, 384, [OC])
  // “+ C3H8”
  sym(206, 318, [#text("+") C#sub[3]H#sub[8]], size: 16pt)
  rxn-arrow(248, 324, 318)
  // --- 左：Cp*Rh(CO)(H)(C3H7) ---
  mol(P(402, 282), "CC1C(C)=C(C)C(C)=C1C", s: 0.64, font: 11pt)
  rh(402, 346)
  bond(402, 308, 402, 338)
  wedge(389, 353, 372, 372, half: 5)
  txt(357, 384, [OC])
  hash-wedge(414, 340, 438, 353, half: 5, n: 4)
  txt(450, 357, [H])
  wedge(415, 355, 441, 372, half: 5)
  sym(462, 383, [C#sub[3]H#sub[7]], size: 16pt)

  // --- 右：β-二酮 Rh(COD) 配合物 ---
  // 乙酰丙酮阴离子（烯醇式）骨架：CH3–C(=O)–CH=C(CH3)–O（SMILES CC(=O)C=C(C){O}）
  // 旋转 180° 使两个 O 朝下，经 O 原子与 Rh 配位
  rh(576, 358)
  mol(P(576, 286), "CC(=O)C=C(C){O}", name: "ac1", s: 0.62, font: 12pt, rot: 180deg)
  draw.line("ac1.atom-2", P(566, 356), stroke: bond-stroke)
  draw.line("ac1.atom-6", P(586, 356), stroke: bond-stroke)
  // 两个乙烯配体（SMILES C=C）
  mol(P(546, 396), "C=C", name: "et1", s: 0.55, font: 11pt, rot: 45deg)
  mol(P(606, 396), "C=C", name: "et2", s: 0.55, font: 11pt, rot: 135deg)
  draw.line(P(574, 364), ("et1.atom-0", 0.5, "et1.atom-1"), stroke: bond-stroke)
  draw.line(P(578, 364), ("et2.atom-0", 0.5, "et2.atom-1"), stroke: bond-stroke)
  // “+ COD”
  sym(700, 300, [#text("+") COD], size: 16pt)
  rxn-arrow(760, 830, 300)
  // --- 右：Rh(β-diketonate)(COD) ---
  // 乙酰丙酮阴离子：SMILES CC(=O)C=C(C){O}（O 朝下配位）
  rh(892, 340)
  mol(P(892, 268), "CC(=O)C=C(C){O}", name: "ac2", s: 0.62, font: 12pt, rot: 180deg)
  draw.line("ac2.atom-2", P(882, 338), stroke: bond-stroke)
  draw.line("ac2.atom-6", P(902, 338), stroke: bond-stroke)
  // COD（1,5-环辛二烯）：SMILES C1=CCCC=CCC1，螯合在 Rh 下方
  // 旋转 22.5° 使 C1=C2 双键位于环的正上方、正对 Rh
  mol(P(892, 398), "C1=CCCC=CCC1", name: "cod1", s: 0.55, font: 12pt, rot: 22.5deg)
  // Rh–COD 配位键（指向顶部 C=C 的两个碳原子）
  draw.line(P(892, 346), ("cod1.atom-0", 0.5, "cod1.atom-1"), stroke: bond-stroke)
}

// ---------------------------------------------------------------------
// 第 3 行：Cp*Rh(C2H4)2 平衡；RhCl(CO)2 二聚
// ---------------------------------------------------------------------
#let row3() = {
  // --- 左：Cp*Rh(C2H4)2 ---
  mol(P(88, 438), "CC1C(C)=C(C)C(C)=C1C", s: 0.50, font: 11pt)
  rh(88, 485)
  bond(88, 458, 88, 478)
  // 两个乙烯配体（SMILES C=C）
  mol(P(52, 522), "C=C", name: "e3a", s: 0.55, font: 11pt, rot: 45deg)
  mol(P(124, 522), "C=C", name: "e3b", s: 0.55, font: 11pt, rot: 135deg)
  draw.line(P(78, 496), ("e3a.atom-0", 0.5, "e3a.atom-1"), stroke: bond-stroke)
  draw.line(P(98, 496), ("e3b.atom-0", 0.5, "e3b.atom-1"), stroke: bond-stroke)
  sym(192, 463, [#text("+") C#sub[2]H#sub[4]], size: 16pt)
  rxn-arrow(242, 314, 463)
  // --- 中：Cp*Rh(C2H4)2 ---
  mol(P(402, 438), "CC1C(C)=C(C)C(C)=C1C", s: 0.50, font: 11pt)
  rh(402, 485)
  bond(402, 458, 402, 478)
  mol(P(366, 522), "C=C", name: "e3c", s: 0.55, font: 11pt, rot: 45deg)
  mol(P(438, 522), "C=C", name: "e3d", s: 0.55, font: 11pt, rot: 135deg)
  draw.line(P(392, 496), ("e3c.atom-0", 0.5, "e3c.atom-1"), stroke: bond-stroke)
  draw.line(P(412, 496), ("e3d.atom-0", 0.5, "e3d.atom-1"), stroke: bond-stroke)

  // --- 下左：“2 RhCl(CO)2” ---
  txt(491, 486, [2], size: 16pt)
  rh(557, 491)
  txt(563, 453, [CO])
  bond(559, 466, 559, 482)
  txt(522, 519, [Cl])
  bond(546, 497, 531, 510)
  txt(573, 519, [CO])
  bond(564, 499, 569, 510)
  rxn-arrow(640, 712, 490)
  // --- 下右：二聚体 [RhCl(CO)2]2 ---
  // 两个 Rh，两个桥联 Cl（上下各一），四个端基 CO/OC（虚线楔形）
  rh(812, 492)
  rh(876, 492)
  // Rh–Rh 金属键
  bond(825, 492, 863, 492)
  txt(844, 455, [Cl])
  txt(844, 528, [Cl])
  // 上桥 Cl 的两条楔形键（自两个 Rh 向 Cl 收拢）
  wedge(822, 486, 838, 464, half: 4.5)
  wedge(866, 486, 850, 464, half: 4.5)
  // 下桥 Cl 的两条楔形键
  wedge(822, 498, 838, 519, half: 4.5)
  wedge(866, 498, 850, 519, half: 4.5)
  // 端基配体
  txt(763, 455, [OC])
  hash-wedge(804, 486, 782, 466, half: 5, n: 4)
  txt(763, 523, [OC])
  hash-wedge(804, 498, 782, 517, half: 5, n: 4)
  txt(927, 455, [CO])
  hash-wedge(884, 486, 906, 466, half: 5, n: 4)
  txt(927, 523, [CO])
  hash-wedge(884, 498, 906, 517, half: 5, n: 4)
}

// ---------------------------------------------------------------------
// 第 4 行：双膦螯合 Rh 的 H2 氧化加成；XantPhos 与 BiPhePhos 结构式
// ---------------------------------------------------------------------
#let row4() = {
  // --- 左：Rh(diphosphine)(H) ---
  txt(85, 605, [P], size: 16pt)
  txt(84, 700, [P], size: 16pt)
  rh(120, 665)
  bond(108, 652, 95, 613)
  bond(108, 674, 95, 692)
  arc-chem(99, 652, 48, 125deg, 235deg)
  txt(153, 687, [H], size: 16pt)
  bond(133, 671, 145, 681)
  sym(185, 664, [#text("+") H#sub[2]], size: 16pt)
  rxn-arrow(224, 296, 664)
  // --- 中：RhH3(diphosphine) ---
  txt(332, 637, [P], size: 16pt)
  txt(330, 700, [P], size: 16pt)
  rh(363, 671)
  bond(352, 657, 344, 646)
  bond(352, 681, 343, 692)
  arc-chem(345, 663, 46, 125deg, 235deg)
  txt(366, 625, [H], size: 16pt)
  wedge(366, 655, 366, 638, half: 5)
  txt(400, 654, [H], size: 16pt)
  bond(378, 662, 392, 657)
  txt(402, 695, [H], size: 16pt)
  bond(378, 678, 394, 690)
  txt(520, 679, [=], size: 17pt)

  // --- XantPhos：4,5-双(二苯基膦)-9,9-二甲基氧杂蒽 ---
  // SMILES：CC1(c2cccc({PPh_(2)})c2Oc2c({PPh_(2)})cccc21)C
  // 旋转 180° 使氧杂蒽的 O 朝上、C9 偕二甲基朝下（与原图一致）
  mol(P(611, 688), "CC1(c2cccc({PPh_(2)})c2Oc2c({PPh_(2)})cccc21)C", s: 0.52, font: 11pt, rot: 180deg)
  // 标注名
  txt(610, 782, [XantPhos], size: 15pt)

  // --- BiPhePhos：两个联苯单元通过亚磷酸酯（P–O）连接 ---
  // SMILES：COc1cc(C(C)(C)C)c(OP2Oc3ccccc3-c3ccccc3O2)c(-c2c(OP3Oc4ccccc4-c4ccccc4O3)c(C(C)(C)C)cc(OC)c2)c1
  // OMe 与 tBu 用 abbreviate 显示为缩写标签（与原图一致）
  mol(P(852, 670), "COc1cc(C(C)(C)C)c(OP2Oc3ccccc3-c3ccccc3O2)c(-c2c(OP3Oc4ccccc4-c4ccccc4O3)c(C(C)(C)C)cc(OC)c2)c1",
    name: "biphe", s: 0.54, font: 11pt, ab: ("OMe", "tBu"))
  // 标注名
  txt(840, 808, [BiPhePhos], size: 15pt)
}

// ---------------------------------------------------------------------
// 第 5 行：柱状图——各 DFT 方法的 MAD（kJ/mol）
//   坐标标定：y 轴基线 y=1195，数值 0 → 1195，每 1 kJ/mol 对应 3.19 px；
//             x 轴自 x=139 向右延伸；5 根柱子的中心 x 分别 176, 274, 370, 466, 563
// ---------------------------------------------------------------------
#let barchart() = {
  let ybase = 1195
  let ky(v) = ybase - v * 3.19
  // 水平网格线（20, 40, 60, 80）
  for v in (20, 40, 60, 80) {
    draw.line(P(139, ky(v)), P(1010, ky(v)), stroke: stroke(paint: c-grid, thickness: 0.9pt))
    draw.line(P(124, ky(v)), P(139, ky(v)), stroke: stroke(paint: rgb("#7A7A7A"), thickness: 1pt))
    draw.content(P(133, ky(v)), text(font: "Arial", size: 16pt)[#v], anchor: "east")
  }
  // 纵轴（带向上箭头）与横轴
  draw.line(P(139, ybase), P(139, 918), stroke: stroke(paint: rgb("#555555"), thickness: 1.4pt))
  draw.line(P(139, 930), P(131, 944), P(147, 944), close: true, fill: rgb("#555555"), stroke: none)
  draw.line(P(139, ybase), P(1012, ybase), stroke: stroke(paint: rgb("#555555"), thickness: 1.4pt))
  // 柱体：x0、x1、高度值、柱顶红色数字
  let bars = ((153, 200, 83), (250, 297, 16), (345, 392, 14), (441, 488, 9), (537, 584, 13))
  for (x0, x1, v) in bars {
    draw.rect(P(x0, ky(v)), P(x1, ybase), fill: c-bar, stroke: none)
    draw.content(P((x0 + x1) / 2, ky(v) - 20), text(font: "Arial", size: 17pt, fill: c-red)[#v], anchor: "center")
  }
  // 纵轴标题（竖排）
  draw.content(
    P(80, 1035),
    rotate(-90deg, origin: center, reflow: true)[#text(font: "Arial", size: 17pt)[MAD in kJ/mol]],
    anchor: "center",
  )
  // 柱子下方的竖排方法名
  let names = ("GFN2-xTB", "BP86-D3", "TPSS-D3", "PBE0-D3", "RI-PWPB95-D3")
  for (i, (x0, x1, v)) in bars.enumerate() {
    draw.content(
      P((x0 + x1) / 2, 1212),
      rotate(-90deg, origin: center, reflow: true)[#text(font: "Arial", size: 16pt)[#names.at(i)]],
      anchor: "north",
    )
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#context canvas({
  draw.rect(P(0, 0), P(1015, 1365), fill: white, stroke: none)
  row1()
  row2()
  row3()
  row4()
  barchart()
})
