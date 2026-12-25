// =====================================================================
// 图 12.54  μ 子动量密度（dpμ, p_ref=250 MeV/c）蒙特卡罗模拟
//            不同截面 s = 10, 20, 40 m 的分布
// 原图：fig_12_53.png（256×159 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 159, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 159, fill: white, stroke: none)
  let x0 = 30
  let x1 = 248
  let y0 = 12
  let y1 = 134
  let X(p) = x0 + (p + 1.2) / 2.4 * (x1 - x0)
  let Y(v) = y1 - v / 1.05 * (y1 - y0)
  let sets = (
    ((0.0, rgb("#1f4fa8")), 0.0, 0.20, 0.90, 0.42),
    ((0.0, rgb("#c02020")), 0.35, 0.45, 0.62, 0.75),
    ((0.0, rgb("#2a8a3a")), 0.15, 0.95, 0.42, 0.85),
    ((0.0, ink), 0.05, 1.35, 0.30, 0.9),
  )
  for (styl, c, mu0, sig, amp) in sets {
    let col = styl.at(1)
    let pts = ()
    for i in range(0, 41) {
      let p = -1.2 + i * 2.4 / 40
      let val = amp * calc.exp(-((p - mu0) * (p - mu0)) / (2 * sig * sig))
      pts.push((X(p), Y(val)))
    }
    curve(pts, stroke: st(col, 0.8pt))
    for i in range(2, 40).filter(v => calc.rem(v, 4) == 0) {
      let p = -1.2 + i * 2.4 / 40
      let val = amp * calc.exp(-((p - mu0) * (p - mu0)) / (2 * sig * sig))
      circle(X(p), Y(val), 1.6, fill: col, stroke: none)
    }
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (p, l) in ((-1.0, [-1.0]), (-0.5, [-0.5]), (0.0, [0.0]), (0.5, [0.5]), (1.0, [1.0])) {
    ln((X(p), y1), (X(p), y1 - 4), stroke: 0.5pt)
    txt(X(p), y1 + 9, l, size: 5pt)
  }
  txt((x0 + x1) / 2, 154, [dpμ / p\_参考], size: 5.8pt)
  txt(8, 73, [g(pμ) (任意)], size: 5pt, angle: -90deg)
  txt(x0 + 4, y0 + 10, [p\_参考 = 250 MeV/c], size: 4.8pt, anchor: "left")
})
