// ============================================================
//  图：磷脂双分子层（FoN_OER_2-1_Phospholipid-Bilayer，1281x326）
//  上下两排磷脂分子：紫色亲水头部朝向细胞外液/细胞内液，
//  两条疏水尾部朝向膜中央。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 326 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let HCOL = rgb("#7a5ac8")
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 326), fill: white, stroke: none)

  // 两排磷脂（每排 34 个）
  for i in range(34) {
    let x = 50 + i * 35
    // 上排：头在上（y=150），尾朝下
    draw.circle(P(x, 150), radius: 0.17, fill: rgb("#d8d0f0"), stroke: 1.2pt + HCOL)
    draw.line(P(x - 6, 166), P(x - 6, 218), stroke: 1.4pt + HCOL)
    draw.line(P(x + 6, 166), P(x + 6, 218), stroke: 1.4pt + HCOL)
    // 下排：头在下（y=290），尾朝上
    draw.circle(P(x, 290), radius: 0.17, fill: rgb("#d8d0f0"), stroke: 1.2pt + HCOL)
    draw.line(P(x - 6, 274), P(x - 6, 222), stroke: 1.4pt + HCOL)
    draw.line(P(x + 6, 274), P(x + 6, 222), stroke: 1.4pt + HCOL)
  }

  // 标签
  T(P(105, 105), [细胞外液], size: 10.5pt, anchor: "start")
  T(P(105, 330), [细胞内液], size: 10.5pt, anchor: "start")
  T(P(430, 42), [亲水], size: 10.5pt)
  T(P(430, 70), [头部], size: 10.5pt)
  T(P(430, 98), [分子], size: 10.5pt)
  ARR(P(430, 118), P(390, 140), stroke: 0.9pt + black, scale: 0.45)
  T(P(790, 42), [疏水], size: 10.5pt)
  T(P(790, 70), [尾部], size: 10.5pt)
  T(P(790, 98), [分子], size: 10.5pt)
  ARR(P(790, 118), P(640, 196), stroke: 0.9pt + black, scale: 0.45)
})
