// ============================================================
// 图 12.10 随机效应模型下各治疗排序概率热图（对比效应量矩阵）
// 原图：ch12_ch12-0200_0_heat_random_col_sep.png（779×800）
// 18×18 对比矩阵，红=正、蓝=负，白=0；右侧为色标。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 800
#let H = 800
#let k = kit(W, H, wcm: 9.0)
#let P = k.P
#let txt = k.txt

#set page(width: 9.0cm, height: 9.0cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let labels = (
  "cau vs grp", "grp vs wlc", "cau vs ind", "ind vs wlc", "ush vs wlc", "grp vs gsh",
  "grp vs ush", "gsh vs wlc", "ind vs tel", "grp vs ind", "gsh vs ind",
  "gsh vs ind_gsh vs ind vs wlc", "gsh vs wlc_gsh vs ind vs wlc", "cau vs ush",
  "gsh vs ush", "cau vs gsh", "cau vs tel", "tel vs wlc",
)
// 18×18 效应量矩阵（按原图色块近似读取）
#let M = (
  (7,7,7,7,-1,3,3,0,0,0,0,0,0,3,3,7,5,6),
  (7,7,7,7,-2,1,1,7,0,0,0,0,-4,0,0,4,5,3),
  (5,5,5,5,0,0,0,0,-1,-2,0,0,0,1,0,-3,-4,0),
  (7,7,6,7,0,1,1,-3,3,0,0,-1,0,-4,-5,0,-1,-5),
  (-3,-5,0,0,6,0,2,0,0,-4,1,-1,0,0,4,0,0,-2),
  (-1,-7,1,0,1,3,1,-3,0,0,0,0,0,0,-2,0,0,0),
  (5,-6,0,0,0,2,5,-7,0,0,0,0,0,2,1,0,0,0),
  (-2,3,0,1,0,1,0,4,0,0,0,0,0,0,0,2,2,0),
  (1,0,0,-3,0,1,1,0,-2,0,0,0,0,0,0,0,0,-3),
  (-6,-1,0,-4,0,0,2,0,0,0,0,0,0,0,0,0,0,0),
  (-1,0,0,0,0,0,0,-1,0,3,0,0,0,1,0,0,0,0),
  (0,-2,0,0,0,0,0,0,0,0,-2,0,0,0,0,0,0,0),
  (0,-1,0,0,0,0,-2,0,0,0,0,0,0,0,0,0,0,0),
  (0,-2,-2,-3,-4,-1,-2,0,0,0,0,0,0,-1,-2,2,0,0),
  (1,1,0,0,5,0,2,-1,-3,0,-2,0,0,-1,4,5,0,-2),
  (5,5,-6,-7,0,0,2,0,0,0,0,0,0,0,0,6,5,1),
  (5,0,-7,-4,0,0,0,0,0,0,0,0,0,0,0,4,7,5),
  (3,1,0,-7,0,0,1,-2,0,0,0,0,0,0,0,-1,3,3),
)

#let cwhite = (255, 255, 255)
#let cyellow = (255, 232, 30)
#let corange = (255, 150, 30)
#let cred = (215, 35, 35)
#let clblue = (160, 175, 235)
#let cblue = (40, 55, 200)
#let lerp(a, b, t) = rgb(
  int(calc.round(a.at(0) + (b.at(0) - a.at(0)) * t)),
  int(calc.round(a.at(1) + (b.at(1) - a.at(1)) * t)),
  int(calc.round(a.at(2) + (b.at(2) - a.at(2)) * t)))
#let colof(v) = {
  if v >= 5 { lerp(corange, cred, (v - 5) / 2) }
  else if v >= 3 { lerp(cyellow, corange, (v - 3) / 2) }
  else if v > 0 { lerp(cwhite, cyellow, v / 3) }
  else if v <= -5 { lerp(clblue, cblue, (-v - 5) / 2) }
  else if v <= -2 { lerp(cwhite, clblue, (-v) / 2) }
  else if v < 0 { lerp(cwhite, clblue, (-v) / 2 * 0.5) }
  else { rgb("#ffffff") }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 230
  let y0 = 230
  let cell = 30
  // 单元格
  for i in range(18) {
    for j in range(18) {
      let v = M.at(i).at(j)
      draw.rect(P(x0 + j * cell, y0 + i * cell), P(x0 + (j + 1) * cell, y0 + (i + 1) * cell),
        fill: colof(v), stroke: st(rgb("#f4f4f4"), 0.3pt))
    }
  }
  // 行列标签
  for i in range(18) {
    txt(x0 - 6, y0 + (i + 0.5) * cell, labels.at(i), size: 6.5pt, anchor: "east")
    txt(x0 + (i + 0.5) * cell, y0 - 8, labels.at(i), size: 6.5pt, angle: -90deg, anchor: "east")
  }
  // 色标
  for t in range(60) {
    let v = 7 - t / 59 * 14
    let yy = 230 + t * (540 / 60)
    draw.rect(P(775, yy), P(792, yy + 540 / 60), fill: colof(v), stroke: none)
  }
  for (v, yy) in ((7, 230), (0, 500), (-7, 770)) {
    txt(800, yy, str(v), size: 7pt, anchor: "west")
  }
  // 色标刻度线
  for v in (5, 0, -5) {
    let yy = 230 + (7 - v) / 14 * 540
    txt(800, yy, str(v), size: 7pt, anchor: "west")
  }
})
