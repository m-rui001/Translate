// 图 2.121 —— 中性变异水平随重组率的变化：A. d_neu B. θ_neu C. P_neu = θ_neu/d_neu
// 原图 902×2748，三面板（橙色小点 + 黑色滑动平均大点）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 902
#let H = 2748
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let org = rgb("#f0a060")
  let panel(oytop, title, ylab, ymax, yticks, yexp, curveFn, fact) = {
    let ox = 130
    let pw = 680
    let ph = 700
    txt(ox + pw / 2, oytop - 30, title, size: 9.1pt)
    rect(ox, oytop, ox + pw, oytop + ph, stroke: st(o, 1pt))
    let tx(x) = ox + x / 5.2 * pw
    let ty(v) = oytop + ph - v / ymax * ph
    for i in range(6) {
      let x = tx(i)
      ln((x, oytop + ph), (x, oytop + ph + 8), stroke: st(o, 1pt))
      txt(x, oytop + ph + 24, str(i), size: 6pt)
    }
    for (i, lab) in yticks.enumerate() {
      let v = i / (yticks.len() - 1) * ymax
      let y = ty(v)
      ln((ox, y), (ox - 8, y), stroke: st(o, 1pt))
      txt(ox - 14, y, lab, size: 6pt, anchor: "east", angle: 90deg)
    }
    txt(ox + pw / 2, oytop + ph + 60, "Recombination Rate (cM/Mb)", size: 7.1pt)
    txt(60, oytop + ph / 2, ylab, size: 7.1pt, angle: 90deg)
    if yexp != "" { txt(ox + 10, oytop + 20, yexp, size: 6pt) }
    // 散点（确定性伪随机，三角形分布，密度随重组率降低）
    for i in range(2600) {
      let u = calc.rem(i * 7919, 10007) / 10007.0
      let v = calc.rem(i * 104729, 10007) / 10007.0
      let x = calc.pow(u, 1.6) * 4.8 + 0.05
      let mean = curveFn(x)
      let spread = (0.55 * mean) * calc.pow(calc.rem(i * 37, 100) / 100.0, 2.5)
      let sign = if calc.rem(i * 11, 2) == 0 { 1 } else { -1 }
      let val = mean + sign * spread * 0.9
      if val > 0 and val < ymax {
        circle(tx(x), ty(val), 1.1, fill: org, stroke: none)
      }
    }
    // 黑色滑动平均大点
    for i in range(0, 46) {
      let x = 0.12 + i * 0.092
      if x > 4.4 { continue }
      let v = curveFn(x) * (1 + 0.02 * calc.sin(i * 1.9))
      circle(tx(x), ty(calc.clamp(v, 0, ymax)), 6.5, fill: o, stroke: none)
    }
  }
  // A
  panel(60, "A", "Level of neutral divergence, d$_{neu}$", 0.04, ("0", "0.005", "0.010", "0.015", "0.035", "0.040", "0.045"), "", x => 0.0298 * (1 - calc.exp(-x / 0.45)) + 0.009, "")
  // B
  panel(970, "B", "Level of neutral polymorphism, θ$_{neu}$", 3.0, ("0", "0.5", "1", "1.5", "2", "2.5", "3"), "×10⁻³", x => 0.95 * (1 - calc.exp(-x / 0.35)) + 0.45, "")
  // C
  panel(1880, "C", "Level of neutral polymorphism, P$_{neu}$ = θ$_{neu}$/d$_{neu}$", 0.25, ("0", "0.05", "0.1", "0.15", "0.2", "0.25"), "", x => 0.078 * (1 - calc.exp(-x / 0.35)) + 0.04, "")
})
