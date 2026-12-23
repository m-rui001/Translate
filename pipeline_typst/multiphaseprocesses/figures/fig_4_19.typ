// =====================================================================
// 图 4.19 —— 1-烯烃经氢甲酰化 / 烯胺缩合 / 氢化生成线性胺的反应网络
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_19.png（900×679 px）
//
// 所有有机骨架均由 typed-smiles 生成，SMILES 与分子的对应关系：
//   * 顶端底物烯烃 R¹–CH=CH–R²（波浪键表示构型不定）：{R^(1)}C=CC!s{R^(2)}
//   * 顶端支链胺 (R³)₂N–CH₂–CH(R²)–CH₂–R¹：{R^(1)}CC({R^(2)})C{N(R^(3))_2}
//   * 左侧醛   R¹–CH₂–CH(R²)–CHO：{R^(1)}CC({R^(2)})C=O
//   * 右侧烯胺 R¹–CH₂–C(R²)=CH–N(R³)₂：{R^(1)}CC({R^(2)})=C{N(R^(3))_2}
//   * 底部 1-辛烯：CCCCCCC=C（末端双键在右）
//   * 底部吗啉：O1CCNCC1
//   * 底部线性胺 N-壬基吗啉：CCCCCCCCCN1CCOCC1
// 其余文字、箭头、条件、产率与 R 基说明按原图像素坐标用 CeTZ 摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 900 : 679，宽 18 cm
#let W = 18
#let u = W / 900
#set page(width: W * 1cm, height: 679 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1A1A1A")
#let arr = stroke(paint: c-ink, thickness: 1.2pt, join: "round", cap: "round")

// 文字：普通 / 粗体
#let T(x, y, body, bold: false, sz: 9pt) = {
  draw.content(
    P(x, y),
    text(weight: if bold { "bold" } else { "regular" }, size: sz, fill: c-ink, body),
    anchor: "center",
  )
}

// 用 SMILES 画分子：s 为键长（cm），fs 为原子标签字号
#let mol(body, x, y, s: 0.38, rot: 0deg, fs: 7pt, mirror: none, name: none, ..args) = draw.group({
  draw.scale(s, origin: P(x, y))
  smiles-cetz(body, origin: P(x, y), color: false, scale: s, font-size: fs, rotation: rot, mirror: mirror, name: name, ..args)
})

// 水平箭头（dir = 1 向右，-1 向左）
#let arrow-h(x0, x1, y, dir: 1, head: 20) = {
  let (a, b) = if dir > 0 { (x0, x1) } else { (x1, x0) }
  draw.line(P(a, y), P(b, y), stroke: arr)
  draw.line(P(b - dir * head, y - head * 0.33), P(b, y), P(b - dir * head, y + head * 0.33), stroke: arr)
}

// 竖直箭头（dir = -1 向上，1 向下）
#let arrow-v(x, y0, y1, dir: -1, head: 20) = {
  let (a, b) = if dir < 0 { (y0, y1) } else { (y1, y0) }
  draw.line(P(x, a), P(x, b), stroke: arr)
  draw.line(P(x - head * 0.33, b - dir * head), P(x, b), P(x + head * 0.33, b - dir * head), stroke: arr)
}

#context canvas({
  draw.rect((0cm, 0cm), (W * 1cm, -679 * u * 1cm), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 顶部：氢氨甲基化（烯烃 → 支链胺）
  // -------------------------------------------------------------------
  T(455, 27, bold: true, sz: 10pt)[hydroaminomethylation]
  // 底物烯烃 R¹–CH=CH–R²（R² 侧为波浪键）
  mol("{R^(1)}C=C!s{R^(2)}", 282, 146, s: 0.42, fs: 7pt)

  // 反应箭头与条件
  arrow-h(347, 571, 141, dir: 1, head: 15)
  T(452, 68, bold: true, sz: 9.5pt)[HN(R#super[3])#sub[2]]
  T(452, 97)[CO/H#sub[2]]
  T(452, 126)[[Rh]]
  T(452, 181)[-H#sub[2]O]

  // 产物支链胺 (R³)₂N–CH₂–CH(R²)–CH₂–R¹
  mol("{R^(1)}CC({R^(2)})C{N(R^(3))_2}", 650, 160, s: 0.42, fs: 7pt)

  // -------------------------------------------------------------------
  // 左侧：氢甲酰化（烯烃 → 醛）
  // -------------------------------------------------------------------
  T(86, 302, bold: true, sz: 9.5pt)[hydroformylation]
  T(237, 302)[CO/H#sub[2]]
  T(299, 302)[[Rh]]
  arrow-v(262, 233, 358, dir: -1, head: 15)
  // 醛 R¹–CH₂–CH(R²)–CHO
  mol("{R^(1)}CC({R^(2)})C=O", 272, 396, s: 0.42, fs: 7pt)

  // -------------------------------------------------------------------
  // 中部：烯胺缩合（醛 + HN(R³)₂ → 烯胺 + H₂O）
  // -------------------------------------------------------------------
  T(479, 362)[HN(R#super[3])#sub[2] / -H#sub[2]O]
  draw.line(P(346, 381), P(580, 381), stroke: arr)
  draw.line(P(356, 386), P(580, 386), stroke: arr)
  draw.line(P(580 - 24, 381 - 9), P(580, 381), P(580 - 24, 381 + 9), stroke: arr)
  T(456, 442, bold: true, sz: 10pt)[enamine condensation]
  // 烯胺 R¹–CH₂–C(R²)=CH–N(R³)₂
  mol("{R^(1)}CC({R^(2)})=C{N(R^(3))_2}", 644, 393, s: 0.42, fs: 7pt)

  // 氢化（烯胺 → 胺）：向上箭头
  arrow-v(644, 352, 237, dir: -1, head: 15)
  T(616, 295)[H#sub[2]]
  T(684, 295)[[Rh]]
  T(799, 300, bold: true, sz: 9.5pt)[hydrogenation]

  // 取代基说明
  T(781, 408)[R1: alkyl, H]
  T(781, 433)[R2: alkyl, H]
  T(769, 456)[R3: alkyl]

  // -------------------------------------------------------------------
  // 底部：1-辛烯 + 吗啉 → 线性胺（Y = 68%）
  // -------------------------------------------------------------------
  // 1-辛烯：末端双键在右
  mol("CCCCCCC=C", 95, 567, s: 0.5, fs: 8pt)
  // 加号
  T(240, 566, sz: 10pt)[+]
  // 吗啉（HN 在左、O 在右的六元环）
  mol("O1CCNCC1", 305, 566, s: 0.5, fs: 8pt, rot: -90deg, name: "morph")
  // 反应箭头与工艺条件
  arrow-h(444, 596, 562, dir: 1, head: 15)
  T(461, 522)[CO/H#sub[2]]
  T(461, 547)[[Rh]]
  T(470, 592, bold: true, sz: 8.5pt)[water/1-octene]
  T(478, 615)[p(H#sub[2]) = 30 bar]
  T(478, 636)[p(CO) = 15 bar]
  T(472, 657)[T = 130°C, 4 h]
  // 产物线性胺：正壬基链 + 吗啉环
  mol("CCCCCCCCCN1CCOCC1", 773, 574, s: 0.53, fs: 8pt, rot: 55deg, name: "amine")
  T(742, 623, bold: true, sz: 9pt)[linear Amine]
  T(750, 650)[Y=68%]
})
