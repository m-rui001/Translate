// =====================================================================
// 图 ch01_fig03 —— 生物神经元与人工神经元模型对比
// 原图 924×383：左侧生物神经元（树突/胞体/细胞核/轴突/轴突末梢），
// 中间虚线分隔，右侧神经元模型（加权求和线性部分 + 激活函数非线性部分）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 383
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 生物神经元颜色
#let cyto = rgb("#b8d8ea")
#let nuc = rgb("#3b78b5")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：生物神经元 =================
  // 胞体（不规则星形多边形）
  let body = (
    (66, 150), (96, 140), (110, 112), (122, 140), (150, 128), (136, 156),
    (166, 168), (138, 182), (140, 210), (112, 196), (94, 220), (88, 192),
    (60, 188), (78, 170),
  )
  poly(body, fill: cyto, stroke: rgb("#6a9fc4"), close: true)
  // 细胞核
  circ(112, 168, 22, fill: nuc, stroke: 0.5pt)
  // 树突分支（从左/上/下伸出）
  let dend = (
    ((64, 152), (20, 96)), ((60, 172), (8, 168)), ((84, 196), (26, 238)),
    ((110, 112), (96, 56)), ((150, 130), (168, 84)), ((140, 206), (150, 258)),
    ((70, 186), (14, 210)),
  )
  for d in dend {
    ln((d.at(0), ( (d.at(0).at(0) + d.at(1).at(0)) / 2, (d.at(0).at(1) + d.at(1).at(1)) / 2 ), d.at(1)), stroke: 1.0pt)
    let mx = (d.at(0).at(0) + d.at(1).at(0)) / 2
    let my = (d.at(0).at(1) + d.at(1).at(1)) / 2
    ln(((mx, my), (mx - 14, my - 4)), stroke: 0.8pt)
    ln(((mx, my), (mx - 6, my + 10)), stroke: 0.8pt)
  }
  // 轴突：向右延伸
  poly(((166, 164), (320, 118), (326, 130), (170, 180)), fill: cyto, stroke: rgb("#6a9fc4"), close: true)
  // 轴突末梢分支与末梢小体
  let axon-end = (326, 124)
  let tips = ((392, 78), (402, 104), (406, 146), (398, 184), (388, 210))
  let branch-root = (362, 122)
  ln((axon-end, branch-root), stroke: 1.6pt)
  for t in tips {
    ln((branch-root, t), stroke: 1.1pt)
    circ(t.at(0), t.at(1), 7, fill: cyto, stroke: rgb("#6a9fc4"))
  }
  // 左侧标注（英文，黑色，带引线）
  txt(180, 22, [树突], size: 9.5pt, weight: "bold")
  ln(((150, 30), (86, 112)), stroke: 0.9pt)
  ln(((150, 34), (40, 140)), stroke: 0.9pt)
  txt(282, 128, [轴突], size: 9pt, weight: "bold")
  txt(412, 22, [轴突末梢], size: 9.5pt, weight: "bold")
  ln(((360, 30), (370, 96)), stroke: 0.9pt)
  ln(((360, 30), (54, 132)), stroke: 0.9pt)
  txt(350, 274, [细胞核], size: 9.5pt, weight: "bold")
  ln(((330, 266), (134, 176)), stroke: 0.9pt)
  txt(322, 310, [细胞体], size: 9.5pt, weight: "bold")
  ln(((300, 300), (140, 190)), stroke: 0.9pt)
  txt(136, 350, [神经元], size: 12pt, weight: "bold")

  // ================= 中间竖直虚线分隔 =================
  draw.line(P(446, 8), P(446, 348), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))

  // ================= 右侧：神经元模型 =================
  // 模型大圆（左半线性、右半非线性，中间虚线）
  circ(684, 162, 100, fill: none, stroke: (paint: rgb("#4a9fd4"), thickness: 1.6pt))
  draw.line(P(684, 62), P(684, 262), stroke: (paint: rgb("#4a9fd4"), thickness: 0.9pt, dash: "dashed"))
  // 输入 a1,a2,a3 箭头（蓝色）
  let blue = rgb("#4a9fd4")
  arr((508, 74), (612, 104), stroke: 1.4pt, fill: blue, scale: 0.7)
  arr((508, 164), (590, 164), stroke: 1.4pt, fill: blue, scale: 0.7)
  arr((508, 250), (612, 218), stroke: 1.4pt, fill: blue, scale: 0.7)
  txt(546, 92, [$a_1$], size: 12pt)
  txt(548, 150, [$a_2$], size: 12pt)
  txt(546, 236, [$a_3$], size: 12pt)
  // 圆内左半：求和式与线性标注
  txt(624, 160, [$sum_(i=1,2,3) w_i a_i$], size: 9.5pt)
  txt(650, 240, [线性], size: 9pt, weight: "bold")
  // 圆内右半：激活函数曲线（S 形）
  ln(((706, 212), (720, 212), (726, 196), (734, 176), (742, 164), (750, 160), (758, 158)), stroke: 1.1pt)
  ln(((702, 212), (712, 212)), stroke: 0.7pt)
  txt(756, 106, [激活], size: 8.5pt, weight: "bold")
  txt(772, 122, [函数], size: 8.5pt, weight: "bold")
  txt(752, 232, [非], size: 8.5pt, weight: "bold")
  txt(752, 246, [线性], size: 8.5pt, weight: "bold")
  // 输出箭头（右侧，蓝色）
  arr((784, 162), (872, 162), stroke: 1.4pt, fill: blue, scale: 0.7)
  txt(880, 166, [输出], size: 9.5pt, weight: "bold", anchor: "west")
  txt(706, 350, [神经元模型], size: 12pt, weight: "bold")
})
