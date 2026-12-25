// =====================================================================
// 图 14.8 —— 三维瀑布图：压力 P 随探针频率与反射率 |R| 的变化（另一量程）
// 原图：figures/fig_14.8.png（768×626 px）
//   竖直轴 P (Pa)（0–15000）；右前轴 Probe Frequency (MHz)（2–10）
//   左后轴 |R|（0–0.015）；表面为谐波峰脊构成的三维网格
// 坐标沿用原图像素（左上原点，y 向下）；用参数化网格投影绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 768
#let H = 626
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 三维投影：原点 (130,500)，频率轴→(700,480)，|R| 轴→(110,365)，竖直→390px
#let O = (130, 500)
#let UF = ((700 - 130) / 8, (480 - 500) / 8)
#let UR = ((110 - 130), (365 - 500))
#let proj(f, r, p) = (
  O.at(0) + UF.at(0) * (f - 2) + UR.at(0) * r,
  O.at(1) + UF.at(1) * (f - 2) + UR.at(1) * r - 390 * p / 15000
)

// 高度函数：谐波峰脊，高频处更尖更高
#let h(f, r) = {
  let sum = 0
  for j in range(3, 10) {
    let amp = (0.18 + 0.82 * r) * (0.30 + 0.70 * calc.pow((j - 2) / 8, 1.2))
    sum = sum + amp * calc.exp(-calc.pow((f - j) / 0.10, 2))
  }
  let base = 0.08 * (0.2 + 0.8 * r)
  (sum + base) * 15000
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标外框
  draw.line(P(O.at(0), O.at(1)), P(O.at(0), O.at(1) - 390), stroke: 1.4pt)
  draw.line(P(O.at(0), O.at(1)), P(700, 480), stroke: 1.4pt)
  draw.line(P(O.at(0), O.at(1)), P(110, 365), stroke: 1.4pt)
  draw.line(P(O.at(0), O.at(1) - 390), P(700, 480 - 390), stroke: 1.2pt)
  draw.line(P(700, 480), P(700, 480 - 390), stroke: 1.2pt)
  draw.line(P(110, 365), P(110, 365 - 390), stroke: 1.2pt)
  draw.line(P(O.at(0), O.at(1) - 390), P(110, 365 - 390), stroke: 1.2pt)
  draw.line(P(110, 365 - 390), P(700, 480 - 390), stroke: 1.2pt)

  // 竖直轴刻度 0,5000,10000,15000
  for (lab, v) in (("0", 0), ("5000", 5000), ("10000", 10000), ("15000", 15000)) {
    let y = O.at(1) - 390 * v / 15000
    draw.line(P(O.at(0) - 8, y), P(O.at(0), y), stroke: 1pt)
    draw.content(P(O.at(0) - 14, y), text(size: 10pt, weight: "bold")[#lab], anchor: "east")
  }
  draw.content(P(88, 250), text(size: 12pt, weight: "bold")[p（Pa）], anchor: "center")

  // 频率轴刻度
  for i in range(0, 5) {
    let f = 2 + 2 * i
    let q = proj(f, 0, 0)
    draw.line(P(q.at(0), q.at(1)), P(q.at(0) - 4, q.at(1) + 10), stroke: 1pt)
    draw.content(P(q.at(0), q.at(1) + 30), text(size: 10pt, weight: "bold")[#f], anchor: "center")
  }
  draw.content(P(430, 580), text(size: 12pt, weight: "bold")[探头频率（MHz）], anchor: "center")
  // |R| 轴刻度 0, 0.005, 0.01, 0.015
  for (lab, r) in (("0", 0), ("0.005", 1 / 3), ("0.01", 2 / 3), ("0.015", 1)) {
    let q = proj(2, r, 0)
    draw.line(P(q.at(0), q.at(1)), P(q.at(0) - 10, q.at(1) - 2), stroke: 1pt)
    draw.content(P(q.at(0) - 15, q.at(1) - 4), text(size: 10pt, weight: "bold")[#lab], anchor: "east")
  }
  draw.content(P(32, 470), text(size: 11pt, weight: "bold")[|R|], anchor: "center")

  // 网格曲面
  for j in range(0, 13) {
    let r = j / 12
    let pts = ()
    for i in range(0, 161) {
      let f = 2 + 8 * i / 160
      let q = proj(f, r, h(f, r))
      pts.push((q.at(0), q.at(1)))
    }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: 0.55pt + luma(70))
  }
  for j in range(0, 41) {
    let f = 2 + 8 * j / 40
    let pts = ()
    for i in range(0, 41) {
      let r = i / 40
      let q = proj(f, r, h(f, r))
      pts.push((q.at(0), q.at(1)))
    }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: 0.45pt + luma(110))
  }

  // 外框重描
  draw.line(P(O.at(0), O.at(1)), P(O.at(0), O.at(1) - 390), stroke: 1.4pt)
  draw.line(P(O.at(0), O.at(1)), P(700, 480), stroke: 1.4pt)
  draw.line(P(O.at(0), O.at(1)), P(110, 365), stroke: 1.4pt)
})
