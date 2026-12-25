// 图 12.14：5 种样本量（n）× 2 种调优场景下，模型/调优器的指标分面图
#set page(width: 14cm, height: 14cm * 800 / 1414, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1414
#let H = 800
#let u = 14cm / W

#let ncols = ("n: 10000", "n: 17783", "n: 31623", "n: 56234", "n: 1e+05")
#let measures = ("mae", "mse")
#let stripcol = (rgb("#C7E9C0"), rgb("#FDD0A2"))
#let rnd(i, j) = calc.rem(calc.abs(calc.sin(i * 12.9898 + j * 78.233) * 43758.5453), 1.0)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  let x0 = 120
  let cw = 245
  let gap = 10
  for m in range(0, 2) {
    let ytop = 30 + m * 380
    for k in range(0, 5) {
      let cx = x0 + k * (cw + gap)
      // 分面条
      rect(u, cx, ytop, cx + cw, ytop + 45, fill: rgb("#E0E0E0"), color: ink, thick: 1.0pt)
      lbl(u, cx + cw / 2, ytop + 15, ncols.at(k), size: 7pt)
      lbl(u, cx + cw / 2, ytop + 33, [场景 #(m + 1)], size: 7pt)
      // 面板与三行标签
      rect(u, cx, ytop + 45, cx + cw, ytop + 310, fill: rgb("#EBEBEB"), color: ink, thick: 0.9pt)
      for r in range(0, 3) {
        let ry = ytop + 45 + (r + 0.5) * (310 - 45) / 3
        seg(u, cx, ry, cx + cw, ry, color: rgb("#D8D8D8"), thick: 0.6pt)
        // 横向箱线（相对位置由伪随机给出）
        let center = 0.25 + 0.5 * rnd(m * 100 + k * 10 + r, 3)
        let bw = 0.10 + 0.06 * rnd(m * 100 + k * 10 + r, 5)
        let bl = center - bw
        let br = center + bw
        let X(v) = cx + 8 + v * (cw - 16)
        let bh = 14
        seg(u, X(bl - 0.06), ry, X(bl), ry, color: rgb("#4D4D4D"), thick: 0.9pt)
        seg(u, X(br), ry, X(br + 0.06), ry, color: rgb("#4D4D4D"), thick: 0.9pt)
        rect(u, X(bl), ry - bh, X(br), ry + bh, fill: white, color: rgb("#4D4D4D"), thick: 1.0pt)
        seg(u, X(center), ry - bh, X(center), ry + bh, color: rgb("#4D4D4D"), thick: 2.0pt)
      }
      if k == 0 {
        for (r, s) in ((0, [RS]), (1, [SPOT]), (2, [默认])) {
          lbl(u, cx - 5, ytop + 45 + (r + 0.5) * (310 - 45) / 3 + 1, s, size: 5.5pt, anchor: "east")
        }
      }
    }
    // 左侧指标条
    rect(u, 75, ytop, 112, ytop + 310, fill: stripcol.at(m), color: ink, thick: 1.0pt)
    lbl(u, 93, ytop + 165, measures.at(m), size: 9pt, rot: -90deg)
  }
  lbl(u, 55, 380, [调优器], size: 10pt, rot: -90deg)
  // 底部刻度示意
  for k in range(0, 5) {
    let cx = x0 + k * (cw + gap)
    for c in range(0, 3) { lbl(u, cx + 20 + c * 90, 755, c + 1, size: 7pt) }
  }
  lbl(u, 700, 780, [排名], size: 9pt)
})
