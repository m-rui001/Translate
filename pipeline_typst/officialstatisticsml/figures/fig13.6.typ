// 图 13.6　2020 年 2 月至 2021 年 4 月西班牙全国工业生产周转指数年度变动率的早期估计
// 三个批次面板：灰色圆点 advanced ± rmse（误差棒）、红色方块 final、蓝色三角 initial；
// 右侧条带 general；纵轴约 -0.50 至 0.75。
#set page(width: 15cm, height: 15cm * 972 / 1346, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1346
#let H = 972
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.content(P(673, 28), text(size: 9.6pt, weight: "bold", fill: luma(15))[Industrial Turnover Index Annual Rate])
  draw.content(P(150, 68), anchor: "west", text(size: 6.0pt, fill: luma(25))[Index Version])
  draw.circle(P(330, 68), radius: 3.0 * u, fill: luma(80), stroke: none)
  draw.content(P(340, 68), anchor: "west", text(size: 5.8pt, fill: luma(25))[advanced ± rmse])
  draw.rect(P(500, 64), P(510, 74), fill: rgb("#c0392b"), stroke: none)
  draw.content(P(516, 68), anchor: "west", text(size: 5.8pt, fill: luma(25))[final])
  draw.line(P(620, 74), P(630, 60), P(640, 74), close: true, fill: rgb("#3a4ab0"), stroke: none)
  draw.content(P(646, 68), anchor: "west", text(size: 5.8pt, fill: luma(25))[initial])

  let heads = ([batch 1: t+20], [batch 2: t+27], [batch 3: t+38])
  let pxs = (62, 400, 738)
  let pw = 330
  let y0 = 100
  let y1 = 860
  let ymin = -0.5
  let ymax = 0.75
  let Y(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)
  let months = ("01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12")
  for (ci, px) in pxs.enumerate() {
    draw.rect(P(px, 85), P(px + pw, 110), fill: luma(215), stroke: 0.5pt + luma(140))
    draw.content(P(px + pw / 2, 97), text(size: 7.0pt, fill: luma(20), heads.at(ci)))
    draw.rect(P(px, y0), P(px + pw, y1), fill: rgb("#fafafa"), stroke: 0.6pt + luma(100))
    for k in range(0, 6) {
      let v = -0.5 + k * 0.25
      let yy = Y(v)
      draw.line(P(px, yy), P(px + pw, yy), stroke: 0.3pt + luma(215))
      if ci == 0 { draw.content(P(px - 8, yy), anchor: "east", text(size: 6.0pt, fill: luma(25))[#(v)]) }
    }
    // 年度变动率的示意序列（负值在 2020 年中，末尾升高）
    let vals = ()
    for i in range(24) {
      let v = 0.05 * calc.sin(i * 0.8) - 0.3 * calc.exp(-calc.pow((i - 4) / 3.5, 2)) + 0.1 * calc.exp(-calc.pow((i - 10) / 2.0, 2))
      if i > 19 { v = (i - 19) * 0.17 + 0.05 * calc.sin(i) }
      vals.push(v)
    }
    let X(i) = px + 10 + i * ((pw - 20) / 23)
    for i in range(24) {
      if calc.rem(i, 2) == 0 {
        let err = 0.10 + 0.05 * calc.sin(i * 1.3)
        draw.line(P(X(i), Y(vals.at(i) - err)), P(X(i), Y(vals.at(i) + err)), stroke: 0.5pt + luma(40))
        draw.line(P(X(i) - 2.5, Y(vals.at(i) - err)), P(X(i) + 2.5, Y(vals.at(i) - err)), stroke: 0.5pt + luma(40))
        draw.line(P(X(i) - 2.5, Y(vals.at(i) + err)), P(X(i) + 2.5, Y(vals.at(i) + err)), stroke: 0.5pt + luma(40))
      }
    }
    for i in range(1, 24) {
      draw.line(P(X(i - 1), Y(vals.at(i - 1))), P(X(i), Y(vals.at(i))), stroke: 0.6pt + luma(35), dash: (3pt, 2pt))
    }
    for i in range(24) {
      let yy = vals.at(i)
      draw.circle(P(X(i), Y(yy)), radius: 3.2 * u, fill: luma(70), stroke: none)
      if calc.rem(i, 2) == 0 {
        draw.rect(P(X(i) - 3.5, Y(yy - 0.14) - 3.5), P(X(i) + 3.5, Y(yy - 0.14) + 3.5), fill: rgb("#c0392b"), stroke: none)
      }
      draw.line(P(X(i), Y(yy - 0.1) - 5), P(X(i) + 4.2, Y(yy - 0.1) + 3), P(X(i) - 4.2, Y(yy - 0.1) + 3), close: true, fill: rgb("#3a4ab0"), stroke: none)
    }
    for jj in range(12) {
      let i = jj * 2
      let m = months.at(calc.rem(i, 12))
      draw.content(P(X(i), y1 + 8), anchor: "north-east", rotate(-60deg, reflow: true, text(size: 5.0pt, fill: luma(45))[#m/#(20 + calc.floor(i / 12))]))
    }
  }
  draw.rect(P(1092, 100), P(1127, 860), fill: luma(225), stroke: 0.5pt + luma(140))
  draw.content(P(1110, 480), rotate(-90deg, reflow: true, text(size: 7.0pt, fill: luma(20))[general]))
})
