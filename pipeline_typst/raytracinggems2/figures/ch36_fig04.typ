// ============================================================
// 图 36-4：四条流水线阶段（数据采集、BoS 偏折计算、层析重建、
// 交互可视化），以圆形图示和箭头串联，底部 POWERFLOW 标识。
// 849×362 像素；圆内照片内容用矢量图符近似。
// ============================================================
#set page(width: 849pt, height: 362pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(130, 190, 60)
#let lgreen = rgb(200, 230, 150)
#let blue = rgb(40, 120, 190)

#let circle-img(cx, cy, r) = {
  // 外圈绿环 + 浅绿底
  draw.circle(P(cx, cy), radius: r + 7, fill: lgreen, stroke: 3pt + green)
  draw.circle(P(cx, cy), radius: r, fill: rgb(235, 240, 235), stroke: 1pt + green)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 362), fill: white, stroke: none)

  // 四个圆形图示
  let cx = (100, 294, 488, 682); let cy = 160; let r = 58
  // 标签
  let labels = ("数据\n采集", "BoS 偏折\n计算", "层析\n重建", "交互式\n可视化")
  for k in range(4) {
    let (a, b) = (labels.at(k).split("\n").at(0), labels.at(k).split("\n").at(1))
    draw.content(P(cx.at(k), 62), anchor: "center", text(size: 13pt)[#a])
    draw.content(P(cx.at(k), 78), anchor: "center", text(size: 13pt)[#b])
    circle-img(cx.at(k), cy, r)
  }
  // 1) 数据采集：相机/镜头图标
  let c1x = cx.at(0)
  draw.circle(P(c1x - 14, cy), radius: 30, fill: rgb(150, 170, 180), stroke: 2pt + black)
  draw.circle(P(c1x - 14, cy), radius: 18, fill: rgb(230, 240, 245), stroke: 1.5pt + black)
  draw.line(..(P(c1x + 18, cy - 14), P(c1x + 48, cy - 28), P(c1x + 48, cy + 28), P(c1x + 18, cy + 14)), close: true, fill: rgb(120, 140, 150), stroke: 1pt + black)
  // 2) BoS 偏折：弯箭头 + 三色小三角
  let c2x = cx.at(1)
  draw.line(P(c2x - 30, cy - 40), P(c2x + 20, cy - 10), stroke: 2pt + rgb(70, 120, 160))
  draw.line(P(c2x + 20, cy - 10), P(c2x - 20, cy + 10), stroke: 2pt + rgb(70, 120, 160))
  draw.line(P(c2x, cy - 10), P(c2x, cy + 42), stroke: 2pt + rgb(70, 120, 160))
  draw.line(..(P(c2x - 14, cy + 30), P(c2x, cy + 44), P(c2x + 14, cy + 30)), close: true, fill: rgb(80, 150, 200), stroke: none)
  // 3) 层析重建：曲线 + 轴
  let c3x = cx.at(2)
  draw.line(P(c3x - 38, cy + 28), P(c3x + 34, cy + 28), stroke: 1.5pt + black)
  draw.line(P(c3x - 30, cy + 36), P(c3x - 30, cy - 34), stroke: 1.5pt + black)
  draw.bezier(P(c3x - 26, cy - 20), P(c3x + 26, cy - 24), P(c3x - 8, cy - 40), P(c3x + 8, cy + 20), stroke: 1.6pt + rgb(120, 60, 140))
  // 4) 交互可视化：蓝色体数据 blob
  let c4x = cx.at(3)
  draw.circle(P(c4x, cy), radius: 36, fill: rgb(180, 215, 240), stroke: none)
  for k in range(24) {
    let a = k * 15deg
    draw.circle(P(c4x + calc.cos(a) * (18 + 8 * calc.sin(a * 3)), cy + calc.sin(a) * (20 + 6 * calc.cos(a * 2))), radius: 3.5, fill: blue.transparentize(30%), stroke: none)
  }

  // 连接箭头
  for k in range(3) {
    let xa = cx.at(k) + r + 14; let xb = cx.at(k + 1) - r - 14
    draw.line(P(xa, cy), P(xb, cy), stroke: 2pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  }

  // 底部 POWERFLOW 标识
  draw.line(P(390, 288), P(430, 262), stroke: 3pt + rgb(40, 120, 190))
  draw.line(P(430, 262), P(460, 292), stroke: 3pt + rgb(60, 160, 200))
  draw.line(P(460, 292), P(495, 262), stroke: 3pt + rgb(120, 190, 60))
  draw.content(P(440, 320), anchor: "center", text(size: 13pt, fill: rgb(40, 120, 190))[POWERFLOW])

  draw.line(P(14, 344), P(836, 344), stroke: 4pt + rgb(0, 71, 49))
})
