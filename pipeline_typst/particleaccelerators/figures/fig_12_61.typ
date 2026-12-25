// =====================================================================
// 图 12.62  π、μ 和 π+μ 束流的平均动量（相对 250 MeV/c）
//            点：幸存的介子在光学元件出口处；平滑曲线：无损耗传播理论
// 原图：fig_12_61.png（213×134 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 134, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 134, fill: white, stroke: none)
  let x0 = 30
  let x1 = 208
  let y0 = 10
  let y1 = 114
  let SX(s) = x0 + s / 100 * (x1 - x0)
  let YP(p) = y1 - (p - 200) / 200 * (y1 - y0)
  let pi = ((0, 250), (20, 280), (40, 310), (60, 330), (80, 345), (100, 355))
  let mu = ((0, 250), (20, 255), (40, 262), (60, 268), (80, 272), (100, 276))
  let pimu = ((0, 250), (20, 262), (40, 270), (60, 275), (80, 279), (100, 283))
  curve(pi.map(p => (SX(p.at(0)), YP(p.at(1)))), stroke: st(ink, 0.9pt))
  curve(mu.map(p => (SX(p.at(0)), YP(p.at(1)))), stroke: st(ink, 0.9pt))
  curve(pimu.map(p => (SX(p.at(0)), YP(p.at(1)))), stroke: st(ink, 0.7pt, dash: "dashed"))
  for s in (0.5, 1, 3, 9, 15, 20, 30, 40, 50, 60, 70, 80, 90, 100) {
    let pp = 250 + 1.2 * s - 0.0015 * s * s
    let mm = 250 + 0.28 * s
    circle(SX(s), YP(pp), 1.6, fill: rgb("#c02020"), stroke: none)
    circle(SX(s), YP(mm), 1.6, fill: rgb("#1f4fa8"), stroke: none)
    circle(SX(s), YP((pp + mm) / 2), 1.4, fill: rgb("#2a8a3a"), stroke: none)
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100])) {
    ln((SX(s), y1), (SX(s), y1 - 4), stroke: 0.5pt)
    txt(SX(s), y1 + 9, l, size: 5pt)
  }
  for (p, l) in ((200, [200]), (250, [250]), (300, [300]), (350, [350])) {
    ln((x0, YP(p)), (x0 + 4, YP(p)), stroke: 0.5pt)
    txt(x0 - 3, YP(p), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 130, [s (m)], size: 5.8pt)
  txt(8, 62, [<p> (MeV/c)], size: 5pt, angle: -90deg)
  txt(x0 + 40, y0 + 14, [(π)], size: 6pt)
  txt(x0 + 40, y0 + 30, [(π+μ)], size: 6pt)
  txt(x0 + 40, y0 + 46, [(μ)], size: 6pt)
})
