// 图 1.78 —— 动粒在人类卵母细胞中可彼此漂移（与图 1.77 同一数据图，无正文）
// 原图 927×694
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 927
#let H = 694
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#e07a6a")
  let teal = rgb("#2aa5a5")
  let ox = 160
  let oy = 620
  let sx = 15.5
  let sy = 500
  for v in (0, 0.25, 0.5, 0.75, 1.0) {
    let y = oy - v * sy
    ln((ox, y), (890, y), stroke: st(rgb("#e6e6e6"), 0.5pt))
    txt(ox - 10, y, if v == 0 { "0.00" } else if v == 1.0 { "1.00" } else { str(v) }, size: 8pt, anchor: "east")
  }
  for a in (20, 30, 40, 50) {
    let x = ox + (a - 18) * sx
    ln((x, 40), (x, oy), stroke: st(rgb("#e6e6e6"), 0.5pt))
    txt(x, oy + 18, str(a), size: 9pt)
  }
  ln((ox, 40), (ox, oy), stroke: st(ink, 0.8pt))
  ln((ox, oy), (890, oy), stroke: st(ink, 0.8pt))
  for i in range(1300) {
    let age = 19 + calc.rem(i * 61, 3000) / 100.0
    if age > 48 { continue }
    let base = (if calc.rem(i, 2) == 0 { 0.06 } else { 0.13 }) + 0.0025 * calc.pow(calc.max(0, age - 32), 2)
    let noise = (calc.rem(i * 137, 997) / 997.0 - 0.5) * 0.28
    let val = base + noise
    if val < 0 { val = 0 }
    if val > 1 { val = 1 }
    val = if calc.rem(i, 5) == 0 { 0 } else { calc.round(val * 20) / 20 }
    circle(ox + (age - 18) * sx, oy - val * sy, 1.9, fill: (if calc.rem(i, 2) == 0 { teal } else { red }).transparentize(65%), stroke: none)
  }
  ln((ox + (29 - 18) * sx, 40), (ox + (29 - 18) * sx, oy), stroke: st(ink, 1.8pt, dash: "dotted"))
  let c1 = ()
  let c2 = ()
  for i in range(40) {
    let age = 19 + i * 0.7
    let x = ox + (age - 18) * sx
    c1.push((x, oy - (0.045 + 0.0004 * calc.pow(calc.max(0, age - 25), 2.4)) * sy))
    c2.push((x, oy - (0.02 + 0.00022 * calc.pow(calc.max(0, age - 28), 2.4)) * sy))
  }
  curve(c1, stroke: st(red, 2pt))
  curve(c2, stroke: st(teal, 2pt))
  txt(30, 330, "Prop. with maternal trisomy", size: 9pt, angle: 90deg)
  txt(520, 680, "年龄（岁）", size: 9pt)
})
