// 图 8.6：ranger 的 MMCE 随函数评估次数的变化（灰色尖峰 + 红/蓝阈值虚线）
#set page(width: 12cm, height: 12cm * 1102 / 1134, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1134
#let H = 1102
#let u = 12cm / W
#let rnd(i) = calc.rem(calc.abs(calc.sin(i * 12.9898 + 7.13) * 43758.5453), 1.0)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 顶部分面条
  rect(u, 112, 82, 1032, 132, fill: rgb("#D9D9D9"), color: rgb("#4D4D4D"), thick: 1.1pt)
  lbl(u, 572, 108, [ranger], size: 10pt)

  // 网格
  for x in (199, 419, 639, 859, 990) { seg(u, x, 132, x, 1000, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for y in (117, 412, 707) { seg(u, 112, y, 1032, y, color: rgb("#EBEBEB"), thick: 0.6pt) }

  // 灰色尖峰（x: 0..600 → 199..; y: MMCE 0.174..0.230 → y 1000..132）
  let X(v) = 199 + v / 620 * 830
  let Y(v) = 1000 - (v - 0.172) / 0.060 * 868
  // 前段小幅随机下降后稳定在 0.176 附近
  for i in range(0, 560) {
    let t = i / 560
    let x = X(t * 600)
    let base = 0.1765 + 0.0008 * rnd(i + 7)
    let spike = rnd(i * 3 + 1)
    let h = base + (if t < 0.08 { spike * 0.030 * (1 - t * 10) } else if t < 0.2 { spike * 0.008 } else { spike * 0.0025 })
    seg(u, x, Y(h), x, Y(0.1745), color: rgb("#9E9E9E"), thick: 0.6pt)
  }

  // 阈值虚线
  seg(u, 112, Y(0.1785), 1032, Y(0.1785), color: rgb("#D83426"), thick: 1.3pt, dash: (4pt, 3pt))
  seg(u, 112, Y(0.1755), 1032, Y(0.1755), color: rgb("#2E4FC4"), thick: 1.3pt, dash: (4pt, 3pt))
  // 竖直点线（停止处）
  seg(u, X(24), Y(0.231), X(24), Y(0.172), color: ink, thick: 1.1pt, dash: (1pt, 2.5pt))

  rect(u, 112, 132, 1032, 1000, fill: none, color: rgb("#4D4D4D"), thick: 1.1pt)

  for (v, s) in ((0, "0"), (200, "200"), (400, "400"), (600, "600")) { seg(u, X(v), 1000, X(v), 1012, color: ink, thick: 1.1pt); lbl(u, X(v), 1038, s, size: 10pt) }
  for (v, s) in ((0.18, "0.18"), (0.20, "0.20"), (0.22, "0.22")) { seg(u, 100, Y(v), 112, Y(v), color: ink, thick: 1.1pt); lbl(u, 92, Y(v) + 1, s, size: 10pt, anchor: "east") }
  lbl(u, 45, 565, [MMCE], size: 11.5pt, rot: -90deg)
  lbl(u, 560, 1080, [函数评估次数], size: 12pt)
})
