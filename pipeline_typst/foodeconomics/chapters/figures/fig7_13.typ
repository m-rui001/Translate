// 图 7.13 美国餐馆、食品杂货与生产者价格指数（1990年1月=100）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 446
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#6e6e6e")
#let brown = rgb("#8a5a3a")
#let blue = rgb("#2a5a9a")
#let lblue = rgb("#7a9ac0")
#let olive = rgb("#7a8a3a")
#let X(yr) = 85 + (yr - 1990) * (835 - 85) / 32
#let Y(v) = 420 - (v - 50) * (388 / 70)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(12, 62, [指数值 \ （1990 年 1 月=100）], size: fs(18), fill: soft, anchor: "north-west")
  for (v, t) in ((120, "120"), (110, "110"), (100, "100"), (90, "90"), (80, "80"), (70, "70"), (60, "60"), (50, "50")) {
    ln((80, Y(v)), (840, Y(v)), col: gridc, t: 1.1pt)
    txt(72, Y(v), t, size: fs(16), fill: soft, anchor: "east")
  }
  // 绘图区浅灰背景
  rect(80, 28, 840, 420, fill: none, stroke: rgb("#d0d6dc"))
  ln((85, 28), (85, 424), col: soft, t: 2.0pt)
  ln((80, 420), (840, 420), col: soft, t: 2.0pt)
  for (yr, t) in ((1995, "1995"), (2000, "2000"), (2005, "2005"), (2010, "2010"), (2015, "2015"), (2020, "2020")) { txt(X(yr), 430, t, size: fs(15)) }

  let rest = (100,99,98,97,97,96,96,97,97,97,98,99,99,100,101,102,102,102,102,103,104,104,105,106,107,108,109,110,112,113,115,118,121)
  let groc = (100,98,96,95,95,96,97,98,99,99,99,100,101,102,103,104,102,106,104,103,101,102,100,98,97,95,93,94,92,93,95,99,96)
  let proc = (100,97,94,92,90,89,88,87,86,85,84,83,84,83,82,83,84,82,82,84,83,80,82,84,86,84,83,84,82,80,82,86,83)
  let unpr = (100,92,84,80,83,80,77,74,84,89,79,74,68,65,67,65,60,63,70,64,61,70,74,68,72,82,90,85,98,94,98,92,96)
  // 按年份绘制四条指数曲线
  pl(rest.enumerate().map(p => (X(1990 + p.at(0)), Y(p.at(1)))), stroke: (paint: brown, thickness: 3.0pt))
  pl(groc.enumerate().map(p => (X(1990 + p.at(0)), Y(p.at(1)))), stroke: (paint: blue, thickness: 3.4pt))
  pl(proc.enumerate().map(p => (X(1990 + p.at(0)), Y(p.at(1)))), stroke: (paint: lblue, thickness: 2.4pt))
  pl(unpr.enumerate().map(p => (X(1990 + p.at(0)), Y(p.at(1)))), stroke: (paint: olive, thickness: 2.8pt))
  // 右侧标签
  txt(850, 54, [餐馆价格 \ （外出就餐）], size: fs(19), fill: brown, style: "italic", anchor: "north-west")
  txt(850, 178, [食品杂货价格 \ （家庭自制食品）], size: fs(19), fill: blue, style: "italic", weight: "bold", anchor: "north-west")
  txt(850, 270, [加工食品的 \ 生产者价格], size: fs(19), fill: lblue, style: "italic", anchor: "north-west")
  txt(850, 362, [未加工食品的 \ 生产者价格], size: fs(19), fill: olive, style: "italic", anchor: "north-west")
})
