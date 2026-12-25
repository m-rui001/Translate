// 图 2.25 校准麦克风（50 mV/Pa）与未校准麦克风对同一扬声器信号的响应对比
#set page(width: 14cm, height: 3.80cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1127
#let H = 306
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let green = rgb("#1f9a2e")
#let bluewave = rgb("#6f8fd8")

// 正弦波虚线参考线
#let sineplot(x0, x1, y0, amp, labelA, dotted, solid) = {
  // 坐标轴
  draw.line(P(x0, y0 - amp - 18), P(x0, y0 + amp + 18), stroke: 0.6pt + luma(150))
  draw.line(P(x0, y0), P(x1, y0), stroke: 0.5pt + luma(150))
  // 虚线参考幅值
  draw.line(P(x0, y0 - dotted), P(x1, y0 - dotted), stroke: (paint: luma(150), thickness: 0.6pt, dash: (4pt, 2pt)))
  // 实线正弦（约 4.5 个周期）
  let pts = ()
  for i in range(361) {
    let t = i / 360
    pts.push(P(x0 + t * (x1 - x0), y0 - solid * calc.sin(t * 4.5 * 360deg)))
  }
  draw.line(..pts, stroke: 1.0pt + ink)
  // 幅值标注
  draw.content(P(x0 - 10, y0 - amp - 10), anchor: "east", text(size: 7pt, fill: ink)[A])
  draw.content(P(x0 - 8, y0 - dotted - 6), anchor: "east", text(size: 6.8pt, fill: ink)[#labelA])
  draw.content(P(x0 - 10, y0), anchor: "east", text(size: 6.8pt, fill: ink)[0])
  draw.content(P(x0 - 10, y0 + amp + 6), anchor: "east", text(size: 7pt, fill: ink)[-A])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧扬声器（喇叭）
  draw.line(..(P(10, 150), P(38, 146), P(48, 128), P(56, 120), P(56, 176), P(48, 168), P(38, 150), P(10, 146)), close: true, fill: ink, stroke: ink)
  draw.content(P(52, 212), anchor: "center", text(size: 8.4pt, fill: ink)[扬声器])
  // 向右扩散的声波弧（由小到大，蓝紫色渐变）
  let n = 6
  for i in range(n) {
    let r = 42 + i * 34
    let col = rgb("#c9d4ee").lighten(i * 8%)
    // 用四分之一椭圆弧近似
    let pts = ()
    for k in range(21) {
      let a = (-42 + k * 4.2) * 1deg
      pts.push(P(140 + calc.cos(a) * r, 148 + calc.sin(a) * r))
    }
    draw.line(..pts, stroke: 4.5pt + col)
  }

  // 上方：校准麦克风
  draw.content(P(290, 40), anchor: "west", text(size: 9.4pt, fill: ink)[50 mV/Pa])
  draw.content(P(290, 68), anchor: "west", text(size: 9.4pt, fill: ink)[校准传声器])
  // 话筒本体（细长黑灰色）
  draw.rect(P(292, 100), P(400, 122), fill: luma(60), stroke: luma(30))
  draw.circle(P(296, 111), radius: 10 * u, fill: luma(110), stroke: 1.2pt + luma(30))
  for i in range(8) {
    draw.line(P(305 + i * 6, 104), P(305 + i * 6, 118), stroke: 0.8pt + luma(130))
  }
  // 线缆
  draw.line(P(400, 111), P(455, 111), stroke: 2pt + ink)
  draw.line(P(455, 111), P(490, 118), stroke: 2pt + ink)
  draw.line(P(490, 118), P(520, 116), stroke: 2pt + ink)
  draw.line(P(520, 116), P(600, 114), stroke: 2pt + ink)
  // 绿色箭头
  draw.line(P(640, 128), P(710, 96), stroke: 1.6pt + green)
  draw.line(..(P(710, 96), P(694, 100), P(704, 112)), close: true, fill: green, stroke: none)

  // 下方：未校准麦克风
  draw.rect(P(292, 190), P(420, 212), fill: luma(60), stroke: luma(30))
  draw.circle(P(305, 201), radius: 13 * u, fill: luma(85), stroke: 1.2pt + luma(30))
  for i in range(8) {
    draw.line(P(320 + i * 7, 194), P(320 + i * 7, 208), stroke: 0.8pt + luma(130))
  }
  draw.line(P(420, 201), P(470, 201), stroke: 2pt + ink)
  draw.line(P(470, 201), P(505, 208), stroke: 2pt + ink)
  draw.line(P(505, 208), P(535, 206), stroke: 2pt + ink)
  draw.line(P(535, 206), P(605, 204), stroke: 2pt + ink)
  draw.content(P(290, 262), anchor: "west", text(size: 9.4pt, fill: ink)[未校准传声器])
  draw.line(P(640, 238), P(710, 275), stroke: 1.6pt + green)
  draw.line(..(P(710, 275), P(694, 262), P(690, 278)), close: true, fill: green, stroke: none)

  // 右上：输出波形（0.3A / -A）
  sineplot(880, 1120, 52, 42, "0.3A", 28, 13)
  // 右下：输出波形（0.7A / -A）
  sineplot(880, 1120, 215, 78, "0.7A", 55, 55)
})
