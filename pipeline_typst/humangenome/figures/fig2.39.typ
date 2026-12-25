// 图 2.39 —— 减数分裂中的重组：同源染色体交叉后形成嵌合染色单体
// 原图 1372×952，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1372
#let H = 952
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#2b2bd8")
  let rd = rgb("#e03a3a")
  let o = rgb("#222222")
  // 上方椭圆（细胞）
  let big = ()
  for i in range(60) {
    let t = i / 59 * 6.283
    big.push((700 + 530 * calc.cos(t), 250 + 200 * calc.sin(t)))
  }
  curve(big, stroke: st(o, 2.4pt), close: true)
  // 蓝色染色单体
  curve(((520, 160), (650, 130), (800, 160), (850, 150), (930, 100)), stroke: st(bl, 7pt))
  circle(820, 152, 16, fill: bl)
  // 红色染色单体（带小刺）
  curve(((500, 330), (650, 280), (850, 260), (980, 200)), stroke: st(rd, 7pt))
  circle(830, 262, 18, fill: rd)
  for i in range(10) {
    let x = 520 + i * 45
    let y = 325 - i * 12
    ln((x, y), (x + 4, y + 14), stroke: st(rd, 3pt))
  }
  // 大箭头
  arr((770, 460), (770, 700), col: o, t: 3pt, scale: 1.0)
  // 下方椭圆
  let small = ()
  for i in range(60) {
    let t = i / 59 * 6.283
    small.push((990 + 280 * calc.cos(t), 780 + 160 * calc.sin(t)))
  }
  curve(small, stroke: st(o, 2.4pt), close: true)
  // 嵌合染色单体
  curve(((800, 870), (900, 820), (960, 760)), stroke: st(rd, 7pt), mark: (end: "stealth", scale: 0.6, fill: rd))
  curve(((960, 760), (1010, 735), (1060, 700)), stroke: st(bl, 7pt))
  circle(990, 745, 15, fill: bl)
  curve(((1060, 700), (1100, 660), (1110, 630)), stroke: st(rd, 7pt), mark: (end: "stealth", scale: 0.6, fill: rd))
  for i in range(8) {
    let x = 830 + i * 28
    let y = 862 - i * 14
    ln((x, y), (x + 4, y + 14), stroke: st(rd, 3pt))
  }
})
