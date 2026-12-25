// =====================================================================
// 图 14.1 —— 1990–2017 年评估营养物、化学污染物、非本地物种和/或
// 城市河口建筑基础设施影响的研究数量（单一压力源 vs 多重压力源）
// 原图：figures/fig14.1.jpg（241×527 px，书内中文版）
// 仅两根柱：单一 ≈550，多重 ≈30；纵轴 0–500 步长 100。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 5
#let px-w = 241
#let px-h = 527
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-blue = rgb("#4a7fa8")
#let c-ink = rgb("#333333")

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)
  // 网格与纵轴 0–500
  let ybase = 445
  let ytop = 25
  for i in range(6) {
    let v = i * 100
    let yy = ybase - v / 550 * (ybase - ytop)
    draw.line(P(95, yy), P(236, yy), stroke: (paint: rgb("#dcdcdc"), thickness: 0.8pt))
    draw.content(P(88, yy), anchor: "east", text(size: 9pt, fill: c-ink)[#v])
  }
  draw.line(P(95, ytop - 8), P(95, ybase), stroke: (paint: c-ink, thickness: 1pt))
  draw.line(P(95, ybase), P(236, ybase), stroke: (paint: c-ink, thickness: 1pt))
  // 纵轴标题（左缘被裁切，保持原图版式）
  draw.content(P(36, 210), anchor: "center", text(size: 5.4pt, fill: c-ink)[研究数量])

  // 柱
  let bar(cx, v) = {
    let h = v / 550 * (ybase - ytop)
    draw.rect(P(cx - 18, ybase - h), P(cx + 18, ybase), fill: c-blue, stroke: none)
  }
  bar(155, 550)
  bar(212, 30)
  draw.content(P(155, 470), anchor: "center", text(size: 10pt, fill: c-ink)[单一])
  draw.content(P(212, 488), anchor: "center", text(size: 10pt, fill: c-ink)[多重])
})
