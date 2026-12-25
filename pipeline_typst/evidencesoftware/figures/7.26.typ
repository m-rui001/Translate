// =====================================================================
// 图 7.26 —— Ninio 与 Stevens 用于制造消光错觉的图案
// 原图：figures/7.26.png（1125×627 px）
// 左侧：灰色菱形斜纹 + 水平灰线 + 3×4 黑色圆点（消光错觉图案）；
// 右侧：原图截入的一栏英文正文（含镜像文字行与 Figure 7.27 引用），按可见内容重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 14.0
#let u = W / 1125
#set page(width: W*1cm, height: 627 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let GR = rgb("#9A9A9A")
#let K = rgb("#000000")

// 斜纹线段：(x1,y1,x2,y2)
#let segs = (
  (35.7,10,489.6,613),
  (105.7,10,559.6,613),
  (175.7,10,629.6,613),
  (22,74.2,70.3,10),
  (245.7,10,650,547.2),
  (22,167.2,140.3,10),
  (315.7,10,650,454.2),
  (22,260.2,210.3,10),
  (385.7,10,650,361.2),
  (22,353.2,280.3,10),
  (455.7,10,650,268.2),
  (22,446.2,350.3,10),
  (525.7,10,650,175.2),
  (22,539.2,420.3,10),
  (595.7,10,650,82.2),
  (36.4,613,490.3,10),
  (106.4,613,560.3,10),
  (176.4,613,630.3,10),
  (246.4,613,650,76.8),
  (22,84.8,419.6,613),
  (316.4,613,650,169.8),
  (22,177.8,349.6,613),
  (386.4,613,650,262.8),
  (22,270.8,279.6,613),
  (456.4,613,650,355.8),
  (22,363.8,209.6,613),
  (526.4,613,650,448.8),
  (22,456.8,139.6,613),
  (596.4,613,650,541.8),
  (22,549.8,69.6,613),
)
// 黑点
#let dots = ((123,126),(263,126),(403,126),(544,126),(123,312),(263,312),(403,312),(544,312),(123,497),(263,497),(403,497),(544,497))

#context canvas({
  draw.rect(P(0, 0), P(1125, 627), fill: white, stroke: none)
  // 水平灰线：y = 33 + 93k
  for k in range(7) {
    let y = 33 + k * 93
    draw.line(P(22, y), P(650, y), stroke: 5pt + GR)
  }
  // 菱形斜纹
  for (x1, y1, x2, y2) in segs {
    draw.line(P(x1, y1), P(x2, y2), stroke: 5pt + GR)
  }
  // 两端短横杠（原图边缘的交叉小横线）
  for k in range(7) {
    let y = 33 + k * 93
    draw.line(P(14, y), P(30, y), stroke: 5pt + GR)
    draw.line(P(642, y), P(658, y), stroke: 5pt + GR)
  }
  // 黑色圆点
  for (x, y) in dots {
    draw.circle(P(x, y), radius: 6.2 * u, fill: K, stroke: none)
  }

  // ---------- 右侧英文正文（原图截入，右缘被裁切） ----------
  let tx = 770
  draw.content(P(tx + 18, 14), text(size: 12pt, fill: K)[Expectations can als], anchor: "west")
  draw.content(P(tx + 18, 58), text(size: 12pt, fill: K)[Sometimes we fail to], anchor: "west")
  draw.content(P(tx, 126), text(size: 12pt, fill: K)[•], anchor: "west")
  draw.content(P(tx + 18, 112), text(size: 12pt, fill: K)[.ekam ot detcepxe eh], anchor: "west")
  draw.content(P(tx + 18, 156), text(size: 12pt, fill: K)[serad eh sa yzal sa si], anchor: "west")
  draw.content(P(tx, 240), text(size: 12pt, fill: K)[•], anchor: "west")
  draw.content(P(tx + 18, 226), text(size: 12pt, fill: K)[.dlih niatnuoM], anchor: "west")
  draw.content(P(tx + 18, 270), text(size: 12pt, fill: K)[.Tseac era tsuj a], anchor: "west")
  draw.content(P(tx, 340), text(size: 12pt, fill: K)[•], anchor: "west")
  draw.content(P(tx + 18, 326), text(size: 12pt, fill: K)[siu koorq ot dah ylisrev], anchor: "west")
  draw.content(P(tx, 432), text(size: 14pt, fill: K)[Figure ], anchor: "west")
  draw.content(P(tx + 110, 432), text(size: 14pt, fill: rgb("#FF0000"))[7.27], anchor: "west")
  draw.content(P(tx + 190, 432), text(size: 14pt, fill: K)[ shows the], anchor: "west")
  draw.content(P(tx, 476), text(size: 14pt, fill: K)[tation. In a study], anchor: "west")
  draw.content(P(tx + 190, 464), text(size: 9pt, fill: rgb("#0000FF"))[1033], anchor: "west")
  draw.content(P(tx + 222, 476), text(size: 14pt, fill: K)[a], anchor: "west")
  draw.content(P(tx, 520), text(size: 14pt, fill: K)[as they read more page], anchor: "west")
  draw.content(P(tx, 564), text(size: 14pt, fill: K)[had prior experience, a], anchor: "west")
})
