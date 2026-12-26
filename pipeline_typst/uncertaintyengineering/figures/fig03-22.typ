// =====================================================================
// 图 3.22 —— 四面体桁架隔振模块（200 mm）与试验台架（500 mm）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-22.png（1014×437 px）
// 画面：(a) 左：由四面体模块、弹簧—阻尼器、导向元件、上下桁架、
//   固定支承与弹性支脚组成的隔振单元，标尺 200 mm；
//   (b) 右：导向导轨、载荷框架、振动基础、刚性试验台架的试验装置，标尺 500 mm。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 1014
#set page(width: 14cm, height: 437 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#b0b0b0")

// 弹簧符号（竖直）
#let spring(x, y0, y1) = {
  let n = 6
  let pts = ()
  for i in range(0, n * 2 + 1) {
    let yy = y0 + (y1 - y0) * i / (n * 2)
    let xx = if i == 0 or i == n * 2 { x } else if calc.rem(i, 2) == 1 { x - 7 } else { x + 7 }
    pts.push((xx, yy))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + ink)
}

#canvas({
  draw.rect(P(0, 0), P(1014, 437), fill: white, stroke: none)

  // ================= (a) 隔振模块 =================
  // 固定支承（顶部）
  draw.line(P(150, 70), P(290, 70), stroke: 1.4pt + ink)
  for i in range(8) {
    draw.line(P(155 + i * 18, 70), P(145 + i * 18, 55), stroke: 0.8pt + ink)
  }
  // 上桁架
  draw.line(P(170, 100), P(270, 100), stroke: 1.4pt + ink)
  draw.line(P(170, 100), P(220, 75), P(270, 100), stroke: 1.0pt + ink)
  // 中央支柱与弹簧—阻尼器
  draw.line(P(220, 100), P(220, 150), stroke: 1.2pt + ink)
  spring(240, 100, 180)
  // 四面体模块
  draw.line(P(160, 150), P(280, 150), P(220, 125), close: true, stroke: 1.0pt + ink)
  draw.line(P(180, 180), P(290, 180), P(235, 155), close: true, stroke: 1.0pt + ink)
  // 导向元件
  draw.line(P(300, 100), P(300, 190), stroke: 1.2pt + ink)
  draw.rect(P(292, 130), P(308, 155), fill: g1, stroke: 0.8pt + ink)
  // 下桁架
  draw.line(P(160, 210), P(300, 210), stroke: 1.4pt + ink)
  draw.line(P(160, 210), P(230, 185), P(300, 210), stroke: 1.0pt + ink)
  // 弹性支脚
  for x in (180, 280) {
    draw.line(P(x, 210), P(x, 235), stroke: 1.0pt + ink)
    spring(x, 235, 255)
    draw.line(P(x - 10, 255), P(x + 10, 255), stroke: 1.0pt + ink)
  }
  // 底座
  draw.line(P(120, 270), P(340, 270), stroke: 1.4pt + ink)
  for i in range(12) {
    draw.line(P(125 + i * 18, 270), P(115 + i * 18, 285), stroke: 0.8pt + ink)
  }

  // 标注
  draw.content(P(85, 72), text(size: 8.5pt)[固定支承], anchor: "center")
  draw.content(P(352, 105), text(size: 8.5pt)[上桁架], anchor: "center")
  draw.content(P(372, 150), text(size: 8.5pt)[四面体模块], anchor: "center")
  draw.content(P(370, 195), text(size: 8.5pt)[导向元件], anchor: "center")
  draw.content(P(372, 245), text(size: 8.5pt)[弹簧—阻尼器], anchor: "center")
  draw.content(P(366, 290), text(size: 8.5pt)[下桁架], anchor: "center")
  draw.content(P(366, 330), text(size: 8.5pt)[弹性支脚], anchor: "center")
  draw.line(P(240, 250), P(320, 235), stroke: 0.7pt + ink)
  // 标尺 200 mm
  draw.line(P(60, 100), P(60, 270), stroke: 1.0pt + ink)
  draw.line(P(55, 100), P(65, 100), stroke: 0.9pt + ink)
  draw.line(P(55, 270), P(65, 270), stroke: 0.9pt + ink)
  draw.content(P(40, 185), text(size: 8.5pt, rotate(-90deg, reflow: true)[200 mm]), anchor: "center")
  draw.content(P(150, 410), text(size: 10.5pt)[(a)], anchor: "center")

  // ================= (b) 试验台架 =================
  // 刚性台架框架（整体左移，为右侧文字标注留出空间）
  draw.rect(P(555, 120), P(855, 210), stroke: 1.3pt + ink)
  draw.rect(P(575, 140), P(835, 190), stroke: 1.0pt + ink)
  // 导向导轨（两根竖线）
  draw.line(P(635, 80), P(635, 320), stroke: 1.2pt + ink)
  draw.line(P(775, 80), P(775, 320), stroke: 1.2pt + ink)
  // 载荷框架
  draw.line(P(590, 240), P(835, 240), stroke: 1.4pt + ink)
  draw.rect(P(675, 225), P(735, 265), fill: g1, stroke: 1.0pt + ink)
  // 振动基础
  draw.rect(P(555, 320), P(855, 345), fill: g1, stroke: 1.0pt + ink)
  // 底座支腿
  draw.line(P(600, 345), P(600, 390), stroke: 1.2pt + ink)
  draw.line(P(810, 345), P(810, 390), stroke: 1.2pt + ink)
  draw.line(P(535, 390), P(875, 390), stroke: 1.1pt + ink)

  // 标注（右侧文字左对齐，避免压住图形或越出页面）
  draw.content(P(448, 72), text(size: 8.5pt)[导向导轨], anchor: "center")
  draw.line(P(492, 78), P(632, 88), stroke: 0.7pt + ink)
  draw.content(P(866, 170), text(size: 8.5pt)[刚性试验台架], anchor: "west")
  draw.line(P(863, 170), P(857, 170), stroke: 0.7pt + ink)
  draw.content(P(866, 240), text(size: 8.5pt)[载荷框架], anchor: "west")
  draw.line(P(863, 240), P(838, 240), stroke: 0.7pt + ink)
  draw.content(P(866, 330), text(size: 8.5pt)[振动基础], anchor: "west")
  draw.line(P(863, 330), P(857, 330), stroke: 0.7pt + ink)
  // 标尺 500 mm
  draw.line(P(505, 120), P(505, 345), stroke: 1.0pt + ink)
  draw.line(P(500, 120), P(510, 120), stroke: 0.9pt + ink)
  draw.line(P(500, 345), P(510, 345), stroke: 0.9pt + ink)
  draw.content(P(482, 232), text(size: 8.5pt, rotate(-90deg, reflow: true)[500 mm]), anchor: "center")
  draw.content(P(705, 412), text(size: 10.5pt)[(b)], anchor: "center")
})
