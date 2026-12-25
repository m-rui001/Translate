// 图 4.8 两声源叠加后的合成级与声源级差的关系（同相/反相/不相干）
#set page(width: 9.5cm, height: 5.26cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 567
#let H = 283
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let gl = luma(210)
#let cblue = rgb("#1f5fb5")
#let corange = rgb("#e06a1a")
#let cyellow = rgb("#e0a800")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 120
  let x1 = 540
  let y0 = 22
  let y1 = 226
  // 坐标映射：x 0..30 dB；y -10..8 dB
  let fx(v) = x0 + v / 30 * (x1 - x0)
  let fy(v) = y1 - (v + 10) / 18 * (y1 - y0)
  // 网格
  for i in range(7).map(k => k * 5) {
    draw.line(P(fx(i), y0), P(fx(i), y1), stroke: 0.35pt + gl)
  }
  for i in range(10).map(k => -10 + k * 2) {
    draw.line(P(x0, fy(i)), P(x1, fy(i)), stroke: 0.35pt + gl)
  }
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.7pt + ink)
  // 轴刻度
  for i in range(4).map(k => k * 10) {
    draw.content(P(fx(i), y1 + 14), anchor: "center", text(size: 8pt, fill: ink)[#i])
  }
  for i in range(10).map(k => -10 + k * 2) {
    draw.content(P(x0 - 10, fy(i)), anchor: "east", text(size: 8pt, fill: ink)[#i])
  }
  draw.content(P((x0 + x1) / 2, 264), anchor: "center", text(size: 9pt, fill: ink)[较高声级 − 较低声级（dB）])
  draw.content(P(34, (y0 + y1) / 2), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[合成声级 − 较高声级（dB）]))
  // 曲线函数
  let f-in(d) = 20 * calc.log(1 + calc.pow(10, -d / 20), base: 10)
  let f-out(d) = 20 * calc.log(calc.abs(1 - calc.pow(10, -d / 20)), base: 10)
  let f-inc(d) = 10 * calc.log(1 + calc.pow(10, -d / 10), base: 10)
  // 不相干
  let p3 = ()
  for i in range(0, 301) {
    let d = i / 10
    p3.push(P(fx(d), fy(f-inc(d))))
  }
  draw.line(..p3, stroke: 1.5pt + cyellow)
  // 同相
  let p1 = ()
  for i in range(0, 301) {
    let d = i / 10
    p1.push(P(fx(d), fy(f-in(d))))
  }
  draw.line(..p1, stroke: 1.6pt + cblue)
  // 反相（从约 d=3.2 的 -10 dB 处开始）
  let p2 = ()
  for i in range(33, 301) {
    let d = i / 10
    p2.push(P(fx(d), fy(f-out(d))))
  }
  draw.line(..p2, stroke: 1.6pt + corange)
  // 图例框
  draw.rect(P(186, 22), P(468, 86), fill: white, stroke: 0.7pt + ink)
  draw.line(P(200, 38), P(240, 38), stroke: 1.6pt + cblue)
  draw.content(P(248, 38), anchor: "west", text(size: 7.4pt, fill: ink)[相干（同相）])
  draw.line(P(200, 56), P(240, 56), stroke: 1.6pt + corange)
  draw.content(P(248, 56), anchor: "west", text(size: 7.4pt, fill: ink)[相干（反相）])
  draw.line(P(200, 74), P(240, 74), stroke: 1.6pt + cyellow)
  draw.content(P(248, 74), anchor: "west", text(size: 7.4pt, fill: ink)[非相干])
})
