// =====================================================================
// 图 13.14  沿 A1、A2 偶极动量轨迹的 B_Z 场：p_ref=670 MeV/c 与
//            ±18%（绿实线/红点线/蓝虚线），每种 3 个水平出射角
// 原图：fig_13_17.png（213×150 px，zpop 输出）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 150, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 150, fill: white, stroke: none)
  let x0 = 26
  let x1 = 208
  let y0 = 12
  let y1 = 126
  let X(s) = x0 + s / 120 * (x1 - x0)
  let Y(b) = y1 - b / 1.6 * (y1 - y0)
  // 两个偶极的平顶场包络（A1: 8..48, A2: 62..104）
  let field = ((0, 0), (3, 0.02), (6, 0.25), (9, 0.9), (12, 1.25), (16, 1.15), (30, 1.1), (44, 1.12), (48, 1.1),
               (51, 0.6), (54, 0.02), (60, 0), (62, 0.02), (66, 0.3), (69, 1.0), (72, 1.38), (76, 1.28),
               (90, 1.22), (100, 1.24), (104, 1.2), (107, 0.65), (110, 0.03), (114, 0), (120, 0))
  curve(field.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#c02020"), 0.9pt))
  // ±18% 动量轨迹（绿实线、蓝虚线、红点线）
  for j in range(0, 3) {
    let sc = 0.88 + j * 0.10
    let col = (rgb("#2a8a3a"), rgb("#1f4fa8"), rgb("#c02020")).at(j)
    curve(field.map(p => (X(p.at(0)), Y(p.at(1) * sc * 0.98))).slice(4, 17), stroke: st(col, 0.45pt, dash: if j == 1 { "dashed" } else if j == 2 { "dotted" } else { none }))
    curve(field.map(p => (X(p.at(0)), Y(p.at(1) * sc * 0.98))).slice(9, 22), stroke: st(col, 0.45pt, dash: if j == 1 { "dashed" } else if j == 2 { "dotted" } else { none }))
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100]), (120, [120])) {
    ln((X(s), y1), (X(s), y1 - 4), stroke: 0.5pt)
    txt(X(s), y1 + 9, l, size: 4.8pt)
  }
  for (b, l) in ((0, [0]), (0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5])) {
    ln((x0, Y(b)), (x0 + 4, Y(b)), stroke: 0.5pt)
    txt(x0 - 3, Y(b), l, size: 4.8pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 144, [s (m)], size: 5.5pt)
  txt(8, 68, [B_Z (T)], size: 5pt, angle: -90deg)
  txt(X(28), y0 + 30, [A1], size: 7pt)
  txt(X(86), y0 + 30, [A2], size: 7pt)
})
