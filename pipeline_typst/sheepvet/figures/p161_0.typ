// =====================================================================
// p161_0 —— 美利奴羊与杂交母羊各月发情比例折线图
// 原图：p161_0.jpg（826×518）
// 内容：横轴 Month（July–June，杂交羊多一个 7 月点），
//       纵轴 Percentage of ewes showing oestrus 0–100；
//       蓝线 Merino、深红线 Crossbred；右侧图例。
// 说明：坐标按原图像素量取（y 轴 0 → 392，每 10% 为 34.3px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 826
#let H = 518
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let c-blue = rgb("#3f78b8")
#let c-red = rgb("#b02030")

#let xs = (85, 131, 177, 223, 269, 315, 361, 407, 451, 491, 535, 578)
#let months = ("7 月", "8 月", "9 月", "10 月", "11 月", "12 月", "1 月", "2 月", "3 月", "4 月", "5 月", "6 月")
#let merino = (24, 14, 4, 1, 3, 25, 48, 96, 100, 73, 51, 34)
#let cross = (26, 13, 3, 0, 3, 26, 30, 35, 80, 94, 93, 100, 71)
// y 换算：0 → 392，每 10% 为 34.3px
#let Y(v) = 392 - v * 3.43

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(85, 392), P(620, 392), stroke: st(ink, 0.9pt))
  draw.line(P(85, 392), P(85, 40), stroke: st(ink, 0.9pt))
  // x 刻度与倾斜月份标签
  for i in range(0, 12) {
    draw.line(P(xs.at(i), 392), P(xs.at(i), 398), stroke: st(ink, 0.8pt))
    txt(xs.at(i), 425, months.at(i), size: 6.4pt, angle: 45deg)
  }
  // y 刻度 0–100 每 10
  for i in range(0, 11) {
    let v = i * 10
    let y = Y(v)
    draw.line(P(79, y), P(85, y), stroke: st(ink, 0.8pt))
    if v == 0 { txt(74, y, [0], size: 6.4pt, anchor: "east") } else { txt(74, y, str(v), size: 6.4pt, anchor: "east") }
  }
  txt(40, 220, [表现发情母羊比例], size: 8pt, weight: "bold", angle: -90deg)
  txt(340, 475, [月份], size: 8pt, weight: "bold")

  // ---------------- 两条折线 ----------------
  let mpts = range(0, 12).map(i => (xs.at(i), Y(merino.at(i))))
  pl(mpts, stroke: st(c-blue, 2pt))
  for p in mpts { circle(p.at(0), p.at(1), 2.6, fill: c-blue, stroke: none) }
  let cpts = range(0, 12).map(i => (xs.at(i), Y(cross.at(i))))
  cpts.push((620, Y(cross.at(12))))
  pl(cpts, stroke: st(c-red, 2pt))
  for p in cpts { circle(p.at(0), p.at(1), 2.6, fill: c-red, stroke: none) }

  // ---------------- 图例 ----------------
  draw.line(P(635, Y(27.5)), P(680, Y(27.5)), stroke: st(c-blue, 2.2pt))
  txt(688, Y(27.5), [美利奴羊], size: 7.4pt, anchor: "west")
  draw.line(P(635, Y(6.5)), P(680, Y(6.5)), stroke: st(c-red, 2.2pt))
  txt(688, Y(6.5), [杂交羊], size: 7.4pt, anchor: "west")
})
