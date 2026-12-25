// 图 1.76 —— 唐氏综合征（21 三体）患病率随母亲年龄迅速增加
// 原图 505×283
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 505
#let H = 283
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#4472c4")
  txt(255, 42, "唐氏综合征患病率与母亲年龄的关系", size: 11pt, weight: "bold")
  let ox = 80
  let oy = 235
  let sx = 64
  let sy = 1.42
  ln((ox, 60), (ox, oy), stroke: st(rgb("#7f7f7f"), 0.8pt))
  ln((ox, oy), (485, oy), stroke: st(rgb("#7f7f7f"), 0.8pt))
  for i in range(7) {
    let y = oy - i * 20 * sy
    ln((ox - 3, y), (ox, y), stroke: st(rgb("#7f7f7f"), 0.6pt))
    txt(ox - 6, y, str(i * 20), size: 7pt, anchor: "east")
  }
  let cats = ("<20", "20-24", "25-29", "30-34", "35-39", "40+")
  let vals = (8, 7, 9, 14, 38, 121)
  for i in range(6) {
    let x = ox + 32 + i * sx
    ln((x, oy), (x, oy + 4), stroke: st(rgb("#7f7f7f"), 0.6pt))
    txt(x + 25, oy + 18, cats.at(i), size: 7pt)
  }
  // 折线
  let pts = ()
  for i in range(6) {
    let x = ox + 32 + i * sx + 25
    let y = oy - vals.at(i) * sy
    pts.push((x, y))
  }
  curve(pts, stroke: st(blue, 1.8pt))
  for pt in pts {
    rect(pt.at(0) - 4, pt.at(1) - 4, pt.at(0) + 4, pt.at(1) + 4, fill: rgb("#5b84c4"), stroke: none)
  }
  txt(255, 268, "Mother's Age (years)", size: 8pt, weight: "bold")
  txt(22, 140, "患病率（每 10,000 名活产儿）", size: 8pt, weight: "bold", angle: 90deg)
})
