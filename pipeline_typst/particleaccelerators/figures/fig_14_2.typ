// =====================================================================
// 图 14.3  纵向磁场形状因子 G(X)（归一化到 1）：实线为式 (14.11)(14.12)，
//           方形标记为磁场测量数据；X=0 为场图框原点
// 原图：fig_14_2.png（256×174 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 174, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 174, fill: white, stroke: none)
  let x0 = 34
  let x1 = 248
  let y0 = 22
  let y1 = 146
  let X(x) = x0 + (x + 0.3) / 0.6 * (x1 - x0)
  let Y(g) = y1 - g * (y1 - y0)
  // 模型曲线：X<0 处场指数衰减，X>0 处趋于归一化值 1
  let pts = ()
  for i in range(0, 61) {
    let x = -0.3 + i * 0.6 / 60
    let g = if x <= 0.032 { calc.exp(-((0.032 - x) / 0.075) * ((0.032 - x) / 0.075)) } else { 1 - 0.008 * (x - 0.032) / 0.27 }
    pts.push((X(x), Y(g)))
  }
  curve(pts, stroke: st(rgb("#1f4fa8"), 1.0pt))
  // 磁场测量点（方形）
  let meas = ((-0.28, 0.015), (-0.24, 0.06), (-0.20, 0.18), (-0.16, 0.36), (-0.12, 0.57), (-0.08, 0.76), (-0.04, 0.90),
              (0.00, 0.96), (0.04, 0.985), (0.10, 0.992), (0.16, 0.995), (0.22, 0.994), (0.27, 0.992))
  for p in meas {
    rect(X(p.at(0)) - 2.2, Y(p.at(1)) - 2.2, X(p.at(0)) + 2.2, Y(p.at(1)) + 2.2, fill: none, stroke: st(rgb("#c02020"), 0.7pt))
  }
  // 框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (x, l) in ((-0.3, [-0.3]), (-0.2, [-0.2]), (-0.1, [-0.1]), (0.0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3])) {
    ln((X(x), y1), (X(x), y1 - 4), stroke: 0.5pt)
    txt(X(x), y1 + 9, l, size: 4.8pt)
  }
  for (g, l) in ((0.0, [0.0]), (0.2, [0.2]), (0.4, [0.4]), (0.6, [0.6]), (0.8, [0.8]), (1.0, [1.0])) {
    ln((x0, Y(g)), (x0 + 4, Y(g)), stroke: 0.5pt)
    txt(x0 - 3, Y(g), l, size: 4.8pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 168, [X (m)], size: 5.5pt)
  txt(9, 82, [G(X)], size: 5.5pt, angle: -90deg)
  txt(x0 + 4, y0 + 10, [G(X) 随 X (m) compared 至 模型 变化], size: 4.5pt, anchor: "left")
  txt(x0 + 60, y0 + 34, [— 模型], size: 4.5pt, fill: rgb("#1f4fa8"), anchor: "left")
  txt(x0 + 60, y0 + 48, [□ 测量], size: 4.5pt, fill: rgb("#c02020"), anchor: "left")
})
