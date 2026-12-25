// =====================================================================
// 图 12.2  横向密度映射的几何表示：高斯密度 g(y) 经映射 f(y') 变均匀密度 h(y)
// 原图：fig_12_1.png（886×499 px）
// 下：高斯密度 g(y) 与划分条带；左上：映射曲线 y(s)=λ1(s) y'_l+…；
// 右上：均匀密度 h(y) 与同一组条带；虚线箭头表示条带映射关系。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(886, 499, wcm: 13)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#context canvas({
  rect(0, 0, 886, 499, fill: white, stroke: none)
  // ---- 左上：映射曲线 f(y'_l) ----
  let ax0 = 70
  let ax1 = 340
  let ay0 = 90
  let ay1 = 300
  ln((ax0, ay0), (ax0, ay1), stroke: 1pt)
  ln((ax0, ay1), (ax1, ay1), stroke: 1pt)
  txt(40, 190, [$f(y'_l)$], size: 12pt, angle: -90deg)
  txt(205, 325, [$y'_l$], size: 12pt)
  // 曲线
  curve(((75, 295), (95, 270), (140, 240), (200, 185), (270, 120), (330, 96)), stroke: st(rgb("#222222"), 1.3pt))
  txt(330, 75, [f], size: 12pt)

  // ---- 右上：均匀密度 h(y) ----
  let bx0 = 560
  let bx1 = 700
  let by0 = 55
  let by1 = 255
  ln((bx0, by0 + 25), (bx0, by1), stroke: 1pt)
  ln((bx0, by1), (bx1, by1), stroke: 1pt)
  ln((bx0, by0), (bx1, by0), stroke: 1pt)
  txt(560, 36, [h(y)], size: 11pt)
  txt(660, 275, [y], size: 11pt)
  // 均匀密度矩形带
  rect(bx0, by0, bx1, by1, fill: rgb("#f0e6c8"), stroke: st(ink, 1pt))
  // 条带（水平虚线）
  for i in range(1, 5) {
    let yy = by0 + i * 40
    ln((bx0, yy), (bx1, yy), stroke: st(rgb("#b08a30"), 0.7pt, dash: "dashed"))
  }
  // 左侧高斯密度与条带
  let gx0 = 90
  let gx1 = 400
  let gy0 = 360
  let gy1 = 470
  ln((gx0, gy0), (gx0, gy1), stroke: 1pt)
  ln((gx0, gy1), (gx1, gy1), stroke: 1pt)
  txt(40, 415, [g(y)], size: 12pt, angle: -90deg)
  txt(415, 490, [y], size: 12pt)
  // 高斯曲线（向左侧展开：横轴为密度，纵轴为 y）
  let gpts = ((90, 415), (130, 420), (170, 405), (205, 380), (230, 360), (255, 380), (285, 405), (325, 420), (370, 415))
  curve(gpts, stroke: st(rgb("#222222"), 1.3pt))
  // 填充条带
  for i in range(1, 5) {
    let yy = 360 + i * 22
    ln((90, yy), (330, yy), stroke: st(rgb("#b08a30"), 0.7pt, dash: "dashed"))
  }
  // 映射箭头
  arr((300, 300), (560, 110), col: rgb("#555555"), dash: "dashed")
  arr((350, 355), (560, 230), col: rgb("#555555"), dash: "dashed")
  txt(440, 150, [映射], size: 11pt, fill: rgb("#555555"))
  txt(430, 290, [h], size: 11pt, fill: rgb("#555555"))
})
