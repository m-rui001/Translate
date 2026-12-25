#import "../_vec_common.typ": *
// 偏差示意：靶心同心圆，全部弹着点偏向右上方（系统偏差）
#fig(1903, 1903, 11 / 1903, P => {
  draw.rect(P(0, 0), P(1903, 1903), fill: rgb("#4a6741"), stroke: none)
  let cx = 951
  let cy = 951
  draw.circle(P(cx, cy), radius: 9.0cm, fill: rgb("#1fa8e0"), stroke: (paint: black, thickness: 12pt))
  draw.circle(P(cx, cy), radius: 5.4cm, fill: rgb("#e02020"), stroke: (paint: black, thickness: 12pt))
  draw.circle(P(cx, cy), radius: 2.6cm, fill: rgb("#f5e020"), stroke: (paint: black, thickness: 12pt))
  // 绿色箭头：从中心指向右上弹着点群
  draw.line(P(cx, cy), P(1350, 690), stroke: (paint: rgb("#1a9a4a"), thickness: 34pt, cap: "round"))
  // 弹着点（黑色小圆环）集中右上
  let hits = ((1332, 600), (1400, 585), (1462, 630), (1500, 700), (1500, 760), (1450, 790), (1370, 760),
    (1392, 660), (1436, 712), (1340, 700), (1410, 640), (1440, 760))
  for (x, y) in hits {
    draw.circle(P(x, y), radius: 26pt, fill: rgb("#4a6741").transparentize(0%), stroke: (paint: black, thickness: 14pt))
  }
})
