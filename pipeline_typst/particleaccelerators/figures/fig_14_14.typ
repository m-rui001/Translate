// =====================================================================
// 图 14.14  180° 均匀场偶极子焦点处的像差曲线：二阶(六极)像差
//            Y ∝ T² 的典型弯曲非线性
// 原图：fig_14_14.png（256×174 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 174, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 174, fill: white, stroke: none)
  let x0 = 34
  let x1 = 248
  let y0 = 16
  let y1 = 148
  let X(t) = x0 + (t + 20) / 40 * (x1 - x0)
  let Y(v) = y1 - (v + 0.6) / 1.2 * (y1 - y0)
  ln((x0, Y(0)), (x1, Y(0)), stroke: st(gray, 0.4pt, dash: "dashed"))
  // 线性聚焦关系（理想）
  ln((X(-18), Y(-0.42)), (X(18), Y(0.42)), stroke: st(gray, 0.6pt, dash: "dashed"))
  // 二阶像差曲线：Y = a T + b T²
  let pts = ()
  for i in range(0, 41) {
    let t = -18 + i * 36 / 40
    let v = 0.024 * t + 0.0011 * t * t
    pts.push((X(t), Y(v)))
  }
  curve(pts, stroke: st(rgb("#1f4fa8"), 0.9pt))
  // 散点（measuring points）
  for i in range(0, 21) {
    let t = -17 + i * 34 / 20
    let v = 0.024 * t + 0.0011 * t * t + 0.012 * calc.sin(i * 1.3)
    circle(X(t), Y(v), 1.6, fill: rgb("#c02020"), stroke: none)
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (t, l) in ((-20, [-20]), (-10, [-10]), (0, [0]), (10, [10]), (20, [20])) {
    ln((X(t), y1), (X(t), y1 - 4), stroke: 0.5pt)
    txt(X(t), y1 + 9, l, size: 4.8pt)
  }
  for (v, l) in ((-0.4, [-0.4]), (0.0, [0.0]), (0.4, [0.4])) {
    ln((x0, Y(v)), (x0 + 4, Y(v)), stroke: 0.5pt)
    txt(x0 - 3, Y(v), l, size: 4.8pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 168, [T (mrad)], size: 5.5pt)
  txt(9, 82, [Y (cm)], size: 5.5pt, angle: -90deg)
  txt(x0 + 4, y0 + 10, [Y = a T + b T²], size: 5pt, anchor: "left")
  txt(x0 + 4, y0 + 26, [— real], size: 4.5pt, fill: rgb("#1f4fa8"), anchor: "left")
  txt(x0 + 50, y0 + 26, [• 测量], size: 4.5pt, fill: rgb("#c02020"), anchor: "left")
})
