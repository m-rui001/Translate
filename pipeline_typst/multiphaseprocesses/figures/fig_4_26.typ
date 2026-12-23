// =====================================================================
// 图 4.26 —— 烯烃交叉复分解制不饱和酯（typed-smiles 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_26.png（852×208 px）
//
// 画面构成：
//   * 左侧：10-十一烯酸甲酯（上）与丙烯酸甲酯（下，两者以“+”相连），
//     下方注明转化率 X = 97%；
//   * 中部：双向反应箭头，上方 0.5 mol% [Ru]，下方溶剂与温度；
//     箭头上方/下方为交叉复分解产物：不饱和二酯与乙烯；
//   * 右侧：[Ru] = Grubbs–Hoveyda 二代催化剂结构式
//     （NHC 卡宾配体 + 螯合异丙氧基亚苄基 + 两个 Cl）。
//
// 有机结构式一律用 typed-smiles（SMILES → 骨架式）绘制：
//   1) 10-十一烯酸甲酯  COC(=O)(CH2)8CH=CH2
//      SMILES: COC(=O){(CH_2)_(8)}C=C
//   2) 丙烯酸甲酯        CH2=CHC(=O)OMe
//      SMILES: C=CC(=O)OC
//   3) 交叉复分解二酯    MeO2C(CH2)8CH=CHC(=O)OMe（波浪键表示 E/Z 混合）
//      SMILES: COC(=O){(CH_2)_(8)}C=C!sC(=O)OC
//   4) 乙烯              CH2=CH2
//      SMILES: C=C
//   5) NHC 配体（卡宾碳以 [C] 表示）
//      SMILES: {MesN|offset=(0.06, 0.19)}1CC{NMes|offset=(-0.06, -0.19)}[C]1
//   6) 螯合异丙氧基亚苄基-亚钌片段（Ru 作标签原子）
//      SMILES: CC(C)Oc1ccc(S(=O)(=O)N(C)C)cc1C=[Ru]
//   其余文字、箭头、配位虚线与 Cl 楔形键用 CeTZ 按原图坐标绘制。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 统一换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 18
#let u = W / 852
#set page(width: W * 1cm, height: 208 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u) // 画布单位 = 1 cm

// 调色板：白底黑线
#let ink = rgb("#000000")

// 键长/字号：原图键长约 22 px，u·22 ≈ 0.46 cm
#let mol-scale = 0.14
#let mol-font = 9pt
#let cat-scale = 0.11

// 线型与文字样式
#let bond = stroke(paint: ink, thickness: 1.05pt)
#let dash = stroke(paint: ink, thickness: 1pt, dash: (1.6pt, 1.6pt))
#let t-body(body) = text(size: 9.5pt, fill: ink, body)
#let t-mes(body) = text(font: ("Arial", "Noto Sans SC"), weight: "bold", size: 8pt, fill: ink, body)
#let atom(body) = text(font: ("Arial", "Noto Sans SC"), weight: "bold", size: 10.5pt, fill: ink, body)

// 画折线（顶点列表，像素坐标）
#let chain(pts, st: bond) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
// 用 draw.scale 包住 smiles-cetz（smiles-cetz 的 scale 参数按 5 cm 基准换算，会过大）
#let mol(s, x, y, sc: 0.26, rot: 0deg, mirror: none, fs: 9pt) = {
  let o = P(x, y)
  draw.scale(sc, origin: o)
  smiles-cetz(s, origin: o, color: false, font-size: fs, rotation: rot, mirror: mirror)
  draw.scale(1 / sc, origin: o)
}

