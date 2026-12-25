// ============================================================
//  图：视觉通路流程图（FoN_OER_23-7_Visual-Pathway-Text，1281x450）
//  感光细胞 → 双极细胞 → 神经节细胞（以上位于视网膜）→ 经视神经、
//  视交叉、视束 → 外侧膝状体（丘脑）→ 初级视觉皮层（枕叶皮层）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let arr(x1, y, x2) = {
  draw.line(P(x1, y), P(x2, y), stroke: 1.8pt + black)
  draw.line(..(P(x2 - 4, y - 12), P(x2 + 10, y), P(x2 - 4, y + 12)), close: true, fill: black, stroke: none)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  let y = 230
  T(P(105, y), [光感受器], size: 9pt)
  arr(185, y, 235)
  T(P(320, y), [双极细胞], size: 9pt)
  arr(395, y, 445)
  T(P(560, y), [神经节细胞], size: 9pt)
  arr(650, y, 705)
  T(P(880, y), [外侧膝状体核], size: 9pt)
  arr(1020, y, 1070)
  T(P(1165, y), [初级视觉皮层], size: 9pt)

  // “经视神经、视交叉、视束”：位于 LGN 上方的三行文字与引线
  T(P(720, 95), [经视神经、], size: 9pt)
  T(P(720, 125), [视交叉、], size: 9pt)
  T(P(720, 155), [视束], size: 9pt)
  draw.line(P(790, 170), P(880, 210), stroke: 1.4pt + black)

  // 视网膜括号
  draw.line(P(55, 270), P(55, 295), stroke: 1.6pt + black)
  draw.line(P(55, 295), P(675, 295), stroke: 1.6pt + black)
  draw.line(P(675, 295), P(675, 270), stroke: 1.6pt + black)
  T(P(365, 335), [视网膜], size: 9pt)

  // 丘脑与枕叶
  T(P(880, 335), [丘脑], size: 9pt)
  T(P(1165, 310), [枕叶], size: 9pt)
  T(P(1165, 340), [大脑皮层], size: 9pt)
})
