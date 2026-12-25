// 图 2.125 —— 多样性水平随最近非同义替换距离的变化（在 0 cM 处尖峰式下降）
// 原图 1252×676
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1252
#let H = 676
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let grd = rgb("#8a8a8a")
  let obs = rgb("#1f4a55")
  let pred = rgb("#f0a020")
  let ox = 160
  let oy = 560
  let pw = 1040
  let ph = 460
  rect(ox, oy - ph, ox + pw, oy, stroke: st(grd, 1.2pt))
  let tx(d) = ox + (d + 0.42) / 0.84 * pw
  let ty(v) = oy - (v - 0.82) / 0.30 * ph
  for (i, lab) in ("−0.4", "−0.2", "0.0", "0.2", "0.4").enumerate() {
    let d = (i - 2) * 0.2
    let x = tx(d)
    ln((x, oy - ph), (x, oy), stroke: st(rgb("#dddddd"), 0.8pt))
    ln((x, oy), (x, oy + 7), stroke: st(o, 1pt))
    txt(x, oy + 34, lab, size: 10.1pt)
  }
  for (i, lab) in ("0.9", "1.0", "1.1").enumerate() {
    let y = ty(0.9 + i * 0.1)
    ln((ox, y), (ox + pw, y), stroke: st(rgb("#dddddd"), 0.8pt))
    ln((ox, y), (ox - 8, y), stroke: st(o, 1pt))
    txt(ox - 16, y, lab, size: 10.1pt, anchor: "east")
  }
  txt(50, oy - ph / 2, "diversity level (π/π̄)", size: 11pt, angle: 90deg)
  txt(ox + pw / 2, oy + 88, "distance to nearest NS substitution (cM)", size: 11.8pt)
  // 曲线：在 |d| 处平滑底 + 0 处尖谷
  let f(d, seed) = {
    let base = 1.0 + 0.035 * calc.sin(d * 95 + seed) + 0.025 * calc.sin(d * 37 + seed * 2) + 0.02 * calc.sin(d * 17 + seed * 3)
    let dip = -0.14 * calc.exp(-calc.pow(d / 0.012, 2)) - 0.02 * calc.exp(-calc.pow(d / 0.09, 2))
    let slope = 0.02 * d
    return base + dip + slope
  }
  for (seed, col, lw, noise) in ((0.4, obs, 1.4pt, 0.03), (1.2, pred, 1.8pt, 0.004)) {
    let pts = ()
    let n = 420
    for i in range(n) {
      let d = -0.41 + 0.82 * i / (n - 1)
      pts.push((tx(d), ty(calc.clamp(f(d, seed) + noise * calc.sin(d * 420 + seed), 0.82, 1.12))))
    }
    curve(pts, stroke: st(col, lw))
  }
  // 图例
  rect(880, 400, 1160, 530, fill: white, stroke: st(rgb("#cccccc"), 0.8pt))
  ln((900, 440), (950, 440), stroke: st(obs, 2pt)); txt(965, 440, "observed", size: 11pt, anchor: "west")
  ln((900, 495), (950, 495), stroke: st(pred, 2pt)); txt(965, 495, "predicted", size: 11pt, anchor: "west")
})
