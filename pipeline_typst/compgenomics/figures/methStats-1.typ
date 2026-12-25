// 每个碱基 CpG 甲基化百分比直方图（test2 样本，蓝色柱 + 百分比标注）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 90), text(size: 7.8pt, weight: "bold")[CpG 甲基化百分比直方图], anchor: "center")
  draw.content(P(520, 152), text(size: 5.3pt)[test2], anchor: "center")
  let x0 = 180
  let x1 = 850
  let y0 = 220
  let y1 = 744
  // 数据坐标 x 0..100，y 0..820
  let px(v) = x0 + (x1 - x0) * v / 100
  let py(v) = y1 - (y1 - y0) * v / 820
  // 10 个 10% 宽的柱： (下界, 高度, 标签)
  let bars = ((0, 470, "23.5"), (10, 32, "1.6"), (20, 24, "1.2"), (30, 36, "1.8"), (40, 58, "2.9"),
    (50, 78, "3.9"), (60, 106, "5.3"), (70, 132, "6.6"), (80, 286, "14.3"), (90, 785, "30.8"))
  for (lo, h, lab) in bars {
    draw.rect(P(px(lo), py(h)), P(px(lo + 10), py(0)), fill: rgb("#4472d8"), stroke: 1.6pt + black)
    draw.content(P(px(lo + 5), py(h) - 16), text(size: 5.3pt)[#lab], anchor: "center")
  }
  // 轴
  draw.line(P(px(0), py(0)), P(px(100), py(0)), stroke: 1.6pt + black)
  for v in (0, 20, 40, 60, 80, 100) {
    draw.line(P(px(v), py(0)), P(px(v), py(0) - 18), stroke: 1.6pt + black)
    draw.content(P(px(v), py(0) + 44), text(size: 6.4pt)[#v], anchor: "center")
  }
  draw.line(P(x0, py(0)), P(x0, py(800)), stroke: 1.6pt + black)
  for v in (0, 200, 400, 600, 800) {
    draw.line(P(x0, py(v)), P(x0 - 18, py(v)), stroke: 1.6pt + black)
    draw.content(P(x0 - 40, py(v)), text(size: 6.4pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(54, 482), text(size: 6.7pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
  draw.content(P(520, 900), text(size: 6.7pt)[每碱基的甲基化百分比], anchor: "center")
})
