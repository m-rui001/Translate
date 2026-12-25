// =====================================================================
// 图 3.12 —— 液压缸控制回路：(a) 单阀回路，(b) 多阀分级回路
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-12.png（865×549 px）
// 画面：两幅液压原理图，各含双作用液压缸、换向阀组、压力源与油箱；
// (b) 在阀组中增加多个并联阀符号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 865
#set page(width: 14cm, height: 549 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 阀符号
#let valve(x, y, w: 44, h: 24) = {
  draw.rect(P(x, y), P(x + w / 2, y + h), stroke: 1.0pt + ink)
  draw.rect(P(x + w / 2, y), P(x + w, y + h), stroke: 1.0pt + ink)
  draw.line(P(x + w / 4, y + 4), P(x + w / 4, y + h - 4), stroke: 0.8pt + ink)
  draw.line(P(x + w * 3 / 4, y + h - 4), P(x + w * 3 / 4, y + 4), stroke: 0.8pt + ink)
  // 弹簧/小三角
  draw.line(P(x + w / 2, y + h / 2), P(x + w / 2 + 6, y + h / 2 - 4), stroke: 0.7pt + ink)
  draw.line(P(x + w / 2, y + h / 2), P(x + w / 2 + 6, y + h / 2 + 4), stroke: 0.7pt + ink)
}

// 液压缸
#let cylinder(x0, y0, x1, y1, rod: 60) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt + ink)
  draw.line(P(x0 + 20, y0 + 5), P(x0 + 20, y1 - 5), stroke: 0.9pt + ink)
  draw.rect(P(x0 + 20, (y0 + y1) / 2 - 9), P(x1 + rod, (y0 + y1) / 2 + 9), stroke: 1.0pt + ink, fill: white)
  // 两腔端口
  draw.line(P(x0 + 6, y1), P(x0 + 6, y1 + 25), stroke: 1.0pt + ink)
  draw.line(P(x1 - 15, y1), P(x1 - 15, y1 + 25), stroke: 1.0pt + ink)
}

#let pump(x, y) = {
  draw.circle(P(x, y), radius: 13 * u, stroke: 1.0pt + ink)
  draw.line(P(x - 9, y), P(x + 9, y), stroke: 0.8pt + ink)
}
#let tank(x, y) = {
  draw.line(P(x, y), P(x, y + 14), stroke: 1.0pt + ink)
  draw.line(P(x - 11, y + 14), P(x + 11, y + 14), stroke: 1.0pt + ink)
  draw.line(P(x - 11, y), P(x - 11, y + 14), stroke: 1.0pt + ink)
  draw.line(P(x + 11, y), P(x + 11, y + 14), stroke: 1.0pt + ink)
}

#canvas({
  draw.rect(P(0, 0), P(865, 549), fill: white, stroke: none)

  // ============== (a) 单阀回路 ==============
  cylinder(70, 55, 220, 115, rod: 55)
  draw.line(P(94, 140), P(94, 230), stroke: 1.0pt + ink)
  draw.line(P(200, 140), P(200, 230), stroke: 1.0pt + ink)
  valve(115, 220, w: 85, h: 40)
  draw.line(P(120, 260), P(120, 350), stroke: 1.0pt + ink)
  draw.line(P(190, 260), P(190, 350), stroke: 1.0pt + ink)
  pump(120, 372)
  tank(190, 360)
  draw.line(P(120, 350), P(120, 359), stroke: 1.0pt + ink)
  draw.line(P(190, 350), P(190, 360), stroke: 1.0pt + ink)
  draw.content(P(160, 440), text(size: 11pt)[(a)], anchor: "center")

  // ============== (b) 多阀回路 ==============
  cylinder(500, 60, 650, 120, rod: 55)
  // 虚线阀组框
  draw.rect(P(465, 155), P(800, 345), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  for col in range(4) {
    valve(485 + col * 76, 175, w: 52, h: 30)
  }
  for col in range(3) {
    valve(510 + col * 86, 255, w: 52, h: 30)
  }
  draw.line(P(525, 145), P(525, 175), stroke: 1.0pt + ink)
  draw.line(P(635, 145), P(635, 175), stroke: 1.0pt + ink)
  draw.line(P(485, 205), P(765, 205), stroke: 0.9pt + ink)
  draw.line(P(510, 285), P(700, 285), stroke: 0.9pt + ink)
  draw.line(P(560, 205), P(560, 255), stroke: 0.9pt + ink)
  draw.line(P(690, 205), P(690, 255), stroke: 0.9pt + ink)
  draw.line(P(530, 345), P(530, 400), stroke: 1.0pt + ink)
  draw.line(P(700, 345), P(700, 400), stroke: 1.0pt + ink)
  pump(530, 420)
  tank(700, 410)
  draw.line(P(530, 400), P(530, 407), stroke: 1.0pt + ink)
  draw.line(P(700, 400), P(700, 410), stroke: 1.0pt + ink)
  draw.content(P(560, 490), text(size: 11pt)[(b)], anchor: "center")
})
