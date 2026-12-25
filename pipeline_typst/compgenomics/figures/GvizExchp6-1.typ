// 使用 Gviz 可视化的基因组数据 track：CpG、ENSEMBL 基因模型与覆盖度。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

// 一条基因模型：外显子竖条 + 内含子带方向箭头
#let gene(y, exons, arrows, dir: 1) = {
  let xs = exons.map(e => e.at(0))
  let xmin = calc.min(..xs)
  let xmax = calc.max(..xs)
  draw.line(P(xmin, y), P(xmax, y), stroke: 1.2pt + rgb("#8a8a8a"))
  for x in arrows {
    if dir == 1 {
      draw.line(P(x - 4, y - 4), P(x, y), P(x - 4, y + 4), stroke: 1.1pt + rgb("#6a6a6a"))
    } else {
      draw.line(P(x + 4, y - 4), P(x, y), P(x + 4, y + 4), stroke: 1.1pt + rgb("#6a6a6a"))
    }
  }
  for e in exons {
    draw.rect(P(e.at(0) - 3, y - 17), P(e.at(0) + 3, y + 17), fill: rgb(e.at(1)), stroke: 0.6pt + rgb("#6b5a3a"))
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 55
  let x1 = 960
  // 左侧灰色轨标签栏
  draw.rect(P(0, 0), P(55, 960), fill: rgb("#c9c9c9"), stroke: none)
  draw.line(P(0, 32), P(55, 32), stroke: 1.2pt + white)
  draw.line(P(0, 628), P(55, 628), stroke: 1.2pt + white)
  draw.content(P(28, 16), text(size: 12pt, fill: white)[CpG], anchor: "center")
  draw.content(P(28, 330), text(size: 12pt, fill: white, rot(-90deg, reflow: true)[ENSEMBL]), anchor: "center")
  draw.content(P(28, 790), text(size: 12pt, fill: white, rot(-90deg, reflow: true)[覆盖度]), anchor: "center")
  // CpG 轨：两个小岛
  draw.rect(P(100, 80), P(108, 128), fill: rgb("#c8a86a"), stroke: 0.5pt + rgb("#8a6a3a"))
  draw.rect(P(810, 80), P(818, 128), fill: rgb("#c8a86a"), stroke: 0.5pt + rgb("#8a6a3a"))
  // ENSEMBL 轨：8 条转录本模型
  let gold = "#d9b36a"
  let lite = "#e8cfa0"
  let mk = (x, c) => (x, c)
  gene(155, (mk(260, lite), mk(270, gold)), (330, 410, 500), dir: 1)
  gene(250, (mk(255, lite), mk(260, gold), mk(267, lite)), (350, 430), dir: 1)
  gene(330, (mk(300, gold), mk(310, lite)), (430, 520), dir: 1)
  gene(405, (mk(255, lite), mk(262, gold)), (350, 460, 560), dir: 1)
  gene(480, (mk(350, gold), mk(360, lite)), (460, 540), dir: 1)
  gene(550, (mk(420, lite), mk(430, gold)), (520, 600), dir: 1)
  gene(610, (mk(500, gold), mk(510, lite)), (580, 660), dir: 1)
  // 右侧反向转录本
  gene(160, (mk(700, gold), mk(710, lite)), (780, 860), dir: -1)
  gene(250, (mk(690, lite), mk(700, gold)), (770, 850), dir: -1)
  gene(330, (mk(650, gold), mk(660, lite)), (730, 810), dir: -1)
  gene(405, (mk(640, lite), mk(648, gold)), (720, 800), dir: -1)
  gene(480, (mk(680, gold), mk(690, lite)), (760, 840), dir: -1)
  gene(550, (mk(700, gold), mk(710, lite)), (780, 860), dir: -1)
  // 覆盖度 track
  let cx0 = 95
  let cx1 = 940
  let cy0 = 640
  let cy1 = 940
  draw.rect(P(cx0, cy0), P(cx1, cy1), stroke: 0.6pt + rgb("#cccccc"))
  // 纵轴 1..5
  for v in (1, 2, 3, 4, 5) {
    let yy = cy1 - (v / 5) * (cy1 - cy0)
    draw.line(P(cx0, yy), P(cx1, yy), stroke: 0.6pt + rgb("#dddddd"))
    draw.content(P(72, yy), text(size: 10pt)[#v], anchor: "center")
  }
  // 密集的蓝色覆盖度竖线（呈长尾尖峰分布）
  for i in range(360) {
    let x = cx0 + (cx1 - cx0) * i / 359
    let base = 0.02 + 0.07 * rnd(i, 1)
    let spike = if rnd(i, 2) > 0.93 { 0.2 + 0.55 * rnd(i, 3) } else { 0 }
    let v = calc.min(1.0, base + spike)
    draw.line(P(x, cy1), P(x, cy1 - v * (cy1 - cy0)), stroke: 1.0pt + rgb("#2a6fe0"))
  }
  // 两个高尖峰
  draw.line(P(430, cy1), P(430, cy1 - 0.92 * (cy1 - cy0)), stroke: 1.2pt + rgb("#2a6fe0"))
  draw.line(P(888, cy1), P(888, cy1 - 0.72 * (cy1 - cy0)), stroke: 1.2pt + rgb("#2a6fe0"))
})
