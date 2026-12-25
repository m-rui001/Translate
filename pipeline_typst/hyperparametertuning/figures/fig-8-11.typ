// 图 8.11：5 个参数（x1..x5）在全域 0..1 上的轨迹（随机搜索样本点连线）
#set page(width: 14cm, height: 14cm * 636 / 1118, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1118
#let H = 636
#let u = 14cm / W
#let X(v) = 180 + v * 700
#let Y(v) = 520 - (v - 5.0) / 15.5 * 470
#let rnd(i) = calc.rem(calc.abs(calc.sin(i * 12.9898 + 3.17) * 43758.5453), 1.0)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  for v in (0.0, 0.25, 0.5, 0.75, 1.0) { seg(u, X(v), 45, X(v), 520, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for v in (5.0, 10.0, 15.0, 20.0) { seg(u, 180, Y(v), 880, Y(v), color: rgb("#EBEBEB"), thick: 0.6pt) }

  let cols = (rgb("#F8766D"), rgb("#A3A500"), rgb("#00BF7D"), rgb("#00B0F6"), rgb("#E76BF3"))
  // 五条带噪声的轨迹
  let base = (
    (16.5, 1.8), (11.2, 0.8), (6.8, 0.4), (11.0, 0.6), (11.8, 0.8),
  )
  for k in range(0, 5) {
    let (b0, amp) = base.at(k)
    let pts = ()
    for i in range(0, 81) {
      let t = i / 80
      let trend = if k == 0 { 16.5 - 11.5 * t } else if k == 1 { 8.0 + 3.5 * t } else if k == 2 { 6.0 + 0.2 * t + (if t > 0.8 { (t - 0.8) * 32 } else { 0 }) } else if k == 3 { 10.8 + 0.4 * t } else { 11.2 + 0.2 * t }
      let v = trend + (rnd(k * 100 + i) - 0.5) * amp * 3.2
      pts.push((X(t), Y(v)))
    }
    poly(u, pts, color: cols.at(k), thick: 1.2pt)
    // 末端与起点附近散点
    circ(u, X(0.03), Y(if k == 2 { 5.6 } else { 9.7 }), 4.6, fill: cols.at(k), color: none)
    circ(u, X(if k == 2 { 0.99 } else { 0.88 + 0.02 * k }), Y(if k == 0 { 5.7 } else if k == 1 { 5.6 } else if k == 2 { 5.5 } else if k == 3 { 5.7 } else { 5.6 }), 4.6, fill: cols.at(k), color: none)
  }

  rect(u, 180, 45, 880, 520, fill: none, color: ink, thick: 1.1pt)
  for (v, s) in ((0.00, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.00, "1.00")) { seg(u, X(v), 520, X(v), 532, color: ink, thick: 1.1pt); lbl(u, X(v), 556, s, size: 9pt) }
  for (v, s) in ((5, "5"), (10, "10"), (15, "15"), (20, "20")) { seg(u, 168, Y(v), 180, Y(v), color: ink, thick: 1.1pt); lbl(u, 160, Y(v), s, size: 9pt, anchor: "east") }
  lbl(u, 62, 290, [y], size: 11pt, rot: -90deg)

  lbl(u, 940, 200, [名称], size: 12pt, anchor: "west")
  for k in range(0, 5) {
    let yy = 250 + k * 36
    seg(u, 940, yy, 982, yy, color: cols.at(k), thick: 1.6pt)
    circ(u, 961, yy, 4.8, fill: cols.at(k), color: none)
    lbl(u, 995, yy, [#("x" + str(k + 1))], size: 10pt, anchor: "west")
  }
})
