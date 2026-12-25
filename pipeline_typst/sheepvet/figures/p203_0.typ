// =====================================================================
// p203_0 —— 妊娠天数与血浆酮体（mg acetone %）散点图
// 原图：p203_0.jpg（871×514）
// 内容：横轴 Days pregnant 90–150，纵轴 Plasma ketones (mg acetone %) 0–60；
//       五组散点：红方块、蓝圆点、绿方块、橙圆点（及蓝方块）表示不同母羊个体。
// 说明：散点中心由原图彩色像素连通域定位。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 871
#let H = 514
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let c-red = rgb("#c00000")
#let c-blue = rgb("#2f78c8")
#let c-green = rgb("#5cb800")
#let c-orange = rgb("#e07020")

#let red = ((182, 406), (252, 404), (366, 394), (434, 376), (504, 378), (596, 352), (688, 308), (756, 290))
#let blue = ((298, 400), (389, 394), (482, 376), (573, 339), (642, 278), (733, 246))
#let green = ((320, 402), (412, 400), (482, 391), (550, 382), (618, 344), (710, 320))
#let orange = ((275, 348), (344, 302), (458, 278), (528, 222), (642, 168))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(110, 408), P(760, 408), stroke: st(rgb("#999999"), 0.8pt))
  draw.line(P(110, 408), P(110, 60), stroke: st(rgb("#999999"), 0.8pt))
  // x 刻度 90–150 每 10
  for i in range(0, 7) {
    let v = 90 + i * 10
    let x = 110 + i * 105
    draw.line(P(x, 408), P(x, 415), stroke: st(rgb("#999999"), 0.8pt))
    txt(x, 432, str(v), size: 8pt)
  }
  // y 刻度 0–60 每 10
  for i in range(0, 7) {
    let v = i * 10
    let y = 408 - v * 5.6
    draw.line(P(103, y), P(110, y), stroke: st(rgb("#999999"), 0.8pt))
    txt(97, y, str(v), size: 8pt, anchor: "east")
  }
  txt(430, 472, [妊娠天数], size: 9pt, weight: "bold")
  txt(38, 240, [血浆酮体（mg 丙酮 %）], size: 8.6pt, weight: "bold", angle: -90deg)

  // ---------------- 散点 ----------------
  for p in green { draw.rect(P(p.at(0) - 4, p.at(1) - 4), P(p.at(0) + 4, p.at(1) + 4), fill: c-green, stroke: none) }
  for p in red { draw.rect(P(p.at(0) - 4, p.at(1) - 4), P(p.at(0) + 4, p.at(1) + 4), fill: c-red, stroke: none) }
  for p in orange { circle(p.at(0), p.at(1), 4.2, fill: c-orange, stroke: none) }
  for p in blue { circle(p.at(0), p.at(1), 4.2, fill: c-blue, stroke: none) }
})
