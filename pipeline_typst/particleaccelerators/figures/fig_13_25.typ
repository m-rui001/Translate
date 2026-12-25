// =====================================================================
// 图 13.15  SPES II 从目标到焦面的 R_26 随参考动量 p = 670 MeV/c ± 18%
//            的演变
// 原图：fig_13_25.png（284×195 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(284, 195, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 284, 195, fill: white, stroke: none)
  let x0 = 34
  let x1 = 270
  let y0 = 14
  let y1 = 170
  let X(d) = x0 + (d + 18) / 36 * (x1 - x0)
  let Y(v) = y1 - (v + 0.6) / 1.2 * (y1 - y0)
  // 散点：R26 随动量变化（近似高斯峰）
  for i in range(0, 61) {
    let d = -18 + i * 0.6
    let v = 0.42 * calc.exp(-(d * d) / (2 * 8.5 * 8.5)) - 0.28 + 0.02 * calc.sin(i * 1.7)
    circle(X(d), Y(v), 1.6, fill: rgb("#c08030"), stroke: none)
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  ln((X(-18), Y(-0.6)), (X(18), Y(-0.6)), stroke: st(ink, 0.5pt))
  for (d, l) in ((-18, [-18]), (-9, [-9]), (0, [0]), (9, [9]), (18, [18])) {
    ln((X(d), y1), (X(d), y1 - 4), stroke: 0.5pt)
    txt(X(d), y1 + 9, l, size: 5pt)
  }
  for (v, l) in ((-0.5, [-0.5]), (0.0, [0.0]), (0.5, [0.5])) {
    ln((x0, Y(v)), (x0 + 4, Y(v)), stroke: 0.5pt)
    txt(x0 - 3, Y(v), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 190, [Δp/p (%)], size: 6pt)
  txt(8, 92, [R_26 (cm/%)], size: 5.5pt, angle: -90deg)
  txt(x0 + 6, y0 + 12, [p\_参考 = 670 MeV/c], size: 5pt, anchor: "left")
})
