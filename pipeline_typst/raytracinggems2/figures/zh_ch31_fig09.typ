// ============================================================
// 图 zh-31-9：移轴/铰链几何（849×688 像素）
// 传感器、镜头与像平面倾斜，虚线表示焦平面/铰链线；绿色为有效区域。
// ============================================================
#set page(width: 849pt, height: 688pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let yel = rgb(255, 240, 150).transparentize(35%)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 688), fill: white, stroke: none)
  // 光轴
  draw.line(P(0, 340), P(820, 340), stroke: 1.2pt + rgb(120, 120, 120))
  // 黄色光锥
  draw.line(..(P(90, 210), P(330, 300), P(330, 380), P(90, 480)), close: true, fill: yel, stroke: none)
  draw.line(..(P(350, 300), P(720, 190), P(720, 540), P(350, 380)), close: true, fill: yel, stroke: none)
  // 传感器竖条（绿色）
  draw.line(P(90, 200), P(90, 490), stroke: 5pt + rgb(90, 170, 90))
  draw.line(P(88, 160), P(88, 560), stroke: (paint: black, thickness: 1.1pt, dash: (6pt, 5pt)))
  // 镜头
  let lpts = ()
  for i in range(16) {
    let t = -1 + 2 * i / 15
    lpts.push(P(332 + 9 * (1 - t * t), 340 + 52 * t))
  }
  for i in range(16) {
    let t = 1 - 2 * i / 15
    lpts.push(P(356 - 9 * (1 - t * t), 340 + 52 * t))
  }
  draw.line(..lpts, close: true, fill: rgb(210, 210, 210).transparentize(30%), stroke: 1.2pt + rgb(100, 100, 100))
  // 倾斜的焦平面与像面虚线
  draw.line(P(80, 590), P(760, 120), stroke: (paint: black, thickness: 1.2pt, dash: (7pt, 5pt)))
  draw.line(P(420, 590), P(820, 210), stroke: (paint: rgb(60, 150, 60), thickness: 1.4pt, dash: (7pt, 5pt)))
  draw.line(P(720, 190), P(720, 560), stroke: (paint: black, thickness: 1.1pt, dash: (6pt, 5pt)))
  // 标注
  draw.content(P(50, 80), anchor: "center", text(size: 14pt)[传感器])
  draw.content(P(340, 80), anchor: "center", text(size: 14pt)[镜头])
  draw.content(P(760, 80), anchor: "center", text(size: 14pt)[像平面])
  draw.content(P(600, 600), anchor: "center", text(size: 14pt)[焦平面])
  draw.content(P(480, 560), anchor: "center", text(size: 14pt)[铰链线])
  // 底部绿色分隔线
  draw.line(P(14, 665), P(836, 665), stroke: 5pt + rgb(0, 71, 49))
})
