// 图 16.2 1975–2005 年球果产量年际变化（柱状等级 + 折线中位数与误差棒）
// 原图 1376×721 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 721
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, lang: "zh", region: "cn")

// 年份（1975–2005 共 31 年）与每年的「球果产量等级」柱高（0–100 尺度）
#let years = range(1975, 2006)
// 等级柱高（原图：大年75，中年50，小年25，无产年/极小年更低）
#let barH = (
  75, 75, 75, 75, 50, 75, 10, 50, 75, 50,
  75, 50, 50, 75, 25, 50, 50, 75, 20, 10,
  50, 75, 50, 25, 50, 50, 25, 25, 50, 25, 5,
)
// 折线：中位数（0–100）与上下误差
#let lineData = (
  (45, 8), (48, 12), (43, 10), (42, 12), (65, 8), (54, 6), (75, 10),
  (63, 8), (36, 6), (40, 5), (48, 5), (54, 4), (72, 4), (58, 5),
  (53, 6), (50, 6), (42, 7), (44, 8), (55, 7), (48, 8), (39, 7),
  (88, 7), (72, 8), (67, 8), (26, 8), (65, 8), (33, 8), (66, 8),
  (42, 8), (56, 7), (78, 8),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x0 = 275
  let x1 = 1238
  let y0 = 22
  let y1 = 590

  // 左轴（无刻度）
  draw.line(P(x0, y0), P(x0, y1), stroke: 1pt + rgb("#333333"))
  // 右轴 0–100（每 10）
  draw.line(P(x1, y0), P(x1, y1), stroke: 1pt + rgb("#333333"))
  for v in range(0, 101, step: 10) {
    let y = y1 - (y1 - y0) * v / 100
    draw.line(P(x1 - 6, y), P(x1, y), stroke: 0.8pt)
    draw.line(P(x1, y), P(x1 + 8, y), stroke: 0.8pt)
    draw.content(P(x1 + 16, y), anchor: "west", text(size: 9pt)[#v])
  }
  draw.line(P(x0, y1), P(x1, y1), stroke: 1pt + rgb("#333333"))

  // 左侧等级文字（沿纵轴）
  let levels = (
    (100, "特大年"), (78, "大年"), (50, "中年"), (26, "小年"),
    (16, "极小年"), (6, "无产年"),
  )
  for (v, lab) in levels {
    let y = y1 - (y1 - y0) * v / 100
    draw.content(P(x0 - 16, y), anchor: "east", text(size: 12pt)[#lab])
  }
  // 左侧竖排总标题
  draw.content(P(26, (y0 + y1) / 2), anchor: "center",
    text(size: 13pt)[#rotate(-90deg, reflow: true)[球果产量中位数]])

  // 年份柱（灰底 + 黑边），位于每个年份中心
  let n = years.len()
  let pitch = (x1 - x0) / n
  let bw = 13
  for (i, h) in barH.enumerate() {
    let cx = x0 + pitch * (i + 0.5)
    let yTop = y1 - (y1 - y0) * h / 100
    draw.rect(P(cx - bw / 2, yTop), P(cx + bw / 2, y1),
      fill: rgb("#BFBFBF"), stroke: 0.7pt + rgb("#222222"))
  }

  // 折线 + 误差棒 + 实心点
  let pts = ()
  for (i, (v, e)) in lineData.enumerate() {
    let cx = x0 + pitch * (i + 0.5)
    let y = y1 - (y1 - y0) * v / 100
    let yh = y1 - (y1 - y0) * (v + e) / 100
    let yl = y1 - (y1 - y0) * (v - e) / 100
    // 误差棒
    draw.line(P(cx, yh), P(cx, yl), stroke: 0.9pt + rgb("#222222"))
    draw.line(P(cx - 6, yh), P(cx + 6, yh), stroke: 0.9pt + rgb("#222222"))
    draw.line(P(cx - 6, yl), P(cx + 6, yl), stroke: 0.9pt + rgb("#222222"))
    pts.push(P(cx, y))
  }
  draw.line(..pts, stroke: 1.4pt + rgb("#222222"))
  for p in pts {
    draw.circle(p, radius: 5.2 * u, fill: rgb("#111111"), stroke: none)
  }

  // 年份标签（竖排 1975–2005）
  for (i, yr) in years.enumerate() {
    let cx = x0 + pitch * (i + 0.5)
    draw.content(P(cx, y1 + 16), anchor: "north",
      text(size: 9pt)[#rotate(-90deg, reflow: true)[#yr]])
  }
  // x 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 122), anchor: "north", text(size: 12pt)[年份])

  // 右侧小注（原图极小文字，示意）
  draw.content(P(1300, 335), anchor: "west", text(size: 4pt)[幼苗死亡率（%）
  (95%置信区间)])
})
