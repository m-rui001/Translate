// 图 1.77 —— 高龄女性卵母细胞三体率升高（双曲线拟合 + 散点）
// 原图 649×1124（仅上半部分为图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 649
#let H = 1124
#let wcm = 9.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#e07a6a")
  let teal = rgb("#2aa5a5")
  let ox = 120
  let oy = 520
  let sx = 11
  let sy = 420
  // 网格
  for v in (0, 0.25, 0.5, 0.75, 1.0) {
    let y = oy - v * sy
    ln((ox, y), (620, y), stroke: st(rgb("#e6e6e6"), 0.5pt))
    txt(ox - 8, y, if v == 0 { "0.00" } else if v == 1.0 { "1.00" } else { str(v) }, size: 7pt, anchor: "east")
  }
  for a in (20, 30, 40, 50) {
    let x = ox + (a - 18) * sx
    ln((x, 80), (x, oy), stroke: st(rgb("#e6e6e6"), 0.5pt))
    txt(x, oy + 14, str(a), size: 8pt)
  }
  ln((ox, 80), (ox, oy), stroke: st(ink, 0.8pt))
  ln((ox, oy), (620, oy), stroke: st(ink, 0.8pt))
  // 散点云（红/青两色）
  for i in range(900) {
    let age = 19 + calc.rem(i * 61, 3000) / 100.0
    if age > 48 { continue }
    let base = (if calc.rem(i, 2) == 0 { 0.06 } else { 0.13 }) + 0.0025 * calc.pow(calc.max(0, age - 32), 2)
    let noise = (calc.rem(i * 137, 997) / 997.0 - 0.5) * 0.28
    let val = base + noise
    if val < 0 { val = 0 }
    if val > 1 { val = 1 }
    // 量化到几条水平带（模拟离散点）
    val = if calc.rem(i, 5) == 0 { 0 } else { calc.round(val * 20) / 20 }
    circle(ox + (age - 18) * sx, oy - val * sy, 1.5, fill: (if calc.rem(i, 2) == 0 { teal } else { red }).transparentize(65%), stroke: none)
  }
  // 竖直虚线
  ln((ox + (29 - 18) * sx, 80), (ox + (29 - 18) * sx, oy), stroke: st(ink, 1.6pt, dash: "dotted"))
  // 拟合曲线
  let c1 = ()
  let c2 = ()
  for i in range(40) {
    let age = 19 + i * 0.7
    let x = ox + (age - 18) * sx
    c1.push((x, oy - (0.045 + 0.0004 * calc.pow(calc.max(0, age - 25), 2.4)) * sy))
    c2.push((x, oy - (0.02 + 0.00022 * calc.pow(calc.max(0, age - 28), 2.4)) * sy))
  }
  curve(c1, stroke: st(red, 1.6pt))
  curve(c2, stroke: st(teal, 1.6pt))
  txt(28, 300, "Prop. with maternal trisomy", size: 8pt, angle: 90deg)
  txt(370, 580, "年龄（岁）", size: 8pt)
  // 下半部分英文正文（原图含正文）
  txt(12, 640, "Earlier in this chapter I emphasized how extraordinarily accurate DNA", size: 9.4pt, anchor: "west")
  txt(12, 668, "storage and replication are. Thus, by contrast, female meiosis is remark-", size: 9.4pt, anchor: "west")
  txt(12, 696, "ably error-prone.", size: 9.4pt, anchor: "west")
  txt(12, 744, "The molecular mechanisms for this are currently an active research area", size: 9.4pt, anchor: "west")
  txt(12, 772, "¹²⁹, but in broad strokes they are related to a very curious aspect of how", size: 9.4pt, anchor: "west")
  txt(12, 800, "egg cells develop in mammals. During fetal development, female germ", size: 9.4pt, anchor: "west")
  txt(12, 828, "cells migrate to the ovaries, where they undergo several rounds of mitotic", size: 9.4pt, anchor: "west")
})
