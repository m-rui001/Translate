// =====================================================================
// 图 ch09_fig02 —— 用于 pCO2 估算的全连接网络结构
// 原图 925×216：8 → DR=0.5 → 20 → DR=0.5 → 25 → DR=0.5 → 10 → 1，
// 顶部大括号标注 Tanh 激活，底部大括号标注 隐藏层
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 216
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let orange = rgb("#ffa500")
#let blue = rgb("#5b9bd5")
#let green = rgb("#70ad47")
#let gray = rgb("#a6a6a6")
#let blue-line = rgb("#4472c4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 8 个方块（x0, x1, fill, 标签）
  let 模块s = (
    (12, 82, blue, "8"),
    (116, 180, gray, "DR=0.5"),
    (200, 266, orange, "20"),
    (292, 356, gray, "DR=0.5"),
    (380, 446, orange, "25"),
    (466, 530, gray, "DR=0.5"),
    (548, 614, orange, "10"),
    (650, 716, green, "1"),
  )
  for b in 模块s {
    rect(b.at(0), 62, b.at(1), 136, fill: b.at(2), stroke: none)
    txt((b.at(0) + b.at(1)) / 2, 99, b.at(3), size: 10pt, fill: white)
  }
  // 橙色箭头连接相邻方块
  for i in range(7) {
    arr((模块s.at(i).at(1) + 4, 99), (模块s.at(i + 1).at(0) - 4, 99), stroke: 2pt, fill: rgb("#e86010"), scale: 0.75)
  }
  // 层标签
  txt(46, 166, [输入层], size: 10pt, weight: "bold")
  txt(683, 166, [输出层], size: 10pt, weight: "bold")
  // 顶部蓝色括号：Tanh 激活（覆盖 DR=0.5 到最后一个 10）
  let bt = 30
  ln(((184, 62), (184, bt), (614, bt), (614, 62)), stroke: (paint: blue-line, thickness: 1.6pt))
  ln(((399, bt), (399, 16)), stroke: (paint: blue-line, thickness: 1.6pt))
  arr((399, 16), (399, 12), stroke: 1.6pt, fill: blue-line, scale: 0.55)
  txt(399, 4, [Tanh 激活], size: 10pt, weight: "bold")
  // 底部蓝色括号：隐藏层（覆盖 DR=0.5 到 10）
  ln(((184, 154), (184, 180), (614, 180), (614, 154)), stroke: (paint: blue-line, thickness: 1.6pt))
  ln(((399, 180), (399, 196)), stroke: (paint: blue-line, thickness: 1.6pt))
  arr((399, 196), (399, 200), stroke: 1.6pt, fill: blue-line, scale: 0.55)
  txt(399, 184, [隐藏层], size: 10pt, weight: "bold")
})