#context canvas({
  // 铺满整页的白色底板，固定画布边界
  draw.rect(P(0, 0), P(852, 208), fill: white, stroke: none)

  // =================================================================
  // 1. 反应物（左）：10-十一烯酸甲酯 + 丙烯酸甲酯
  // =================================================================
  // MeO–C(=O)–(CH2)8–CH=CH2（mirror: vertical 使 C=O 朝上，与原图一致）
  mol("COC(=O)CCCCCCCCC=C", 61, 56, sc: 0.24, mirror: "vertical")
  draw.rect(P(66, 41), P(94, 55), fill: white, stroke: none)
  draw.content(P(80, 48), text(size: 7pt, fill: ink)[(CH#sub[2])#sub[8]], anchor: "center")
  // 转化率
  draw.content(P(52, 95), t-body[X = 97%], anchor: "center")

  // 加号
  draw.content(P(24, 110), t-body[+], anchor: "center")

  // 丙烯酸甲酯：CH2=CH–C(=O)–OCH3（mirror: vertical 使 =O 朝上、C=C 斜向下）
  mol("C=CC(=O)OC", 30, 158, sc: 0.52, rot: 16deg)

  // =================================================================
  // 2. 反应箭头与条件
  // =================================================================
  // 正向（上）与逆向（下）两条水平箭头
  chain(((172, 92), (345, 92)))
  chain(((331, 85), (345, 92), (331, 99)))
  chain(((345, 104), (172, 104)))
  chain(((186, 97), (172, 104), (186, 111)))
  draw.content(P(259, 75), t-body[0.5 mol% [Ru]], anchor: "center")
  draw.content(P(257, 142), t-body[Propylene carbonate,], anchor: "center")
  draw.content(P(257, 159), t-body[cyclohexane], anchor: "center")
  draw.content(P(263, 180), t-body[80°C], anchor: "center")

  // =================================================================
  // 3. 交叉复分解产物（中）
  // =================================================================
  // 产物 1：MeO–C(=O)–(CH2)8–CH=CH–C(=O)–OMe（波浪键 = 顺反异构混合物）
  // mirror: vertical 使两端 C=O 均朝上，与原图一致
  mol("COC(=O)CCCCCCCCC=C!sC(=O)OC", 385, 56, sc: 0.42, mirror: "vertical")
  draw.rect(P(398, 38), P(442, 52), fill: white, stroke: none)
  draw.content(P(420, 45), text(size: 7pt, fill: ink)[(CH#sub[2])#sub[8]], anchor: "center")

  // 加号与乙烯
  draw.content(P(440, 114), t-body[+], anchor: "center")
  mol("C=C", 466, 150, sc: 0.31, rot: -35deg)

  // =================================================================
  // 4. 催化剂 Grubbs–Hoveyda 二代（右）
  // =================================================================
  draw.content(P(605, 101), t-body[[Ru] =], anchor: "center")

  // ---- 催化剂结构式（按原图用线条手工绘制；NHC 的 Mes 标签 typed-smiles 支持不佳） ----
  let cat = stroke(paint: ink, thickness: 1.4pt)
  let cline(pts, st: cat) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
  let catlbl(x, y, body, size: 12.5pt) = draw.content(
    P(x, y), anchor: "center", text(font: ("Arial", "Noto Sans SC"), weight: "bold", size: size, fill: ink, body))

  // NHC 五元环：N(648,57)–CH2(671,31)–CH2(701,31)–N(712,57)–C卡宾(680,78)
  cline(((648, 57), (671, 31), (701, 31), (712, 57), (680, 78), (648, 57)))
  // Mes 标签（Mes 加粗）
  draw.content(P(646, 57), anchor: "east", text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, fill: ink)[#text(weight: "bold")[Mes]N])
  draw.content(P(719, 54), anchor: "west", text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, fill: ink)[N#text(weight: "bold")[Mes]])
  // 卡宾碳 → Ru
  cline(((680, 78), (678, 94)))
  catlbl(679, 101, [Ru])

  // Ru=CH–（苯环 2 位）
  cline(((692, 100), (710, 100)))
  cline(((692, 103.5), (710, 103.5)))
  cline(((710, 101.5), (728, 121)))

  // 苯环（平顶六边形，环心 (745,146)）
  let hex = ((712, 146), (728, 120), (762, 120), (778, 146), (762, 172), (728, 172))
  draw.line(..hex.map(p => P(p.at(0), p.at(1))), close: true, stroke: cat)
  // 苯环内三条双键
  cline(((735, 125), (755, 125)))
  cline(((719.4, 150.4), (727.4, 163.4)))
  cline(((770.6, 150.4), (762.6, 163.4)))

  // 左侧异丙氧基：O 连接苯环并配位到 Ru
  cline(((712, 146), (699, 146)))
  catlbl(690, 147, [O])
  cline(((676, 109), (687, 138)), st: stroke(paint: ink, thickness: 1.0pt, dash: (2.5pt, 2.5pt)))
  cline(((682, 152), (672, 160)))
  cline(((672, 160), (648, 168)))
  cline(((672, 160), (668, 186)))

  // 右侧磺酰胺基：–S(=O)2–N(CH3)2
  cline(((778, 146), (791, 146)))
  catlbl(799, 146, [S])
  cline(((799, 136), (799, 121)))
  cline(((802.5, 136), (802.5, 121)))
  catlbl(800, 110, [O])
  cline(((799, 156), (799, 171)))
  cline(((802.5, 156), (802.5, 171)))
  catlbl(800, 182, [O])
  cline(((807, 146), (816, 146)))
  catlbl(823, 146, [N])
  cline(((829, 141), (843, 124)))
  cline(((829, 151), (843, 168)))

  // 上方 Cl：虚楔形键指向 Ru
  cline(((683, 92), (702, 79)))
  cline(((686, 96), (703, 83)))
  catlbl(717, 80, [Cl])
  // 左侧 Cl：实楔形键
  draw.line(P(676, 101), P(668, 99), P(660, 107), close: true, fill: ink, stroke: none)
  catlbl(650, 111, [Cl])
})
