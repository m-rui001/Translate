// 图 2.95 —— 等位基因轨迹：选择 s=1%(蓝) 与中性 s=0(灰)（500 次重复中的子集）
// 原图 802×477
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 802
#let H = 477
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let bl = rgb("#1010d0")
  let grey = rgb("#7a7a7a")
  txt(400, 22, "Allele trajectories: selected vs. neutral", size: 10.9pt, weight: "bold")
  let ox = 85
  let oy = 390
  let pw = 690
  let ph = 330
  rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1.4pt))
  for (i, lab) in ("0", "500", "1000", "1500", "2000", "2500").enumerate() {
    let x = ox + i / 5 * pw
    ln((x, oy), (x, oy + 8), stroke: st(o, 1.2pt))
    txt(x, oy + 26, lab, size: 9.3pt)
  }
  for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
    let y = oy - i / 5 * ph
    ln((ox, y), (ox - 8, y), stroke: st(o, 1.2pt))
    txt(ox - 14, y, lab, size: 9.3pt, anchor: "east", angle: 90deg)
  }
  txt(38, oy - ph / 2, "等位基因频率", size: 9.3pt, angle: 90deg)
  txt(ox + pw / 2, oy + 55, "generation", size: 9.3pt)
  let tx(g) = ox + g / 2500 * pw
  let ty(v) = oy - v * ph
  // 中性轨迹（灰色，15 条，围绕 0.3 随机游走）
  for j in range(1, 16) {
    let pts = ()
    let v = 0.3
    for i in range(0, 251) {
      if i == 0 { v = 0.3 }
      else {
        let step = (calc.sin(i * 0.9 + j * 2.3) + calc.sin(i * 1.7 + j * 1.1)) * 0.004
        v = calc.clamp(v + step, 0.02, 1.0)
      }
      if calc.rem(i, 2) == 0 { pts.push((tx(i * 10), ty(v))) }
    }
    curve(pts, stroke: st(grey, 0.7pt))
  }
  // 选择轨迹（蓝色 logistic）
  for j in range(1, 9) {
    let g0 = 300 + j * 110 + calc.rem(j * 53, 70)
    let s = 0.01
    let p0 = 0.006
    let pts = ()
    for i in range(0, 251) {
      let g = i * 10
      let base = p0 / (p0 + (1 - p0) * calc.exp(-s * (g - g0)))
      let nz = (calc.sin(g * 0.05 + j * 1.9) + calc.sin(g * 0.13 + j * 0.7)) * 0.012
      let v = calc.clamp(base + nz * calc.clamp(base * (1 - base) * 4, 0, 1), 0.0, 1.0)
      pts.push((tx(g), ty(v)))
    }
    curve(pts, stroke: st(bl, 0.9pt))
  }
  // 基线蓝色
  ln((tx(400), oy), (tx(2500), oy), stroke: st(bl, 0.9pt))
  txt(200, oy - 72, "Selected: s=1%", size: 10.1pt, fill: bl)
  txt(575, oy - 148, "Neutral: s=0", size: 10.1pt, fill: rgb("#555555"))
})
