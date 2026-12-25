// =====================================================================
// 图 1.8 —— 两种液压缸驱动回路的分级比较
// 原图：pipeline_typst/uncertaintyengineering/figures/fig01-08.png（715×460 px）
// 画面：左 (a) 单阀控制的双作用液压缸回路；右 (b) 多阀（7 个阀符号）
// 组成的分级/冗余回路。两图均含液压缸、换向阀组、压力源与油箱及连接管路。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 715
#set page(width: 14cm, height: 460 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 简化阀符号（两格 + 箭头）
#let valve(x, y, w: 40, h: 22) = {
  draw.rect(P(x, y), P(x + w / 2, y + h), stroke: 0.9pt + ink)
  draw.rect(P(x + w / 2, y), P(x + w, y + h), stroke: 0.9pt + ink)
  draw.line(P(x + w / 4, y + 4), P(x + w / 4, y + h - 4), stroke: 0.7pt + ink)
  draw.line(P(x + w * 3 / 4, y + h - 4), P(x + w * 3 / 4, y + 4), stroke: 0.7pt + ink)
}

// 液压缸（水平，缸体 x0..x1，y0..y1，活塞杆向右）
#let cylinder(x0, y0, x1, y1, rod: 55) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt + ink)
  draw.line(P(x0 + 18, y0 + 4), P(x0 + 18, y1 - 4), stroke: 0.9pt + ink)
  draw.rect(P(x0 + 18, (y0 + y1) / 2 - 8), P(x1 + rod, (y0 + y1) / 2 + 8), stroke: 1.0pt + ink, fill: white)
}

// 压力源
#let pump(x, y) = {
  draw.circle(P(x, y), radius: 12 * u, stroke: 1.0pt + ink)
  draw.line(P(x - 9, y), P(x + 9, y), stroke: 0.8pt + ink)
}
// 油箱
#let tank(x, y) = {
  draw.line(P(x, y), P(x, y + 14), stroke: 1.0pt + ink)
  draw.line(P(x - 10, y + 14), P(x + 10, y + 14), stroke: 1.0pt + ink)
  draw.line(P(x - 10, y), P(x - 10, y + 14), stroke: 1.0pt + ink)
  draw.line(P(x + 10, y), P(x + 10, y + 14), stroke: 1.0pt + ink)
}

#canvas({
  draw.rect(P(0, 0), P(715, 460), fill: white, stroke: none)

  // ================ (a) 左：单阀回路 ================
  cylinder(55, 55, 180, 110, rod: 55)
  // 两腔管路向下
  draw.line(P(70, 110), P(70, 190), stroke: 1.0pt + ink)
  draw.line(P(170, 110), P(170, 190), stroke: 1.0pt + ink)
  valve(82, 190, w: 76, h: 34)
  // 供油/回油管
  draw.line(P(90, 224), P(90, 290), stroke: 1.0pt + ink)
  draw.line(P(150, 224), P(150, 290), stroke: 1.0pt + ink)
  pump(90, 310)
  tank(150, 300)
  draw.line(P(90, 290), P(90, 298), stroke: 1.0pt + ink)
  draw.line(P(150, 290), P(150, 300), stroke: 1.0pt + ink)
  draw.content(P(185, 375), text(size: 12pt)[(a)], anchor: "center")

  // ================ (b) 右：多阀回路 ================
  cylinder(390, 45, 520, 100, rod: 55)
  // 虚线阀组框
  draw.rect(P(370, 145), P(665, 330), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  // 第一排 4 个阀
  for col in range(4) {
    valve(388 + col * 68, 165, w: 48, h: 28)
  }
  // 第二排 3 个阀
  for col in range(3) {
    valve(405 + col * 78, 250, w: 48, h: 28)
  }
  // 连接上下腔与阀组
  draw.line(P(405, 100), P(405, 145), stroke: 1.0pt + ink)
  draw.line(P(505, 100), P(505, 145), stroke: 1.0pt + ink)
  // 阀间连线
  draw.line(P(388, 195), P(640, 195), stroke: 0.9pt + ink)
  draw.line(P(405, 278), P(585, 278), stroke: 0.9pt + ink)
  draw.line(P(450, 195), P(450, 250), stroke: 0.9pt + ink)
  draw.line(P(560, 195), P(560, 250), stroke: 0.9pt + ink)
  // 供油与回油
  draw.line(P(430, 330), P(430, 380), stroke: 1.0pt + ink)
  draw.line(P(590, 330), P(590, 380), stroke: 1.0pt + ink)
  pump(430, 398)
  tank(590, 390)
  draw.line(P(430, 380), P(430, 386), stroke: 1.0pt + ink)
  draw.line(P(590, 380), P(590, 390), stroke: 1.0pt + ink)
  draw.content(P(450, 435), text(size: 12pt)[(b)], anchor: "center")
})
