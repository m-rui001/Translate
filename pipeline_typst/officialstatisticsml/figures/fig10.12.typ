// 图 10.12　各分类器不同层次模型的比较（F1 分数柱状图）
// 分类器：LogisticRegression、MultinomialNB、SVC；层次模型：Count（黑）、Flat（深灰）、Number（浅灰）。
// 计数层次的 SVC 运行未成功，故 SVC 只有 Flat 与 Number 两根柱。
#set page(width: 15cm, height: 15cm * 830 / 1373, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1373
#let H = 830
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 120
  let x1 = 1210
  let y0 = 45
  let y1 = 700
  let ymin = 0.2
  let ymax = 0.5
  let Y(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)

  // 水平网格与纵轴刻度（原图使用逗号小数）
  for k in range(0, 7) {
    let v = 0.20 + k * 0.05
    let yy = Y(v)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.6pt + luma(185))
    // 手工格式化为 0,2 / 0,25 / 0,3 ...
    let s = if k == 0 { "0,2" } else if k == 1 { "0,25" } else if k == 2 { "0,3" } else if k == 3 { "0,35" } else if k == 4 { "0,4" } else if k == 5 { "0,45" } else { "0,5" }
    draw.content(P(x0 - 12, yy), anchor: "east", text(size: 7.6pt, fill: luma(20), s))
  }
  // 轴标题
  draw.content(P(40, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.0pt, fill: luma(20))[F1]))

  // 分组柱：每组最多 3 根
  let groups = (
    (name: [LogisticRegression], cx: 340, bars: ((0.467, luma(0)), (0.438, luma(70)), (0.450, luma(175)))),
    (name: [MultinomialNB], cx: 680, bars: ((0.347, luma(0)), (0.278, luma(70)), (0.343, luma(175)))),
    (name: [SVC], cx: 1010, bars: ((none, luma(0)), (0.471, luma(70)), (0.478, luma(175)))),
  )
  let bw = 46
  for g in groups {
    for (k, (v, col)) in g.bars.enumerate() {
      let bx = g.cx - 1.5 * bw + k * bw + 2
      if v != none {
        draw.rect(P(bx, Y(v)), P(bx + bw - 4, y1), fill: col, stroke: none)
      }
    }
    draw.content(P(g.cx, y1 + 30), text(size: 8.6pt, fill: luma(20), g.name))
  }

  // 图例（右侧）
  let lx = 1250
  for (k, name, col) in ((0, [Count], luma(0)), (1, [Flat], luma(70)), (2, [Number], luma(175))) {
    let yy = 300 + k * 52
    draw.rect(P(lx, yy - 9), P(lx + 16, yy + 9), fill: col, stroke: none)
    draw.content(P(lx + 26, yy), anchor: "west", text(size: 8.4pt, fill: luma(20), name))
  }
})
