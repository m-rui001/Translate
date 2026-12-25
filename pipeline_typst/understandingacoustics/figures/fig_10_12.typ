// 图 10.12 闭管末端压力幅值谱：实线（开口端阻尼小）与虚线（阻尼大）的多个共振峰
#set page(width: 14cm, height: 7.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 527
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 坐标映射：x 0..1000 Hz 对应像素 134..922；y 0..7000 Pa 对应行 432..12
#let gx(f) = 134 + (922 - 134) * f / 1000
#let gy(a) = 432 - (432 - 12) * a / 7000

// 多洛伦兹峰叠加
#let spec(f, peaks) = {
  let s = 0
  for (f0, a, w) in peaks {
    s += a / (1 + ((f - f0) / w) * ((f - f0) / w))
  }
  s
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(134, 12), P(134, 432), stroke: 1.2pt + ink)
  draw.line(P(134, 432), P(922, 432), stroke: 1.2pt + ink)
  // x 刻度 0..1000 步长 200
  for k in range(6) {
    let x = gx(k * 200)
    draw.line(P(x, 432), P(x, 440), stroke: 1.1pt + ink)
    draw.content(P(x, 466), anchor: "center", text(size: 11pt)[#(k * 200)])
  }
  // y 刻度 0..7000 步长 1000
  for k in range(8) {
    let y = gy(k * 1000)
    draw.line(P(126, y), P(134, y), stroke: 1.1pt + ink)
    draw.content(P(118, y), anchor: "east", text(size: 10pt)[#(k * 1000)])
  }
  draw.content(P(530, 500), anchor: "center", text(size: 12pt)[频率 [Hz]])
  draw.content(P(36, 240), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[刚性端声压幅值]))
  // 实线峰值（f0, 幅值, 半宽）
  let solid = ((66, 2883, 2.0), (192, 6020, 2.0), (354, 6300, 2.0), (524, 4817, 2.0), (697, 3200, 2.0), (875, 1050, 2.0))
  let dashed = ((10, 60, 5.0), (171, 6550, 2.0), (342, 6017, 2.0), (515, 4350, 2.0), (691, 3533, 2.0), (869, 1683, 2.0))
  // 变密度采样：峰附近加密
  let pts(peaks, dash: false) = {
    let out = ()
    for i in range(1000) {
      let f = 1000 * i / 999
      out.push(P(gx(f), gy(spec(f, peaks))))
    }
    out
  }
  draw.line(..pts(dashed), stroke: 1.3pt + ink, dash: "dashed")
  draw.line(..pts(solid), stroke: 1.5pt + ink)
})
