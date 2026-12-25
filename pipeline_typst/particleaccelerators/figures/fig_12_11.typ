// =====================================================================
// 图 12.12  左：沿衰变通道的 μ 子动量密度（式 12.21）；
//            右：沿收集通道不同距离的 s 截面
// 原图：fig_12_11.png（327×116 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(327, 116, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.6pt, lang: "en")

#context canvas({
  rect(0, 0, 327, 116, fill: white, stroke: none)
  // ---- 左：沿衰变通道 ----
  let x0 = 24
  let x1 = 160
  let y0 = 8
  let y1 = 96
  let X(s) = x0 + s / 30 * (x1 - x0)
  let Y(v) = y1 - v * (y1 - y0)
  let curves1 = (
    (0.8, rgb("#c02020")), (0.62, rgb("#2a4ac0")), (0.48, rgb("#2a9a3a")), (0.36, rgb("#c07a10")),
  )
  for (amp, col) in curves1 {
    let pts = ((0, 0.0), (2, amp * 0.3), (5, amp * 0.7), (10, amp * 0.95), (15, amp), (20, amp * 0.9),
               (25, amp * 0.68), (30, amp * 0.45))
    curve(pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(col, 0.6pt))
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
  for (s, l) in ((0, [0]), (10, [10]), (20, [20]), (30, [30])) {
    ln((X(s), y1), (X(s), y1 - 4), stroke: 0.4pt)
    txt(X(s), y1 + 9, l, size: 4.2pt)
  }
  txt((x0 + x1) / 2, 113, [s (m)], size: 4.8pt)
  txt(5, 48, [g(pμ)], size: 4.4pt, angle: -90deg)

  // ---- 右：不同 s 的截面 ----
  let rx0 = 186
  let rx1 = 322
  let ry0 = 8
  let ry1 = 96
  let PX(p) = rx0 + p / 420 * (rx1 - rx0)
  let PY(v) = ry1 - v * (ry1 - ry0)
  for (j, s) in ((0, 5), (1, 10), (2, 20), (3, 30)) {
    let sc = 0.9 - j * 0.16
    let pts = ()
    for i in range(0, 25) {
      let p = i / 24 * 400
      let val = sc * (if p < 180 { 0.75 + 0.1 * (p / 180) } else { 0.85 * calc.exp(-(p - 180) / 110) + 0.04 })
      pts.push((PX(p), PY(val)))
    }
    curve(pts, stroke: st(if j == 0 { rgb("#c02020") } else { ink }, 0.6pt))
  }
  rect(rx0, ry0, rx1, ry1, fill: none, stroke: 0.5pt)
  for (p, l) in ((0, [0]), (100, [100]), (200, [200]), (300, [300]), (400, [400])) {
    ln((PX(p), ry1), (PX(p), ry1 - 4), stroke: 0.4pt)
    txt(PX(p), ry1 + 9, l, size: 4.2pt)
  }
  txt((rx0 + rx1) / 2, 113, [pμ (MeV/c)], size: 4.8pt)
  txt(rx0 - 12, 48, [g(pμ)], size: 4.4pt, angle: -90deg)
})
