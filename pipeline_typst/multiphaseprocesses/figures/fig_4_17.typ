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
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.29pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）；数字形式便于传给 smiles-cetz
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#000000")
#let t-body(body) = text(size: 7.29pt, fill: ink, body)
#let t-cat(body) = text(size: 7.6pt, fill: ink, body)
#let t-caption(body) = text(weight: "bold", style: "italic", size: 7.6pt, fill: ink, body)
#let t-name(body) = text(weight: "bold", size: 8.56pt, fill: ink, body)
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
  draw.content(P(602, 62), t-caption[正壬醛], anchor: "center")
  draw.content(P(607, 86), t-body[X = 99%, Y = 80%], anchor: "center")

  // =================================================================
  // 2. 下方：BIPHEPHOS 配体骨架（CeTZ 手绘，保持原图的左右对称构象）
  //    typed-smiles 整体排版会把该大环双亚磷酸酯扭成不对称斜置构象，
  //    这里按原图像素坐标显式绘制：中央联苯 + 两侧 OMe/tBu +
  //    两个七元 P-O-联苯-O 环；所有连接关系与 SMILES 完全一致。
  // =================================================================
  let bond = stroke(paint: ink, thickness: 1.05pt)
  let inner-st = stroke(paint: ink, thickness: 0.85pt)
  let seg(a, b, st: bond) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)
  let ring(pts, center, double-edges) = {
    let pp = pts.map(((x, y)) => P(x, y))
    draw.line(..pp, close: true, stroke: bond)
    // 苯环内双键：把成键两端朝环心方向内缩 20%
    for (ia, ib) in double-edges {
      let a = pts.at(ia)
      let b = pts.at(ib)
      let t = 0.22
      let pa = (a.at(0) + (center.at(0) - a.at(0)) * t, a.at(1) + (center.at(1) - a.at(1)) * t)
      let pb = (b.at(0) + (center.at(0) - b.at(0)) * t, b.at(1) + (center.at(1) - b.at(1)) * t)
      seg(pa, pb, st: inner-st)
    }
  }
  let otxt(x, y, body) = draw.content(P(x, y), text(size: 7.6pt, fill: ink, body), anchor: "center")
  let ptxt(x, y) = draw.content(P(x, y), text(size: 7.92pt, weight: "bold", fill: ink)[P], anchor: "center")

  // ---- 中央联苯：左右两个苯环 ----
  let L-ring = ((293, 196), (319, 210), (319, 236), (293, 251), (268, 236), (268, 210))
  let R-ring = ((373, 196), (398, 210), (398, 236), (373, 251), (347, 236), (347, 210))
  ring(L-ring, (293, 223.5), ((5, 4), (0, 1), (2, 3)))
  ring(R-ring, (373, 223.5), ((2, 1), (0, 5), (3, 4)))
  seg((319, 236), (347, 236)) // 联苯 C–C 单键

  // ---- 两个甲氧基（顶部）----
  seg((293, 179), (293, 196))
  seg((289, 161), (275, 152))
  otxt(293, 168, [O])
  seg((373, 179), (373, 196))
  seg((379, 161), (393, 152))
  otxt(373, 168, [O])

  // ---- 两个叔丁基（左右外侧）----
  seg((268, 236), (231, 236))
  seg((231, 236), (211, 214))
  seg((231, 236), (199, 236))
  seg((231, 236), (217, 259))
  seg((398, 236), (435, 236))
  seg((435, 236), (455, 214))
  seg((435, 236), (467, 236))
  seg((435, 236), (449, 259))

  // ---- 左侧二苯并二氧杂磷杂庚环（binaphthyl phosphite）----
  let UL = ((168, 278), (196, 272), (225, 288), (224, 320), (185, 326), (160, 306))
  let LL = ((223, 340), (248, 341), (262, 371), (235, 393), (191, 384), (183, 357))
  ring(UL, (193, 299), ((0, 5), (1, 2), (3, 4)))
  ring(LL, (223, 366), ((4, 3), (0, 1), (2, 5)))
  seg((224, 320), (223, 340)) // 联苯键
  // 与中心联苯相连的酚氧 O（O3）及 P
  seg((293, 251), (293, 273))
  otxt(293, 282, [O])
  seg((300, 286), (262, 291))
  ptxt(268, 291)
  // 上方酚氧 O1
  seg((225, 288), (238, 287))
  otxt(245, 285, [O])
  seg((252, 289), (262, 291))
  // 下方酚氧 O2
  seg((268, 299), (268, 319))
  otxt(269, 327, [O])
  seg((269, 334), (248, 341))

  // ---- 右侧二苯并二氧杂磷杂庚环（按中心 x=333 镜像）----
  let UR = ((498, 278), (470, 272), (441, 288), (442, 320), (481, 326), (506, 306))
  let LR = ((443, 340), (418, 341), (404, 371), (431, 393), (475, 384), (483, 357))
  ring(UR, (473, 299), ((0, 1), (5, 2), (3, 4)))
  ring(LR, (443, 366), ((1, 2), (0, 5), (4, 3)))
  seg((442, 320), (443, 340))
  // 右侧中心酚氧 O3、P
  seg((373, 251), (373, 273))
  otxt(373, 282, [O])
  seg((366, 286), (404, 291))
  ptxt(398, 291)
  // 右侧上方酚氧 O1
  seg((441, 288), (428, 287))
  otxt(421, 285, [O])
  seg((414, 289), (404, 291))
  // 右侧下方酚氧 O2
  seg((398, 299), (398, 319))
  otxt(397, 327, [O])
  seg((397, 334), (418, 341))

  // ---- 底部配体名称 ----
  draw.content(P(340, 383), t-name[BIPHEPHOS], anchor: "center")
})
