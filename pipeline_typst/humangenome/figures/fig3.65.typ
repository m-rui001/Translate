// 图 3.65 —— 合并时间分布：密度 ∝ exp(−t/2N)，均值 2N 代（蓝线）
// 原图 400×158
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 400
#let H = 158
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#222222")
  let bl = rgb("#4a4af0")
  let ox = 45
  let oy = 125
  let pw = 340
  let ph = 100
  rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 0.8pt))
  let tx(t) = ox + t / 200000 * pw
  let ty(v) = oy - v / 2.6e-5 * ph
  for (i, lab) in ("0", "50000", "100000", "150000", "200000").enumerate() {
    let x = tx(i * 50000)
    ln((x, oy), (x, oy + 4), stroke: st(o, 0.7pt))
    txt(x, oy + 12, lab, size: 7pt)
  }
  for (i, lab) in ("0.0e+00", "1.0e-05", "2.0e-05").enumerate() {
    let y = ty(i * 1e-5)
    ln((ox, y), (ox - 4, y), stroke: st(o, 0.7pt))
    txt(ox - 7, y, lab, size: 6pt, anchor: "east", angle: 90deg)
  }
  txt(20, oy - ph / 2, "Probability density", size: 8pt, angle: 90deg)
  txt(ox + pw / 2, oy + 26, "距今的世代数", size: 8pt)
  // 指数曲线
  let pts = ()
  for i in range(0, 100) {
    let t = i / 99 * 200000
    pts.push((tx(t), ty(2.5e-5 * calc.exp(-t / 40000))))
  }
  curve(pts, stroke: st(o, 0.8pt))
  // 均值蓝线
  ln((tx(40000), oy - ph), (tx(40000), oy), stroke: st(bl, 1pt))
  txt(tx(40000) + 6, 22, "均值 = 2N 个世代", size: 8pt, fill: bl)
})
