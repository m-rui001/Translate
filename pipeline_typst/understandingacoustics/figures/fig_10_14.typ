// 图 10.14 另一组阻尼条件下闭管末端压力幅值谱（实线与虚线对比）
#set page(width: 14cm, height: 8.31cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 566
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 坐标映射：x 0..1000 Hz 对应像素 137..922；y 0..7000 Pa 对应行 471..12
#let gx(f) = 137 + (922 - 137) * f / 1000
#let gy(a) = 471 - (471 - 12) * a / 7000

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
  draw.line(P(137, 12), P(137, 471), stroke: 1.2pt + ink)
  draw.line(P(137, 471), P(922, 471), stroke: 1.2pt + ink)
  // x 刻度 0..1000 步长 200
  for k in range(6) {
    let x = gx(k * 200)
    draw.line(P(x, 471), P(x, 479), stroke: 1.1pt + ink)
    draw.content(P(x, 505), anchor: "center", text(size: 11pt)[#(k * 200)])
  }
  // y 刻度 0..7000 步长 1000
  for k in range(8) {
    let y = gy(k * 1000)
    draw.line(P(129, y), P(137, y), stroke: 1.1pt + ink)
    draw.content(P(121, y), anchor: "east", text(size: 10pt)[#(k * 1000)])
  }
  draw.content(P(530, 540), anchor: "center", text(size: 12pt)[频率 [Hz]])
  draw.content(P(38, 260), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[刚性端声压幅值]))
  // 峰值表（f0, 幅值, 半宽）
  let solid = ((159, 6740, 2.0), (269, 2670, 2.0), (367, 5170, 2.0), (527, 5536, 2.0), (700, 3477, 2.0), (875, 1400, 2.0))
  let dashed = ((20, 300, 6.0), (171, 6420, 2.0), (342, 5980, 2.0), (517, 4290, 2.0), (693, 3568, 2.0), (869, 1708, 2.0))
  let pts(peaks) = {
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
