// 约翰·斯诺 1854 年伦敦苏活区霍乱死亡地图（宽街水泵周边死亡病例，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12cm, height: 5.87cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let u = 12.0 / 1000
#context canvas({
  bg(u, 1000, 489)
  draw.rect((0, 0), (12, -5.87), fill: rgb("#F2EAD8"), stroke: none)
  // 街道网格（浅灰/米色街区与白色道路）
  let streets = (
    ((0, 70), (1000, 55)), ((0, 140), (1000, 118)), ((0, 215), (1000, 188)), ((0, 300), (1000, 285)), ((0, 380), (1000, 360)), ((0, 450), (1000, 430)),
    ((90, 0), (110, 489)), ((190, 0), (205, 489)), ((285, 0), (300, 489)), ((380, 0), (390, 489)), ((470, 0), (480, 489)), ((570, 0), (560, 489)), ((665, 0), (650, 489)), ((760, 0), (745, 489)), ((860, 0), (850, 489)), ((940, 0), (935, 489)),
  )
  for (a, b) in streets { ln(u, a.at(0), a.at(1), b.at(0), b.at(1), stroke: 6pt + rgb("#FFFFFF")) }
  for (a, b) in streets { ln(u, a.at(0), a.at(1), b.at(0), b.at(1), stroke: 0.7pt + rgb("#CBBFA6")) }
  // 斜向的摄政街/牛津街等主干道
  for (a, b) in (((0, 250), (500, 210)), ((500, 210), (1000, 245)), ((310, 0), (345, 489)), ((480, 0), (430, 489)), ((640, 0), (700, 489))) {
    ln(u, a.at(0), a.at(1), b.at(0), b.at(1), stroke: 7pt + rgb("#FFFFFF"))
    ln(u, a.at(0), a.at(1), b.at(0), b.at(1), stroke: 0.8pt + rgb("#B9AB8E"))
  }
  // 街区建筑块（极浅棕）
  for i in range(0, 9) {
    for j in range(0, 5) {
      let x = 20 + i * 105; let y = 20 + j * 92
      if calc.rem(i + j * 2, 3) != 0 {
        draw.rect(P(u, x, y), P(u, x + 62, y + 48), fill: rgb("#E9DFC8"), stroke: 0.4pt + rgb("#D6C8AA"))
      }
    }
  }
  // 宽街（Broad Street）：水平街道，死亡病例黑条沿街垂直堆叠
  ln(u, 285, 245, 665, 235, stroke: 5pt + rgb("#FFFFFF"))
  let pts = ((320, 240, 8), (345, 238, 12), (365, 236, 17), (390, 234, 24), (410, 233, 30), (430, 232, 21), (450, 231, 16), (470, 230, 11), (495, 229, 7), (520, 228, 4), (545, 227, 3), (580, 226, 2))
  for (x, y, n) in pts {
    for k in range(n) { ln(u, x, y - k * 3.2, x, y - k * 3.2 - 2.8, stroke: 1.8pt + rgb("#1A1A1A")) }
  }
  // 宽街水泵（蓝色圆点）与注记
  dot(u, 400, 250, r: 6, fill: rgb("#2A4BD7"))
  txt(u, 400, 272, "Broad Street pump", size: 8pt, fill: rgb("#2A4BD7"))
  txt(u, 500, 478, "Soho, London 1854", size: 9pt, fill: rgb("#5A4A32"))
})
