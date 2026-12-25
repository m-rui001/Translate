// 图 3.83 —— Mal'ta 与 CEU 的祖源协方差随遗传距离的衰减（拟合指数曲线）
// 原图 1200×1010
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1200
#let H = 1010
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#1a1aa8")
  let pink = rgb("#f07a80")
  txt(600, 40, "Mal'ta：24,935 ± 4851 年", size: 11.8pt, weight: "bold")
  let ox = 150
  let oy = 880
  let pw = 960
  let ph = 760
  // 绘图区域
  let tx(d) = ox + d * pw
  let ty(v) = oy - (v + 0.012) / 0.085 * ph
  rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1.2pt))
  for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
    let x = tx(i * 0.2)
    ln((x, oy), (x, oy + 10), stroke: st(o, 1.4pt))
    txt(x, oy + 40, lab, size: 9.6pt)
  }
  for (i, lab) in ("0.00", "0.02", "0.04", "0.06").enumerate() {
    let y = ty(i * 0.02)
    ln((ox, y), (ox - 10, y), stroke: st(o, 1.4pt))
    txt(ox - 25, y, lab, size: 8.9pt, anchor: "east", angle: 90deg)
  }
  txt(50, oy - ph / 2, "祖源协方差", size: 9.6pt, angle: 90deg)
  txt(ox + pw / 2, oy + 105, "遗传距离（cM）", size: 10.4pt)
  // 红点（Mal'ta）大量散点
  for i in range(900) {
    let d = calc.pow(calc.rem(i * 7919, 10007) / 10007.0, 1.4) * 1.0
    let u = calc.rem(i * 104729, 10007) / 10007.0 - 0.5
    let base = 0.011 * calc.exp(-d / 0.14) + 0.0028
    let spread = (0.004 + 0.03 * calc.exp(-d / 0.13)) * (calc.rem(i * 37, 100) / 100.0 - 0.5) * 2
    let v = base + spread
    if v > -0.011 and d > 0.005 {
      circle(tx(d), ty(v), 4.5, fill: pink, stroke: none)
    }
  }
  // 蓝点（CEU）
  for i in range(500) {
    let d = calc.pow(calc.rem(i * 613, 997) / 997.0, 1.7) * 0.99 + 0.005
    let u = calc.rem(i * 733, 991) / 991.0 - 0.5
    let base = 0.037 * calc.exp(-d / 0.042) + 0.0002
    let v = base + u * (0.0015 + 0.006 * calc.exp(-d / 0.05))
    circle(tx(d), ty(v), 4.5, fill: blue, stroke: none)
  }
  // 拟合曲线
  let ptsP = ()
  let ptsB = ()
  for i in range(0, 101) {
    let d = i / 100
    ptsP.push((tx(d), ty(0.011 * calc.exp(-d / 0.14) + 0.0028)))
    ptsB.push((tx(d), ty(0.037 * calc.exp(-d / 0.042) + 0.0002)))
  }
  curve(ptsP, stroke: st(rgb("#c05050"), 1.6pt))
  curve(ptsB, stroke: st(blue, 1.6pt))
  // 图例框
  rect(560, 70, 1100, 190, fill: white, stroke: st(o, 1pt))
  ln((590, 110), (660, 110), stroke: st(blue, 3pt))
  txt(680, 110, "CEU：47,236 ± 4339 年", size: 8.9pt, anchor: "west")
  ln((590, 165), (660, 165), stroke: st(pink, 3pt))
  txt(680, 165, "Mal'ta：22,301 ± 2169 年", size: 8.9pt, anchor: "west")
})
