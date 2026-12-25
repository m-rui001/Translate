// =====================================================================
// 图 7.24 —— 阅读理解中指代问题的正确回答百分比
// 原图：figures/7.24.png（760×757 px）
// 横轴：代词与指代名词之间的句子数（2–3 / 4–5 / 6–7）；
// 纵轴：正确响应百分比（0–100）。按阅读跨度分组（2 红、3 绿、4 青、5 紫）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 760
#set page(width: W*1cm, height: 757 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let R = rgb("#FF0000")
#let G = rgb("#80FF00")
#let C = rgb("#00FFFF")
#let P_ = rgb("#8000FF")

// 每组数据（像素坐标）与线
#let series = (
  (labels: "阅读跨度 2", col: R, pts: ((172,163),(445,344),(718,657))),
  (labels: "阅读跨度 3", col: G, pts: ((172,75),(445,300),(718,563))),
  (labels: "阅读跨度 4", col: C, pts: ((172,50),(445,113),(718,350))),
  (labels: "阅读跨度 5", col: P_, pts: ((172,43),(445,43),(718,43))),
)

#context canvas({
  draw.rect(P(0, 0), P(760, 757), fill: white, stroke: none)
  draw.line(P(148, 36), P(148, 664), stroke: 1.1pt + K)
  draw.line(P(143, 662), P(740, 662), stroke: 1.1pt + K)
  for (x, t) in ((171.5, "2–3"), (444.5, "4–5"), (718, "6–7")) {
    draw.line(P(x, 662), P(x, 669), stroke: 1pt + K)
    draw.content(P(x, 694), [#t], anchor: "center")
  }
  for (y, t) in ((37, "100"), (162.5, "80"), (287.5, "60"), (412.5, "40"), (538, "20"), (662.5, "0")) {
    draw.line(P(141, y), P(148, y), stroke: 1pt + K)
    draw.content(P(135, y), [#t], anchor: "east")
  }
  draw.content(P(440, 727), [信息之间的句子], anchor: "center")
  draw.content(P(44, 350), text(rotate(-90deg, reflow: true)[正确响应（百分比）]), anchor: "center")
  // 折线与十字标记
  for s in series {
    let pts = s.pts
    for i in range(1, pts.len()) {
      draw.line(P(pts.at(i - 1).at(0), pts.at(i - 1).at(1)),
                P(pts.at(i).at(0), pts.at(i).at(1)), stroke: 1.3pt + s.col)
    }
    for (x, y) in pts {
      draw.line(P(x - 9, y), P(x + 9, y), stroke: 1.2pt + s.col)
      draw.line(P(x, y - 9), P(x, y + 9), stroke: 1.2pt + s.col)
    }
  }
  // 图例（左下）：自上而下 5,4,3,2
  for (y, s) in ((512, series.at(3)), (548, series.at(2)), (584, series.at(1)), (620, series.at(0))) {
    draw.rect(P(179, y), P(197, y + 15), fill: s.col, stroke: 0.9pt + K)
    draw.content(P(210, y + 8), [#(s.labels)], anchor: "west")
  }
})
