// 图 9.7 每时段每分钟声音数量的三种展示（左：散点；中：箱线图；右：均值柱+误差棒）
#set page(width: 14cm, height: 5.12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1097
#let H = 401
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(225)
#let teal = rgb("#2a7a8a")
#let bluefill = rgb("#a8c0e0")
#let lblue = rgb("#9ac8e8")
#let orange = rgb("#f09a2a")

// 共同 x 类别 11..21（11 个）
#let cats = range(11, 22)

// 每类别典型计数（与图中点位近似）
#let vals = ((0, 1, 4), (0,), (2, 8), (0, 1, 4), (9,), (1, 4, 13), (0, 2), (2, 9), (0, 1, 4, 16), (0, 6), (1, 3, 28))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左：散点 ============
  let x0 = 40
  let x1 = 370
  let y0 = 20
  let y1 = 380
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + luma(170))
  for v in (0, 10, 20, 30) {
    let y = y1 - v / 30 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: 0.35pt + gl)
    draw.content(P(x0 - 8, y), anchor: "east", text(size: 11pt, fill: ink)[#v])
  }
  for i in range(cats.len()) {
    let cx = x0 + (i + 0.5) / cats.len() * (x1 - x0)
    for v in vals.at(i) {
      draw.circle(P(cx, y1 - v / 30 * (y1 - y0)), radius: 4.5 * u, fill: teal, stroke: 0.8pt + ink)
    }
    draw.content(P(cx, y1 + 14), anchor: "center", text(size: 9pt, fill: ink, rotate(55deg, reflow: true)[#(cats.at(i))]))
  }

  // ============ 中：箱线图 ============
  let bx0 = 400
  let bx1 = 730
  draw.rect(P(bx0, y0), P(bx1, y1), fill: white, stroke: 0.8pt + luma(170))
  for v in (0, 10, 20) {
    let y = y1 - v / 30 * (y1 - y0)
    draw.line(P(bx0, y), P(bx1, y), stroke: 0.35pt + gl)
    draw.content(P(bx0 - 8, y), anchor: "east", text(size: 11pt, fill: ink)[#v])
  }
  // 每类别箱线数据：(q1, med, q3, whislo, whishi, outlier?)
  let boxes = ((0.2, 0.6, 1.6, 0, 1.6, 3), (0, 0, 0.6, 0, 0.6, none), (1.5, 2.5, 6.2, 0, 8.5, 16), (0.1, 0.4, 1.0, 0, 1.2, 4), (8.2, 8.5, 9.0, 8.0, 9.2, 13), (0.8, 1.4, 3.4, 0, 4.4, 9), (0.2, 0.5, 1.0, 0, 1.2, 2), (0.8, 2.2, 3.6, 0, 4.2, 9), (0.4, 1.0, 2.2, 0, 2.8, 6), (0.2, 0.6, 1.6, 0, 1.8, 3), (0.6, 2.8, 17.2, 0, 28, 0))
  for i in range(cats.len()) {
    let cx = bx0 + (i + 0.5) / cats.len() * (bx1 - bx0)
    let (q1, med, q3, lo, hi, out) = boxes.at(i)
    let bw = 9
    let yv(v) = y1 - v / 30 * (y1 - y0)
    // 须线
    draw.line(P(cx, yv(lo)), P(cx, yv(q1)), stroke: 0.8pt + ink)
    draw.line(P(cx, yv(q3)), P(cx, yv(hi)), stroke: 0.8pt + ink)
    draw.line(P(cx - 5, yv(hi)), P(cx + 5, yv(hi)), stroke: 0.8pt + ink)
    // 箱体
    draw.rect(P(cx - bw, yv(q3)), P(cx + bw, yv(q1)), fill: bluefill, stroke: 0.9pt + ink)
    draw.line(P(cx - bw, yv(med)), P(cx + bw, yv(med)), stroke: 1.8pt + ink)
    // 离群点
    if out != none and out > hi {
      draw.circle(P(cx, yv(out)), radius: 4 * u, fill: ink, stroke: none)
    }
    draw.content(P(cx, y1 + 14), anchor: "center", text(size: 9pt, fill: ink, rotate(55deg, reflow: true)[#(cats.at(i))]))
  }

  // ============ 右：均值柱 + 误差棒 ============
  let cx0 = 760
  let cx1 = 1090
  draw.rect(P(cx0, y0), P(cx1, y1), fill: white, stroke: 0.8pt + luma(170))
  for v in (0, 3, 6, 9) {
    let y = y1 - v / 10 * (y1 - y0)
    draw.line(P(cx0, y), P(cx1, y), stroke: 0.35pt + gl)
    draw.content(P(cx0 - 8, y), anchor: "east", text(size: 11pt, fill: ink)[#v])
  }
  let means = (0.3, 0.3, 3.6, 3.2, 2.0, 1.4, 2.8, 9.5, 0.9, 0.1, 0.1)
  let errs = (0.25, 0.2, 0.7, 0.6, 0.4, 0.25, 0.9, 1.8, 0.35, 0.1, 0.1)
  for i in range(cats.len()) {
    let cx = cx0 + (i + 0.5) / cats.len() * (cx1 - cx0)
    let bw = 10
    let yv(v) = y1 - v / 10 * (y1 - y0)
    draw.rect(P(cx - bw, yv(means.at(i))), P(cx + bw, y1), fill: lblue, stroke: 0.8pt + ink)
    // 误差棒
    draw.line(P(cx, yv(means.at(i))), P(cx, yv(means.at(i) + errs.at(i))), stroke: 2.2pt + orange)
    draw.line(P(cx - 6, yv(means.at(i) + errs.at(i))), P(cx + 6, yv(means.at(i) + errs.at(i))), stroke: 2.2pt + orange)
    draw.content(P(cx, y1 + 14), anchor: "center", text(size: 9pt, fill: ink, rotate(55deg, reflow: true)[#(cats.at(i))]))
  }
  // y 轴标题
  draw.content(P(14, (y0 + y1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[每分钟声音数量]))
  draw.content(P(392, (y0 + y1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[每分钟声音数量]))
  draw.content(P(750, (y0 + y1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[每分钟声音数量均值]))
})
