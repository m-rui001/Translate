// =====================================================================
// 图 4.17 —— trans-4-辛烯氢甲酰化制正壬醛，以及配体 BIPHEPHOS 的结构
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_17.png（739×410 px）
//
// 全部有机骨架式均用 typed-smiles 由 SMILES 生成：
//   * 反应物 trans-4-辛烯：CCCC/C=C/CCC（C4=C5 反式双键）
//   * 产物  正壬醛：CCCCCCCCC=O（9 碳直链醛）
//   * 配体  BIPHEPHOS：
//       COc1cc(C(C)(C)C)c(OP2Oc3ccccc3-c3ccccc3O2)c(-c2cc(OC)cc(C(C)(C)C)c2OP2Oc3ccccc3-c3ccccc3O2)c1
//       即 6,6'-[(3,3'-二叔丁基-5,5'-二甲氧基联苯-2,2'-二基)双(氧)]
//          双(二苯并[d,f][1,3,2]二氧杂磷杂庚环)（双亚磷酸酯配体）。
// 文字、反应箭头、条件与配体名称仍按原图像素坐标用 CeTZ 摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 17
#let u = W / 739
#set page(width: W * 1cm, height: 410 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）；数字形式便于传给 smiles-cetz
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#000000")
#let t-body(body) = text(size: 11.5pt, fill: ink, body)
#let t-cat(body) = text(size: 12pt, fill: ink, body)
#let t-caption(body) = text(weight: "bold", style: "italic", size: 12pt, fill: ink, body)
#let t-name(body) = text(weight: "bold", size: 13.5pt, fill: ink, body)
// 原图键长约 27 px → 27·u ≈ 0.62 cm。typed-smiles 的 smiles-cetz 以 Canvas
// 单位（默认 1 cm）作为键长单位，故用 draw.scale 对单个分子整体缩放；
// 下方各分子按原图大小分别取 s ≈ 0.56。
#let mol-scale = 0.64
#let mol-font = 9.5pt
// 在 (x, y) 处画一个由 SMILES 生成的分子（像素坐标，s 为键长缩放）
#let mol(body, x, y, s: mol-scale, rot: 0deg, fs: mol-font, name: none, ..args) = draw.group({
  draw.scale(s, origin: P(x, y))
  smiles-cetz(body, origin: P(x, y), color: false, scale: s, font-size: fs, rotation: rot, name: name, ..args)
})

#context canvas({
  // 白色底板，固定画布范围
  draw.rect((0cm, 0cm), (W * 1cm, -410 * u * 1cm), fill: white, stroke: none)

  // =================================================================
  // 1. 上方反应式
  // =================================================================
  // ---- 反应物 trans-4-辛烯 ----
  mol("CCCC/C=C/CCC", 101, 42, s: 0.56, rot: 90deg)
  draw.content(P(106, 85), t-caption[trans-4-octene], anchor: "center")

  // ---- 反应箭头 ----
  draw.line(P(218, 45), P(458, 45), stroke: 1.2pt)
  draw.line(P(443, 37), P(458, 45), stroke: 1.2pt)
  draw.line(P(443, 53), P(458, 45), stroke: 1.2pt)

  // ---- 箭头上方：催化剂 ----
  draw.content(P(344, 19), t-cat[[Rh/Biphephos]], anchor: "center")
  // ---- 箭头下方：溶剂、组成与条件 ----
  draw.content(P(337, 63), t-body[EC/PC/NMP/dodecane], anchor: "center")
  draw.content(P(340, 86), t-body[18 / 18 / 54 / 10 wt%], anchor: "center")
  draw.content(P(341, 107), t-body[T = 125°C, 4 h], anchor: "center")

  // ---- 产物 n-nonanal ----
  mol("CCCCCCCCC=O", 610, 38)
  draw.content(P(602, 62), t-caption[n-nonanal], anchor: "center")
  draw.content(P(607, 86), t-body[X = 99%, Y = 80%], anchor: "center")

  // =================================================================
  // 2. 下方：BIPHEPHOS 配体骨架（整分子一个 SMILES）
  // =================================================================
  mol(
    "COc1cc(C(C)(C)C)c(OP2Oc3ccccc3-c3ccccc3O2)c(-c2cc(OC)cc(C(C)(C)C)c2OP2Oc3ccccc3-c3ccccc3O2)c1",
    357, 250, s: 0.56, fs: 10pt, rot: -28deg,
  )
  // ---- 底部配体名称 ----
  draw.content(P(340, 383), t-name[BIPHEPHOS], anchor: "center")
})
