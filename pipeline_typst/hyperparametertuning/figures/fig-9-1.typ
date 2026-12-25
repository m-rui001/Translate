// 图 9.1：xgboost 的验证损失随函数评估次数的变化（灰色尖峰 + 红/蓝阈值虚线）
#set page(width: 12cm, height: 12cm * 1104 / 1118, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1118
#let H = 1104
#let u = 12cm / W
#let rnd(i) = calc.rem(calc.abs(calc.sin(i * 12.9898 + 5.77) * 43758.5453), 1.0)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  // 分面条
  rect(u, 118, 82, 1040, 132, fill: rgb("#D9D9D9"), color: rgb("#4D4D4D"), thick: 1.1pt)
  lbl(u, 579, 108, [xgboost], size: 10pt)

  let X(v) = 205 + v / 170 * 835
  let Y(v) = 1000 - (v - 0.15) / 0.38 * 868

  for x in (205, 410, 615, 820, 1025) { seg(u, x, 132, x, 1000, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for y in (302, 650, 900) { seg(u, 118, y, 1040, y, color: rgb("#EBEBEB"), thick: 0.6pt) }

  // 灰色尖峰：初始大幅波动，随后在 0.17 附近小波动
  for i in range(0, 520) {
    let t = i / 520
    let x = X(t * 165)
    let base = 0.170 + 0.0005 * rnd(i + 3)
    let spike = rnd(i * 5 + 2)
    let h = base + (if t < 0.04 { spike * 0.33 } else if t < 0.12 { spike * 0.28 * (1 - t * 3) } else if t < 0.25 { spike * 0.12 } else if t < 0.7 { spike * 0.0025 } else { spike * 0.0025 })
    // 少数后期高点
    if t > 0.63 and t < 0.67 { h = h + 0.13 * spike }
    seg(u, x, Y(h), x, Y(0.168), color: rgb("#9E9E9E"), thick: 0.6pt)
  }
  seg(u, 118, Y(0.176), 1040, Y(0.176), color: rgb("#D83426"), thick: 1.3pt, dash: (4pt, 3pt))
  seg(u, 118, Y(0.172), 1040, Y(0.172), color: rgb("#2E4FC4"), thick: 1.3pt, dash: (4pt, 3pt))
  seg(u, X(20), Y(0.53), X(20), Y(0.15), color: ink, thick: 1.1pt, dash: (1pt, 2.5pt))

  rect(u, 118, 132, 1040, 1000, fill: none, color: rgb("#4D4D4D"), thick: 1.1pt)
  for (v, s) in ((0, "0"), (50, "50"), (100, "100"), (150, "150")) { seg(u, X(v), 1000, X(v), 1012, color: ink, thick: 1.1pt); lbl(u, X(v), 1038, s, size: 10pt) }
  for (v, s) in ((0.2, "0.2"), (0.3, "0.3"), (0.4, "0.4"), (0.5, "0.5")) { seg(u, 106, Y(v), 118, Y(v), color: ink, thick: 1.1pt); lbl(u, 98, Y(v) + 1, s, size: 10pt, anchor: "east") }
  lbl(u, 48, 565, [验证损失], size: 11.5pt, rot: -90deg)
  lbl(u, 575, 1082, [函数评估次数], size: 12pt)
})
