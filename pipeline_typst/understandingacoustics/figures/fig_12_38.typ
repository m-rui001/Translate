// 图 12.38 圆形活塞轴线上声压幅值随 r/R0 变化（a/λ=5 与 a/λ=10），双对数坐标
#set page(width: 11.5cm, height: 14.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 787
#let H = 960
#let u = 11.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 精确轴上声压 |sin(π/(x + sqrt(x² + 1/N²)))|，N = a/λ
#let exact(x, N) = {
  let q = x + calc.sqrt(x * x + 1 / (N * N))
  calc.abs(calc.sin(calc.pi / q))
}

// 两个面板：顶行、底行、N；x 范围 0.03..5；y 范围 0.05..1.2
#let panels = ((30, 415, 5), (515, 900, 10))
#let x0 = 95
#let x1 = 760
#let lx(v) = x0 + (x1 - x0) * calc.log(v / 0.03, base: 10) / calc.log(5 / 0.03, base: 10)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for pi in range(2) {
    let (yt, yb, N) = panels.at(pi)
    let ly(v) = yb - (yb - yt) * calc.log(v / 0.05, base: 10) / calc.log(1.2 / 0.05, base: 10)
    draw.rect(P(x0, yt), P(x1, yb), stroke: 0.8pt + ink)
    // x 对数网格
    for dec in (0.01, 0.1, 1) {
      for m in (2, 3, 4, 5, 6, 7, 8, 9) {
        let v = dec * m
        if v > 0.03 and v < 5 {
          draw.line(P(lx(v), yt), P(lx(v), yb), stroke: 0.4pt + luma(185))
        }
      }
    }
    // x 刻度标注
    for (v, lab) in ((0.04, "4"), (0.08, "8"), (0.1, "10⁻¹"), (0.2, "2"), (0.4, "4"), (0.8, "8"), (1.0, "10⁰"), (2.0, "2"), (4.0, "4")) {
      if v >= 0.03 and v <= 5 {
        draw.line(P(lx(v), yb), P(lx(v), yb + 7), stroke: 0.6pt + ink)
        draw.content(P(lx(v), yb + 20), anchor: "center", text(size: 7pt)[#lab])
      }
    }
    // 主功率 M 与 MM 曲线（光滑包络）
    let mkM(scale) = range(160).map(i => {
      let v = 0.03 * calc.pow(5 / 0.03, i / 159)
      P(lx(v), ly(calc.min(1.2, scale / calc.sqrt(1 + (v / 3) * (v / 3)))))
    })
    draw.line(..mkM(1.0), stroke: 1.1pt + ink, dash: "dotted")
    draw.line(..mkM(0.66), stroke: 1.1pt + ink, dash: "dotted")
    // 远场渐近线 1/x
    let ff = range(160).map(i => {
      let v = 0.05 * calc.pow(5 / 0.05, i / 159)
      P(lx(v), ly(calc.min(1.2, calc.max(0.05, 1.0 / (v * 1.57)))))
    })
    draw.line(..ff, stroke: 1.0pt + ink, dash: "dashed")
    // 精确曲线
    let ex = range(600).map(i => {
      let v = 0.03 * calc.pow(5 / 0.03, i / 599)
      P(lx(v), ly(calc.min(1.2, exact(v, N))))
    })
    draw.line(..ex, stroke: 1.3pt + ink)
    // (a)/(b) 与 N 标注
    draw.content(P(x0 + 30, yt + 20), anchor: "center", text(size: 10pt)[(#(if pi == 0 { "a" } else { "b" }))])
    draw.content(P(500, yt + 24), anchor: "center", text(size: 9pt)[$a \/ lambda = #N$])
  }
  draw.content(P(430, 945), anchor: "center", text(size: 10pt)[$r \/ R_0$])
})
