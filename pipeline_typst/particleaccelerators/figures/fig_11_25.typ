// =====================================================================
// 图 11.23  6.622 GeV（左）与 21.164 GeV（右）的光学函数（逐步射线追踪）
// 原图：fig_11_25.png（326×115 px，左右两个小面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 115, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.8pt, lang: "en")

#let panel(x0, x1, e, scale) = {
  let y0 = 14
  let y1 = 100
  rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
  let X(s) = x0 + s / 4.0 * (x1 - x0)
  // βx（蓝）、βy（红）、Dx（绿虚线）
  let bx = ((0, 20 * scale), (0.2, 55 * scale), (0.5, 40 * scale), (0.8, 26 * scale), (1.0, 20 * scale),
            (1.2, 38 * scale), (1.5, 52 * scale), (1.8, 40 * scale), (2.0, 18 * scale),
            (2.2, 36 * scale), (2.5, 58 * scale), (2.8, 42 * scale), (3.0, 20 * scale),
            (3.2, 44 * scale), (3.5, 60 * scale), (3.8, 38 * scale), (4.0, 22 * scale))
  let by = ((0, 42 * scale), (0.2, 30 * scale), (0.5, 46 * scale), (0.8, 62 * scale), (1.0, 48 * scale),
            (1.2, 30 * scale), (1.5, 22 * scale), (1.8, 40 * scale), (2.0, 56 * scale),
            (2.2, 38 * scale), (2.5, 24 * scale), (2.8, 42 * scale), (3.0, 60 * scale),
            (3.2, 44 * scale), (3.5, 26 * scale), (3.8, 38 * scale), (4.0, 52 * scale))
  let dx = ((0, 20), (0.3, 35), (0.6, 20), (0.9, 10), (1.2, 25), (1.6, 40), (2.0, 22),
            (2.4, 12), (2.8, 30), (3.2, 42), (3.6, 24), (4.0, 16))
  curve(bx.map(p => (X(p.at(0)), y1 - p.at(1) / 80 * (y1 - y0))), stroke: st(rgb("#1f4fa8"), 0.8pt))
  curve(by.map(p => (X(p.at(0)), y1 - p.at(1) / 80 * (y1 - y0))), stroke: st(rgb("#c02020"), 0.8pt))
  curve(dx.map(p => (X(p.at(0)), y1 - p.at(1) / 80 * (y1 - y0))), stroke: st(rgb("#2a9a3a"), 0.7pt, dash: "dashed"))
  txt((x0 + x1) / 2, 5, e, size: 6pt)
  txt((x0 + x1) / 2, 112, [s (m)], size: 5pt)
  for i in range(0, 5) {
    let s = i
    ln((X(s), y1), (X(s), y1 - 3), stroke: 0.4pt)
    txt(X(s), y1 + 8, str(s), size: 4pt)
  }
}
#context canvas({
  rect(0, 0, 326, 115, fill: white, stroke: none)
  panel(20, 160, [6.622 GeV], 0.85)
  panel(182, 322, [21.164 GeV], 0.75)
  txt(7, 55, [β (m)], size: 5pt, angle: -90deg)
})
