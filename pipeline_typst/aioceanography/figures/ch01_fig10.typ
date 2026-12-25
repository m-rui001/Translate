// =====================================================================
// 图 ch01_fig10 —— 最大池化与平均池化的对比示意
// 原图 609×331：4×4 输入特征图（按 2×2 分色块）→ 最大池化 2×2 与平均池化 2×2
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 609
#let H = 331
#let wcm = 12.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 输入 4×4 数值与四象限配色（灰/蓝/粉/黄）
#let vals = ((1, 0, 5, 4), (5, 6, 7, 8), (3, 2, 1, 0), (1, 2, 3, 4))
#let colors = (
  (rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#cfe2f3"), rgb("#cfe2f3")),
  (rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#cfe2f3"), rgb("#cfe2f3")),
  (rgb("#fce5cd"), rgb("#fce5cd"), rgb("#fff2cc"), rgb("#fff2cc")),
  (rgb("#fce5cd"), rgb("#fce5cd"), rgb("#fff2cc"), rgb("#fff2cc")),
)
#let cell = 43
#let gx = 12
#let gy = 38

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 输入 4×4 表格
  for r in range(4) {
    for c in range(4) {
      let x0 = gx + c * cell
      let y0 = gy + r * cell
      rect(x0, y0, x0 + cell, y0 + cell, fill: colors.at(r).at(c), stroke: 0.8pt)
      txt(x0 + cell / 2, y0 + cell / 2, [#vals.at(r).at(c)], size: 11pt)
    }
  }

  // 蓝色箭头与池化名称
  let blue = rgb("#4a86e8")
  arr((232, 98), (352, 98), stroke: 2pt, fill: blue, scale: 0.9)
  txt(292, 62, [最大池化], size: 12pt, weight: "bold")
  arr((232, 238), (352, 238), stroke: 2pt, fill: blue, scale: 0.9)
  txt(292, 202, [平均池化], size: 12pt, weight: "bold")

  // 输出 2×2 表格（右上 max，右下 average）
  let out-max = ((6, 8), (3, 4))
  let out-avg = ((3, 6), (2, 2))
  let oc = 43
  let ox = 444
  for r in range(2) {
    for c in range(2) {
      // 最大池化结果
      let x0 = ox + c * oc
      let y0 = 12 + r * oc
      let fc = if r == 0 { if c == 0 { rgb("#d9d9d9") } else { rgb("#cfe2f3") } } else { if c == 0 { rgb("#fce5cd") } else { rgb("#fff2cc") } }
      rect(x0, y0, x0 + oc, y0 + oc, fill: fc, stroke: 0.8pt)
      txt(x0 + oc / 2, y0 + oc / 2, [#out-max.at(r).at(c)], size: 11pt)
      // 平均池化结果
      let y1 = 152 + r * oc
      rect(x0, y1, x0 + oc, y1 + oc, fill: fc, stroke: 0.8pt)
      txt(x0 + oc / 2, y1 + oc / 2, [#out-avg.at(r).at(c)], size: 11pt)
    }
  }
})
