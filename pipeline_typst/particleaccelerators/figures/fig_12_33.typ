// =====================================================================
// 图 12.34  QPL1 入口(1)、QPL0 入口(2) 与出口(3) 的水平束流密度直方图
// 原图：fig_12_33.png（256×183 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 183, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 183, fill: white, stroke: none)
  let x0 = 34
  let x1 = 248
  let y0 = 14
  let y1 = 160
  let X(x) = x0 + (x + 6) / 12 * (x1 - x0)
  let Y(v) = y1 - v / 1.05 * (y1 - y0)

  // 三条直方图：1 尖锐高斯（红）、2 较宽（蓝）、3 更宽/平顶（绿）
  let sets = (
    (rgb("#c02020"), 0.9, 1.2, 1.0, 30),
    (rgb("#1f4fa8"), 0.75, 2.2, 0.85, 55),
    (rgb("#2a9a3a"), 0.62, 3.4, 0.65, 70),
  )
  for (col, amp, sig, base, dy) in sets {
    let pts = ()
    for i in range(0, 41) {
      let x = -6 + i * 0.3
      let v = base + amp * calc.exp(-(x * x) / (2 * sig * sig))
      pts.push((X(x), Y(v)))
    }
    curve(pts, stroke: st(col, 0.9pt))
  }
  // 图例
  let leg = ((rgb("#c02020"), [1]), (rgb("#1f4fa8"), [2]), (rgb("#2a9a3a"), [3]))
  for (j, lg) in leg.enumerate() {
    let yy = 26 + j * 15
    ln((x0 + 8, yy), (x0 + 26, yy), stroke: st(lg.at(0), 0.9pt))
    txt(x0 + 30, yy, lg.at(1), size: 6pt, anchor: "left")
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.7pt)
  for (x, l) in ((-6, [-6]), (-4, [-4]), (-2, [-2]), (0, [0]), (2, [2]), (4, [4]), (6, [6])) {
    ln((X(x), y1), (X(x), y1 - 5), stroke: 0.5pt)
    txt(X(x), y1 + 10, l, size: 5.5pt)
  }
  for (v, l) in ((0.2, [0.2]), (0.4, [0.4]), (0.6, [0.6]), (0.8, [0.8])) {
    ln((x0, Y(v)), (x0 + 5, Y(v)), stroke: 0.5pt)
    txt(x0 - 4, Y(v), l, size: 5.5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 176, [X (mm)], size: 6.5pt)
  txt(8, 88, [密度 (任意)], size: 5.5pt, angle: -90deg)
})
