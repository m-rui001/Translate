// 图 17.3  按期刊和半年统计的报告开放数据的文章比例（Kidwell et al. 2016）
#set page(width: 14cm, height: 12.35cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PXW = 1271
#let PXH = 1121
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 坐标映射：0% 在 y=1080，40% 在 y=160；8 个半年时点
#let sx(i) = 175 + i * 145
#let sy(v) = 1080 - v * 23

#let ytitle = text(size: fs(31), weight: "bold", rotate(-90deg, reflow: true)[报告可获取数据的文章占比])
#let labels8 = ("2012 上半年", "2012 下半年", "2013 上半年", "2013 下半年",
                "2014 上半年", "2014 下半年", "2015 上半年", "2015 下半年")
// 五个期刊序列的百分比数据
#let series = (
  (name: "CPS (N=104)", col: rgb(160, 160, 160), vals: (1.5, 1.6, 1.3, 5.0, 2.3, 1.5, 1.8, 1.6), shape: "circle"),
  (name: "DP (N=634)", col: rgb(120, 120, 120), vals: (6.0, 4.0, 0.7, 2.8, 1.8, 1.3, 1.6, 1.2), shape: "square"),
  (name: "JEPLMC (N=483)", col: rgb(105, 105, 105), vals: (1.4, 1.5, 1.2, 1.3, 4.3, 0.8, 4.8, 1.5), shape: "diamond"),
  (name: "JPSP (N=419)", col: rgb(140, 140, 140), vals: (1.2, 1.5, 4.9, 10.3, 0.7, 3.6, 0.8, 3.0), shape: "triangle"),
  (name: "PSCI (N=838)", col: black, vals: (1.5, 1.6, 1.3, 3.6, 5.0, 12.3, 26.5, 39.2), shape: "circle"),
)

#let pt(shape, x, y, col, r) = {
  if shape == "circle" {
    draw.circle(P(x, y), radius: r, fill: col, stroke: none)
  } else if shape == "square" {
    draw.rect(P(x - r, y - r), P(x + r, y + r), fill: col, stroke: none)
  } else if shape == "diamond" {
    draw.line(P(x, y - r * 1.3), P(x + r * 1.3, y), P(x, y + r * 1.3), P(x - r * 1.3, y), close: true, fill: col, stroke: none)
  } else {
    draw.line(P(x, y - r * 1.3), P(x - r * 1.2, y + r), P(x + r * 1.2, y + r), close: true, fill: col, stroke: none)
  }
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 浅灰网格线与坐标轴
  for i in range(0, 9) {
    let v = i * 5
    let y = sy(v)
    line(P(90, y), P(1245, y), stroke: (paint: rgb(235, 235, 235), thickness: 0.5pt))
  }
  for i in range(0, 8) {
    let x = sx(i)
    line(P(x, 160), P(x, 1080), stroke: (paint: rgb(240, 240, 240), thickness: 0.45pt))
  }
  line(P(90, 160), P(90, 1080), stroke: (paint: black, thickness: 1.6pt))
  line(P(90, 1080), P(1245, 1080), stroke: (paint: black, thickness: 1.6pt))

  // y 轴刻度与百分比标签
  for (v, lab) in ((0, "0%"), (10, "10%"), (20, "20%"), (30, "30%"), (40, "40%")) {
    let y = sy(v)
    line(P(82, y), P(90, y), stroke: (paint: black, thickness: 1.4pt))
    content(P(72, y), anchor: "east", text(size: fs(34), weight: "bold")[#lab])
  }
  // y 轴标题
  content(P(28, 590), ytitle)

  // x 轴刻度与斜排标签
  for (i, s) in labels8.enumerate() {
    let x = sx(i)
    line(P(x, 1080), P(x, 1092), stroke: (paint: black, thickness: 1.2pt))
    content(P(x + 8, 1100), anchor: "north-west", angle: -32deg,
      text(size: fs(25))[#s])
  }

  // 红色虚线：PSCI 引入开放数据徽章的时间点
  line(P(682, 160), P(682, 1080), stroke: (paint: rgb(190, 30, 40), thickness: 1.3pt, dash: (6pt, 4pt)))

  // 各序列折线
  for s in series {
    for i in range(1, 8) {
      line(P(sx(i - 1), sy(s.vals.at(i - 1))), P(sx(i), sy(s.vals.at(i))),
        stroke: (paint: s.col, thickness: if s.name.starts-with("PSCI") { 2.2pt } else { 1.1pt }))
    }
    for (i, v) in s.vals.enumerate() {
      pt(s.shape, sx(i), sy(v), s.col, if s.name.starts-with("PSCI") { 6.5 } else { 6 } * u)
    }
  }

  // 图例（左上白底）
  rect(P(105, 95), P(360, 350), fill: white, stroke: (paint: rgb(160, 160, 160), thickness: 0.8pt))
  for (i, s) in series.enumerate() {
    let ly = 145 + i * 45
    line(P(125, ly), P(185, ly), stroke: (paint: s.col, thickness: 1.6pt))
    pt(s.shape, 155, ly, s.col, 6.5 * u)
    content(P(195, ly), anchor: "west", text(size: fs(26))[#s.name])
  }
})
