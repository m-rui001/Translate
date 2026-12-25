// 图 1.64 —— 每个亲本来源的新突变数随父母年龄的变化
// 原图 866×570
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 866
#let H = 570
#let wcm = 11.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ox = 85
  let oy = 500
  let sx = 14.5
  let sy = 4.4
  let pur = rgb("#7d7de0")
  let pink = rgb("#f08080")
  arr((ox, oy), (850, oy), col: ink, t: 1pt, scale: 0.35)
  arr((ox, oy), (ox, 20), col: ink, t: 1pt, scale: 0.35)
  for (v, lab) in ((0, "0"), (30, "30"), (60, "60"), (90, "90")) {
    ln((ox - 5, oy - v * sy), (ox, oy - v * sy), stroke: st(ink, 0.8pt))
    txt(ox - 12, oy - v * sy, lab, size: 8pt, anchor: "east")
  }
  for (yrs, lab) in ((20, "20"), (30, "30"), (40, "40"), (50, "50")) {
    let xx = ox + (yrs - 14) * sx
    ln((xx, oy), (xx, oy + 5), stroke: st(ink, 0.8pt))
    txt(xx, oy + 16, lab, size: 8pt)
  }
  // 轴标签
  txt(30, 250, "每个先证者的定相新发突变数", size: 10pt, angle: 90deg)
  txt(480, 545, "受孕时父母年龄（岁）", size: 10pt)
  // 图例
  circle(160, 30, 4, fill: pur)
  txt(172, 34, "Paternal", size: 10pt, anchor: "west")
  circle(160, 55, 4, fill: pink)
  txt(172, 59, "Maternal", size: 10pt, anchor: "west")
  txt(135, 12, "Phase", size: 10pt, anchor: "west")
  // 散点（伪随机分布）
  for i in range(220) {
    let age = 17 + calc.rem(i * 37, 270) / 10.0
    let base = 36 + 1.5 * (age - 17) + 7 * calc.sin(i * 1.7) + 4 * calc.cos(i * 2.3)
    let y = calc.max(28, base)
    circle(ox + (age - 14) * sx, oy - y * sy, 2.0, fill: pur)
  }
  for i in range(170) {
    let age = 17 + calc.rem(i * 41, 270) / 10.0
    let base = 8.5 + 0.35 * (age - 17) + 3.2 * calc.sin(i * 1.9) + 2 * calc.cos(i * 2.7)
    let y = calc.max(2, base)
    circle(ox + (age - 14) * sx, oy - y * sy, 2.0, fill: pink)
  }
  // 回归线
  ln((ox + (17.5 - 14) * sx, oy - 36 * sy), (ox + (55.5 - 14) * sx, oy - 93 * sy), stroke: st(pur, 2pt))
  ln((ox + (17.5 - 14) * sx, oy - 8.5 * sy), (ox + (47 - 14) * sx, oy - 20 * sy), stroke: st(pink, 2pt))
})
