// =====================================================================
// 图 12.4  1e-7 损耗边界包络：水平 x(s)（上）与垂直 y(s)（下）
// 原图：fig_12_3.png（884×656 px），三种情况：1 线性、3（OH/OV 八极）、5
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(884, 656, wcm: 14.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Courier New", "DejaVu Sans Mono"), size: 7pt, lang: "en")

#context canvas({
  rect(0, 0, 884, 656, fill: white, stroke: none)
  let x0 = 85
  let x1 = 882
  let y0 = 8
  let y1 = 590
  let SX(s) = x0 + s / 24 * (x1 - x0)
  let YY(v) = y1 - (v + 0.22) / 0.44 * (y1 - y0)

  txt(78, 14, [Horiz. env.], size: 8pt, anchor: "left")
  txt(78, 30, [垂直包络], size: 8pt, anchor: "left")
  ln((818, 14), (850, 14), stroke: 1pt)
  txt(818, 28, [1], size: 7pt)
  ln((818, 30), (850, 30), stroke: st(ink, 1pt, dash: "dashed"))
  txt(830, 44, [3], size: 7pt)
  ln((818, 46), (850, 46), stroke: st(ink, 1pt, dash: "dotted"))
  txt(842, 60, [5], size: 7pt)

  // 水平包络：三组镜像曲线（上正下负）
  let upper = ((0, 0.06), (1, 0.12), (2, 0.16), (3, 0.15), (4, 0.11), (5, 0.10), (7, 0.10), (9, 0.16),
               (11, 0.10), (13, 0.12), (14, 0.18), (15, 0.14), (16, 0.08), (18, 0.07), (20, 0.06), (24, 0.05))
  let lower = ((0, -0.06), (1, -0.10), (2, -0.16), (3, -0.15), (4, -0.10), (5, -0.11), (7, -0.10), (9, -0.17),
               (11, -0.10), (13, -0.13), (14, -0.20), (15, -0.15), (16, -0.08), (18, -0.07), (20, -0.06), (24, -0.05))
  for (j, dash) in ((0, none), (1, "dashed"), (2, "dotted")) {
    let sc = 1 + j * 0.14
    curve(upper.map(p => (SX(p.at(0)), YY(p.at(1) * sc))), stroke: st(ink, 0.9pt, dash: dash))
    curve(lower.map(p => (SX(p.at(0)), YY(p.at(1) * (1 + j * 0.20)))), stroke: st(ink, 0.9pt, dash: dash))
  }
  // 磁铁布局条带
  let mags = ((0.5, 1.0, [Q1]), (1.2, 1.8, [Q2]), (2.1, 2.5, [OV]), (2.8, 3.3, [Q3]),
              (3.8, 4.2, [OH]), (4.7, 5.3, [Q4]), (5.5, 6.0, [Q5]), (6.8, 7.2, [Q6]),
              (7.5, 8.4, [QX]), (9.0, 9.5, [Q7]), (10.5, 12.5, [偏转磁铁]))
  for m in mags {
    rect(SX(m.at(0)), y1 + 10, SX(m.at(1)), y1 + 44, fill: rgb("#c8c8c8"), stroke: st(ink, 0.8pt))
    txt((SX(m.at(0)) + SX(m.at(1))) / 2, y1 + 62, m.at(2), size: 6pt)
  }
  ln((x0, y1 + 48), (x1, y1 + 48), stroke: 0.6pt)

  rect(x0, y0, x1, y1, fill: none, stroke: 1pt)
  for i in range(0, 13) {
    let s = i * 2
    ln((SX(s), y1), (SX(s), y1 - 8), stroke: 0.8pt)
    txt(SX(s), y1 - 18, str(s), size: 8pt)
  }
  for (v, l) in ((-0.2, [-0.2]), (-0.1, [-0.1]), (0.0, [0.0]), (0.1, [0.1]), (0.2, [0.2])) {
    ln((x0, YY(v)), (x0 + 8, YY(v)), stroke: 0.8pt)
    txt(x0 - 8, YY(v), l, size: 8pt, anchor: "right")
  }
  txt(450, 630, [s (m)], size: 9pt)
})
