// =====================================================================
// 图 13.20  电场分量 E_Z 随 X 的分布
// 原图：fig_13_33.png（213×150 px，zpop 输出）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 150, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 150, fill: white, stroke: none)
  let x0 = 28
  let x1 = 206
  let y0 = 14
  let y1 = 126
  let X(x) = x0 + (x + 40) / 80 * (x1 - x0)
  let Y(e) = (y0 + y1) / 2 - e / 0.8 * (y1 - y0) / 2
  // E_Z 沿 X 的分布：多极场起伏（正负交替）
  let pts = ()
  for i in range(0, 61) {
    let x = -38 + i * 76 / 60
    let e = 0.25 * calc.exp(-((x) * (x)) / (2 * 20 * 20)) * calc.cos(x * 0.16) + 0.28 * (x / 40) * calc.exp(-((x - 12) * (x - 12)) / (2 * 22 * 22))
    pts.push((X(x), Y(e)))
  }
  curve(pts, stroke: st(rgb("#1f4fa8"), 0.9pt))
  ln((x0, Y(0)), (x1, Y(0)), stroke: st(ink, 0.5pt, dash: "dashed"))
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (x, l) in ((-40, [-40]), (-20, [-20]), (0, [0]), (20, [20]), (40, [40])) {
    ln((X(x), y1), (X(x), y1 - 4), stroke: 0.5pt)
    txt(X(x), y1 + 9, l, size: 4.8pt)
  }
  for (e, l) in ((-0.4, [-0.4]), (0.0, [0.0]), (0.4, [0.4])) {
    ln((x0, Y(e)), (x0 + 4, Y(e)), stroke: 0.5pt)
    txt(x0 - 3, Y(e), l, size: 4.8pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 144, [X (cm)], size: 5.5pt)
  txt(8, 70, [E_Z (V/m × 10⁴)], size: 5pt, angle: -90deg)
})
