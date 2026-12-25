#import "../_vec_common.typ": *
// 方差示意：靶心同心圆，弹着点分散围绕中心（高方差、低偏差）
#fig(1903, 1903, 11 / 1903, P => {
  draw.rect(P(0, 0), P(1903, 1903), fill: rgb("#4a6741"), stroke: none)
  let cx = 951
  let cy = 951
  draw.circle(P(cx, cy), radius: 9.0cm, fill: rgb("#1fa8e0"), stroke: (paint: black, thickness: 12pt))
  draw.circle(P(cx, cy), radius: 5.4cm, fill: rgb("#e02020"), stroke: (paint: black, thickness: 12pt))
  draw.circle(P(cx, cy), radius: 2.6cm, fill: rgb("#f5e020"), stroke: (paint: black, thickness: 12pt))
  // 弹着点（黑色小圆环）分散在中心周围（黄/红圈内及边缘）
  let hits = ((700, 760), (480, 600), (760, 420), (1050, 360), (1330, 500), (1500, 800), (1400, 1120),
    (1150, 1320), (820, 1350), (560, 1130), (880, 880), (1010, 1020), (760, 980), (1080, 780), (1180, 1160))
  for (x, y) in hits {
    draw.circle(P(x, y), radius: 26pt, fill: rgb("#4a6741"), stroke: (paint: black, thickness: 14pt))
  }
})
