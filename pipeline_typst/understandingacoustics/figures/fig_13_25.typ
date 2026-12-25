// 图 13.25：双共振峰幅频曲线（f₋ = 18,374 Hz 与 f₊ = 18,461 Hz）
#set page(width: 10.66cm, height: 8.97cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 698
#let H = 587
#let u = 10.66 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(64, 20), P(690, 553), stroke: 2.6pt + ink)
  // 双峰曲线（两个洛伦兹型峰，中心 175 与 520，峰顶 y=137）
  let curve = range(0, 627).map(i => {
    let x = 64 + i
    let y1 = 420 / (1 + calc.pow((x - 175) / 27, 2))
    let y2 = 420 / (1 + calc.pow((x - 520) / 27, 2))
    P(x, 550 - y1 - y2)
  })
  draw.line(..curve, stroke: 2.6pt + ink)
  // 标注文字与向下箭头
  draw.content(P(160, 80), anchor: "center", text(size: 10pt, fill: ink)[f#sub[-] 18,374 Hz])
  draw.line(P(175, 104), P(175, 126), stroke: 2pt + ink)
  draw.line(P(175, 126), P(169, 114), stroke: 2pt + ink)
  draw.line(P(175, 126), P(181, 114), stroke: 2pt + ink)
  draw.content(P(505, 80), anchor: "center", text(size: 10pt, fill: ink)[f#sub[+] 18,461 Hz])
  draw.line(P(520, 104), P(520, 126), stroke: 2pt + ink)
  draw.line(P(520, 126), P(514, 114), stroke: 2pt + ink)
  draw.line(P(520, 126), P(526, 114), stroke: 2pt + ink)
  // 纵轴标题与箭头
  draw.content(P(30, 290), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[幅值（dB）]))
  draw.line(P(48, 400), P(48, 218), stroke: 2pt + ink)
  draw.line(P(48, 218), P(42, 232), stroke: 2pt + ink)
  draw.line(P(48, 218), P(54, 232), stroke: 2pt + ink)
  // 横轴端点标注
  draw.content(P(78, 574), anchor: "center", text(size: 10pt, fill: ink)[18 300])
  draw.content(P(650, 574), anchor: "center", text(size: 10pt, fill: ink)[18 550])
})
