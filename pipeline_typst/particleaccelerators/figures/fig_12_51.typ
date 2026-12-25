// =====================================================================
// 图 12.52  蒙特卡罗模拟（标记）π 与 μ 束在 60 m 内的平均动量；
//            实线为式（12.18）理论曲线
// 原图：fig_12_51.png（213×143 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 143, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#let mark(cx, cy, kind, col) = {
  if kind == "sq" { rect(cx - 2.2, cy - 2.2, cx + 2.2, cy + 2.2, fill: col, stroke: none) }
  else { circle(cx, cy, 2.2, fill: col, stroke: none) }
}

#context canvas({
  rect(0, 0, 213, 143, fill: white, stroke: none)
  let x0 = 30
  let x1 = 208
  let y0 = 10
  let y1 = 122
  let SX(s) = x0 + s / 60 * (x1 - x0)
  let YP(p) = y1 - (p - 230) / 130 * (y1 - y0)
  let pi = ((0, 300), (10, 330), (20, 356), (30, 378), (40, 395), (50, 408), (60, 418))
  let mu = ((0, 240), (10, 255), (20, 265), (30, 272), (40, 277), (50, 281), (60, 284))
  curve(pi.map(p => (SX(p.at(0)), YP(p.at(1)))), stroke: st(ink, 0.9pt))
  curve(mu.map(p => (SX(p.at(0)), YP(p.at(1)))), stroke: st(ink, 0.9pt))
  for s in (2, 6, 10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60) {
    let pt = 300 + 2.0 * s - 0.0005 * s * s * 0.15 + 0.08 * s
    let mt = 240 + 0.75 * s
    mark(SX(s), YP(pt), "sq", rgb("#c02020"))
    mark(SX(s), YP(mt), "dot", rgb("#1f4fa8"))
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (20, [20]), (40, [40]), (60, [60])) {
    ln((SX(s), y1), (SX(s), y1 - 4), stroke: 0.5pt)
    txt(SX(s), y1 + 9, l, size: 5pt)
  }
  for (p, l) in ((250, [250]), (300, [300]), (350, [350])) {
    ln((x0, YP(p)), (x0 + 4, YP(p)), stroke: 0.5pt)
    txt(x0 - 3, YP(p), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 139, [s (m)], size: 5.8pt)
  txt(8, 68, [<p> (MeV/c)], size: 5pt, angle: -90deg)
  txt(x0 + 6, y0 + 14, [(π)], size: 6pt)
  txt(x0 + 6, y0 + 30, [(μ)], size: 6pt)
})
