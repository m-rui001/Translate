// 图 2.81 —— 适应性等位基因频率随时间变化：s=0.01(黑)、s=0.005(蓝)、s=−0.01(红)
// 原图 1799×631（两幅并列：起始频率 0.0001 与 0.2）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1799
#let H = 631
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let plot(ox, oy, pw, ph, p0, gens, title, xticks) = {
    txt(ox + pw / 2, 30, title, size: 15pt)
    rect(ox, oy - ph, ox + pw, oy, stroke: st(ink, 1.6pt))
    for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
      let y = oy - i / 5 * ph
      ln((ox - 8, y), (ox, y), stroke: st(ink, 1.2pt))
      txt(ox - 12, y, lab, size: 10pt, anchor: "east", angle: 90deg)
    }
    for (i, g) in xticks.enumerate() {
      let x = ox + g / gens * pw
      ln((x, oy), (x, oy + 6), stroke: st(ink, 1.2pt))
      txt(x, oy + 20, str(g), size: 10pt)
    }
    txt(ox - 62, oy - ph / 2, "等位基因频率", size: 11pt, angle: 90deg)
    txt(ox + pw / 2, oy + 44, "generation", size: 11pt)
    // logistic 曲线
    let sc(s) = {
      let pts = ()
      let n = 200
      let step = gens / (n - 1)
      for i in range(n) {
        let g = i * step
        let p = if s == 0 { p0 } else { p0 / (p0 + (1 - p0) * calc.exp(-s * g)) }
        pts.push((ox + g / gens * pw, oy - p * ph))
      }
      pts
    }
    curve(sc(0.01), stroke: st(ink, 1.4pt))
    curve(sc(0.005), stroke: st(rgb("#1a2ae0"), 1.4pt), fill: none)
    curve(sc(-0.01), stroke: st(rgb("#e02a2a"), 1.4pt), fill: none)
    txt(ox + pw * 0.25, oy - ph * 0.86, "s = 0.01", size: 12pt)
    txt(ox + pw * 0.55, oy - ph * 0.54, "s = 0.005", size: 12pt, fill: rgb("#1a2ae0"))
    txt(ox + pw * 0.50, oy - ph * 0.10, "s = −0.01", size: 12pt, fill: rgb("#e02a2a"))
  }
  plot(110, 520, 650, 390, 0.0001, 6200, "Starting frequency=0.0001", (0, 1000, 2000, 3000, 4000, 5000, 6000))
  plot(1000, 520, 650, 390, 0.2, 2100, "Starting frequency=0.2", (0, 500, 1000, 1500, 2000))
})
