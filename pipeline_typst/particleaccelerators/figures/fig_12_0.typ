// =====================================================================
// 图 12.1  扩束器（含 OH/OV 非线性透镜）的线性束流包络
// 原图：fig_12_0.png（887×578 px，BETA-LNS 输出风格）
// 上：水平包络 sqrt(βx εx)；下：垂直包络；底部为磁铁布局与名称。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(887, 578, wcm: 15)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Courier New", "DejaVu Sans Mono"), size: 7pt, lang: "en")

#context canvas({
  rect(0, 0, 887, 578, fill: white, stroke: none)
  let x0 = 92
  let x1 = 885
  let y0 = 4
  let y1 = 515
  let SX(s) = x0 + s / 9.5 * (x1 - x0)
  let YY(v) = y1 - (v + 0.13) / 0.25 * (y1 - y0)

  txt(92, 36, [β-LNS v5.10   /01/10/99/  15-Jan-02 13:01:39], size: 8pt, anchor: "left")
  txt(780, 84, [β], size: 8pt)
  txt(796, 84, [x], size: 8pt)
  txt(820, 84, [β], size: 8pt)
  txt(836, 84, [y], size: 8pt)
  ln((780, 92), (796, 92), stroke: st(rgb("#1f4fa8"), 1pt))
  ln((820, 92), (836, 92), stroke: st(rgb("#c02020"), 1pt))

  // 水平包络（蓝，上）与垂直包络（红，下）
  let hpts = ((0, 0.055), (0.5, 0.07), (1.2, 0.095), (2.0, 0.105), (2.4, 0.085), (3.0, 0.10),
              (4.0, 0.085), (4.6, 0.11), (5.2, 0.08), (6.0, 0.05), (7.0, 0.04), (8.0, 0.03), (9.0, 0.025))
  let vpts = ((0, -0.05), (0.5, -0.06), (1.2, -0.075), (2.0, -0.08), (2.4, -0.06), (3.0, -0.07),
              (4.0, -0.055), (4.6, -0.07), (5.2, -0.05), (6.0, -0.035), (7.0, -0.03), (8.0, -0.02), (9.0, -0.015))
  curve(hpts.map(p => (SX(p.at(0)), YY(p.at(1)))), stroke: st(rgb("#1f4fa8"), 1.2pt))
  curve(vpts.map(p => (SX(p.at(0)), YY(p.at(1)))), stroke: st(rgb("#c02020"), 1.2pt))
  curve(hpts.map(p => (SX(p.at(0)), YY(-p.at(1)))), stroke: st(rgb("#1f4fa8"), 0.7pt, dash: "dashed"))
  curve(vpts.map(p => (SX(p.at(0)), YY(-p.at(1)))), stroke: st(rgb("#c02020"), 0.7pt, dash: "dashed"))

  // 磁铁框（底部）与名称
  let mags = ((0.32, 0.55, [Q1]), (0.62, 0.85, [Q2]), (0.9, 1.2, [OV]), (1.5, 1.8, [Q3]),
              (2.0, 2.25, [OH]), (2.55, 2.85, [Q4]), (2.95, 3.2, [Q5]), (4.35, 4.6, [Q6]),
              (4.7, 4.95, [Q7]), (5.15, 5.75, [偏转磁铁]))
  for m in mags {
    rect(SX(m.at(0)), y1 + 8, SX(m.at(1)), y1 + 42, fill: rgb("#c8c8c8"), stroke: st(ink, 0.8pt))
    txt((SX(m.at(0)) + SX(m.at(1))) / 2, y1 + 62, m.at(2), size: 7pt)
  }
  ln((x0, y1 + 46), (x1, y1 + 46), stroke: 0.6pt)

  // 轴框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 1pt)
  for i in range(0, 10) {
    let s = i
    ln((SX(s), y1), (SX(s), y1 - 8), stroke: 0.8pt)
    txt(SX(s), y1 - 18, str(s), size: 8pt)
  }
  for (v, l) in ((-0.1, [-0.1]), (-0.05, [-0.05]), (0.0, [0.0]), (0.05, [0.05]), (0.1, [0.1])) {
    ln((x0, YY(v)), (x0 + 8, YY(v)), stroke: 0.8pt)
    txt(x0 - 8, YY(v), l, size: 8pt, anchor: "right")
  }
  txt(400, 550, [s (m)], size: 9pt)
  txt(40, 260, [x, y (m)], size: 9pt, angle: -90deg)
})
