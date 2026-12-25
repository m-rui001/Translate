// 图 1.14：温度加权 A 声级（Temp-WTD Average）刻度条（35–55 dB_A）
#set page(width: 14cm, height: 2.37cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 18pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1088
#let H = 184
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(70)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 边框
  draw.line(P(8, 8), P(1080, 8), stroke: 1.6pt + luma(120))
  draw.line(P(8, 176), P(1080, 176), stroke: 1.6pt + luma(120))
  draw.line(P(8, 8), P(8, 176), stroke: 1.6pt + luma(120))
  draw.line(P(1080, 8), P(1080, 176), stroke: 1.6pt + luma(120))
  // 顶部刻度数字
  for k in range(0, 5) {
    draw.content(P(220 + k * 200, 42), anchor: "center", text(size: 46pt, fill: ink)[#(35 + k * 5)])
  }
  // 下方文字标签
  draw.content(P(228, 130), anchor: "west", text(size: 40pt, fill: ink)[L])
  draw.content(P(250, 158), anchor: "west", text(size: 26pt, fill: ink)[Aeq, 5min])
  draw.content(P(447, 130), anchor: "west", text(size: 40pt, fill: ink)[：温度加权平均（dB])
  draw.content(P(1035, 146), anchor: "west", text(size: 28pt, fill: ink)[A])
  draw.content(P(1048, 130), anchor: "west", text(size: 40pt, fill: ink)[)])
})
