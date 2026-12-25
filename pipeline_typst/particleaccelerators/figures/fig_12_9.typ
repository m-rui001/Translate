// =====================================================================
// 图 12.10  π 介子束在 60 m 飞行距离内的平均动量（式 12.18）
// 原图：fig_12_9.png（213×137 px）：上（π）、中（π+μ）、下（μ）三条曲线
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 137, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 137, fill: white, stroke: none)
  let x0 = 28
  let x1 = 208
  let y0 = 10
  let y1 = 116
  let SX(s) = x0 + s / 60 * (x1 - x0)
  let YP(p) = y1 - (p - 200) / 400 * (y1 - y0)

  // 三条平均动量曲线
  let pi = ((0, 300), (5, 320), (12, 345), (20, 365), (30, 388), (40, 402), (50, 412), (60, 420))
  let pimu = ((0, 300), (5, 290), (12, 278), (20, 270), (30, 262), (40, 258), (50, 254), (60, 252))
  let mu = ((0, 240), (5, 246), (12, 255), (20, 262), (30, 268), (45, 274), (60, 278))
  curve(pi.map(p => (SX(p.at(0)), YP(p.at(1)))), stroke: st(ink, 0.8pt))
  curve(pimu.map(p => (SX(p.at(0)), YP(p.at(1)))), stroke: st(ink, 0.8pt))
  curve(mu.map(p => (SX(p.at(0)), YP(p.at(1)))), stroke: st(ink, 0.8pt))
  txt(SX(28), YP(402), [(π)], size: 7pt)
  txt(SX(28), YP(262), [(π+μ)], size: 7pt)
  txt(SX(28), YP(292), [(μ)], size: 7pt)

  rect(x0, y0, x1, y1, fill: none, stroke: 1pt)
  for (s, l) in ((0, [0]), (20, [20]), (40, [40]), (60, [60])) {
    ln((SX(s), y1), (SX(s), y1 - 5), stroke: 0.7pt)
    txt(SX(s), y1 + 10, l, size: 6pt)
  }
  for (p, l) in ((200, [200]), (300, [300]), (400, [400])) {
    ln((x0, YP(p)), (x0 + 5, YP(p)), stroke: 0.7pt)
    txt(x0 - 3, YP(p), l, size: 6pt, anchor: "right")
  }
  txt(x1 - 10, y0 + 8, [p (MeV/c)], size: 6.5pt, anchor: "right")
  txt((x0 + x1) / 2, 132, [s (m)], size: 7pt)
})
