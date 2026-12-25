// 图 2.91 —— 相对于中性的固定概率：p·2N = ln(1+e^{2Ns})，近中性区 |2Ns|<1
// 原图 427×320
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 427
#let H = 320
#let wcm = 9.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let bl = rgb("#1a1ae0")
  txt(213, 18, "Fixation probabilities relative to neutral", size: 10pt)
  let ox = 60
  let oy = 265
  let pw = 335
  let ph = 220
  // 灰色近中性带
  rect(ox + 4 / 10 * pw, oy - ph, ox + 6 / 10 * pw, oy, fill: rgb("#e8e8e8"), stroke: none)
  rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1pt))
  for (i, lab) in ("−4", "−2", "0", "2", "4").enumerate() {
    let x = ox + (i * 2 + 4) / 10 * pw
    ln((x, oy), (x, oy + 6), stroke: st(o, 1pt))
    txt(x, oy + 18, lab, size: 9pt)
  }
  for i in range(6) {
    let y = oy - i / 5 * ph
    ln((ox, y), (ox - 5, y), stroke: st(o, 1pt))
    txt(ox - 10, y, str(i), size: 9pt, anchor: "east", angle: 90deg)
  }
  txt(18, oy - ph / 2, "Probability × (2N)", size: 9pt, angle: 90deg)
  txt(ox + pw / 2, oy + 38, "Scaled selection: 2Ns", size: 9pt)
  let pts = ()
  for i in range(0, 201) {
    let x = -5 + i * 10 / 200
    let v = calc.ln(1 + calc.exp(x))
    pts.push((ox + (x + 5) / 10 * pw, oy - v / 5 * ph))
  }
  curve(pts, stroke: st(bl, 1.2pt))
  ln((ox, oy - 1 / 5 * ph), (ox + pw, oy - 1 / 5 * ph), stroke: st(rgb("#999999"), 0.7pt))
  txt(ox + 0.68 * pw, oy - 1 / 5 * ph + 14, "Neutral = 1/(2N)", size: 9pt)
  txt(ox + 0.33 * pw, oy - 0.68 * ph, "Nearly", size: 9pt)
  txt(ox + 0.33 * pw, oy - 0.62 * ph, "neutral", size: 9pt)
})
