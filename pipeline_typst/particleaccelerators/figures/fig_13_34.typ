// =====================================================================
// 图 13.21  四条轨迹：Y'_0 = ±10 mrad（红色，最大水平偏移）与
//            Z'_0 = ±10 mrad（蓝色，垂直偏移），Y（和 Z）随 s 的变化
// 原图：fig_13_34.png（213×144 px，zpop 输出）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 144, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 144, fill: white, stroke: none)
  let x0 = 28
  let x1 = 206
  let y0 = 12
  let y1 = 122
  let X(s) = x0 + s / 12 * (x1 - x0)
  let Y(v) = y1 - (v + 25) / 50 * (y1 - y0)
  // 红色：±10 mrad 水平出射
  for sg in (-1, 1) {
    let pts = ()
    for i in range(0, 41) {
      let s = i * 12 / 40
      let v = sg * (10 * s * (if s < 3.5 { 1.0 } else { 3.5 / s }) - 1.8 * calc.sin(s * 0.8))
      pts.push((X(s), Y(v)))
    }
    curve(pts, stroke: st(rgb("#c02020"), 0.8pt))
  }
  // 蓝色：±10 mrad 垂直出射
  for sg in (-1, 1) {
    let pts = ()
    for i in range(0, 41) {
      let s = i * 12 / 40
      let v = sg * (2.2 * calc.sin(s * 0.55) + 0.9 * s * calc.exp(-s * 0.2))
      pts.push((X(s), Y(v)))
    }
    curve(pts, stroke: st(rgb("#1f4fa8"), 0.8pt))
  }
  ln((x0, Y(0)), (x1, Y(0)), stroke: st(gray, 0.4pt, dash: "dashed"))
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (2, [2]), (4, [4]), (6, [6]), (8, [8]), (10, [10]), (12, [12])) {
    ln((X(s), y1), (X(s), y1 - 4), stroke: 0.5pt)
    txt(X(s), y1 + 9, l, size: 4.8pt)
  }
  for (v, l) in ((-20, [-20]), (0, [0]), (20, [20])) {
    ln((x0, Y(v)), (x0 + 4, Y(v)), stroke: 0.5pt)
    txt(x0 - 3, Y(v), l, size: 4.8pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 140, [s (m)], size: 5.5pt)
  txt(8, 67, [Y, Z (mm)], size: 5pt, angle: -90deg)
  txt(X(7.8), y0 + 12, [Y (10 mrad)], size: 4.8pt, fill: rgb("#c02020"))
  txt(X(7.8), y0 + 26, [Z (10 mrad)], size: 4.8pt, fill: rgb("#1f4fa8"))
})
