// =====================================================================
// 图 10.26 —— 特化蛋白标记成熟 mRNA 经核孔出核（CeTZ 手工重绘）
// 原图：fig_10.26.png（1331×839 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1331
#let H = 839
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let brown = rgb("#A97432")
#let green = rgb("#3A9A18")
#let dgreen = rgb("#2A7A10")
#let purple = rgb("#8A2AB8")
#let blue = rgb("#1A1AC8")
#let red = rgb("#E01A1A")
#let greenp = rgb("#5A9A3A")
// 弯曲的核孔通道（绿色短圆柱）
#let pore(cx, cy) = {
  draw.line(P(cx - 30, cy - 30), P(cx + 28, cy - 35), P(cx + 34, cy + 24), P(cx - 24, cy + 30), close: true, fill: rgb("#7AA85A"), stroke: stroke(paint: dgreen, thickness: 1.6pt))
  draw.line(P(cx - 30, cy - 30), P(cx - 34, cy + 22), P(cx + 24, cy + 28), stroke: 1.4pt)
  draw.line(P(cx - 34, cy + 22), P(cx - 24, cy + 30), stroke: 1.4pt)
  draw.line(P(cx - 12, cy - 6), P(cx + 16, cy - 8), stroke: 2pt)
}
// 棕色核转运因子（小船形）
#let factor(x, y) = draw.line(P(x - 30, y), P(x + 5, y - 22), P(x + 32, y - 6), P(x + 18, y + 16), P(x - 18, y + 12), close: true, fill: brown, stroke: stroke(paint: rgb("#7A521A"), thickness: 1pt))
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(665, 42), text(size: 8.73pt, weight: "bold", fill: ink)[特异性蛋白质标记成熟mRNA以进行], anchor: "center")
  draw.content(P(665, 112), text(size: 8.73pt, weight: "bold", fill: ink)[通过核孔的核输出], anchor: "center")
  // 核内环状 mRNA
  draw.bezier(P(255, 390), P(260, 330), P(360, 300), P(470, 330), stroke: 3pt)
  draw.bezier(P(470, 330), P(560, 360), P(600, 440), P(570, 530), stroke: 3pt)
  draw.bezier(P(570, 530), P(560, 570), P(555, 560), P(560, 545), stroke: 3pt)
  draw.bezier(P(495, 400), P(540, 540), P(600, 640), P(720, 670), stroke: 3pt)
  draw.bezier(P(120, 575), P(260, 660), P(430, 700), P(590, 660), stroke: 3pt)
  draw.content(P(300, 630), text(size: 8.27pt, weight: "bold", fill: ink, rotate(8deg, reflow: true)[细胞核]), anchor: "center")
  // 3'G(CH3)-5' 与 poly(A) 标注
  draw.content(P(490, 368), text(size: 6.44pt, weight: "bold", fill: ink, rotate(-15deg, reflow: true)[3’G(CH3)-5’]), anchor: "center")
  draw.content(P(375, 465), text(size: 7.81pt, weight: "bold", fill: ink)[多聚腺苷酸“尾部”], anchor: "center")
  draw.content(P(380, 515), text(size: 6.44pt, weight: "bold", fill: ink, rotate(-12deg, reflow: true)[AAAAAAA-3’]), anchor: "center")
  // 紫色 poly(A) 结合蛋白
  draw.line(P(490, 470), P(520, 490), P(505, 520), P(480, 510), P(465, 495), close: true, fill: purple, stroke: none)
  draw.content(P(310, 620), text(size: 7.36pt, weight: "bold", fill: purple, rotate(-28deg, reflow: true)[多聚腺苷酸结合]), anchor: "center")
  draw.content(P(355, 690), text(size: 7.36pt, weight: "bold", fill: purple, rotate(-24deg, reflow: true)[蛋白质]), anchor: "center")
  // 核转运因子
  draw.content(P(170, 210), text(size: 6.44pt, weight: "bold", fill: brown)[核的], anchor: "center")
  draw.content(P(170, 265), text(size: 6.44pt, weight: "bold", fill: brown)[转运], anchor: "center")
  draw.content(P(170, 320), text(size: 6.44pt, weight: "bold", fill: brown)[因子], anchor: "center")
  factor(195, 355)
  draw.content(P(920, 200), text(size: 6.9pt, weight: "bold", fill: brown)[核转运因子], anchor: "center")
  draw.content(P(920, 255), text(size: 6.9pt, weight: "bold", fill: ink)[循环回到细胞核], anchor: "center")
  factor(795, 270)
  // 两个核孔
  pore(680, 300)
  pore(600, 520)
  // 绿色帽结合蛋白（弯曲块 + 标注）
  draw.line(P(560, 430), P(590, 408), P(625, 415), P(635, 445), P(615, 460), P(570, 455), close: true, fill: greenp, stroke: stroke(paint: dgreen, thickness: 1.6pt))
  draw.line(P(560, 465), P(585, 480), P(600, 455), stroke: stroke(paint: dgreen, thickness: 2pt))
  draw.content(P(560, 318), text(size: 6.9pt, weight: "bold", fill: green, rotate(-22deg, reflow: true)[CAP 结合]), anchor: "center")
  draw.content(P(570, 360), text(size: 6.9pt, weight: "bold", fill: green, rotate(-22deg, reflow: true)[蛋白质]), anchor: "center")
  draw.line(P(535, 380), P(490, 425), stroke: 2pt)
  draw.line(P(500, 414), P(488, 426), P(505, 432), stroke: 2pt)
  // 核孔处的虚线箭头
  for k in range(7) {
    draw.circle(P(640 + k * 16, 450 - k * 10), radius: 2.4 * u, fill: ink, stroke: none)
  }
  draw.line(P(754, 388), P(722, 410), stroke: 2pt)
  // 绿色回收箭头
  draw.bezier(P(700, 300), P(780, 290), P(760, 330), P(690, 330), stroke: 2pt)
  draw.bezier(P(600, 470), P(650, 430), P(700, 440), P(760, 470), stroke: 2pt)
  draw.line(P(744, 470), P(762, 472), P(752, 456), stroke: 2pt)
  // 转录起始因子（蓝色半圆）与箭头
  draw.content(P(1085, 410), text(size: 7.81pt, weight: "bold", fill: blue)[翻译起始], anchor: "center")
  draw.content(P(1020, 470), text(size: 7.81pt, weight: "bold", fill: blue)[因子], anchor: "center")
  draw.line(P(870, 448), P(855, 485), P(885, 480), P(905, 455), close: true, fill: blue, stroke: none)
  draw.bezier(P(740, 610), P(810, 560), P(900, 560), P(980, 610), stroke: 2pt)
  draw.line(P(960, 600), P(982, 612), P(962, 622), stroke: 2pt)
  draw.line(P(900, 545), P(855, 470), stroke: 1.8pt)
  draw.line(P(858, 484), P(854, 468), P(870, 474), stroke: 1.8pt)
  // 成熟 mRNA 环
  draw.content(P(905, 650), text(size: 8.27pt, weight: "bold", fill: ink)[成熟], anchor: "center")
  draw.content(P(950, 705), text(size: 8.27pt, weight: "bold", fill: ink)[（已加工）], anchor: "center")
  draw.content(P(950, 760), text(size: 8.27pt, weight: "bold", fill: ink)[mRNA], anchor: "center")
  draw.bezier(P(830, 745), P(820, 660), P(900, 620), P(990, 640), stroke: 3pt)
  draw.bezier(P(990, 640), P(1070, 660), P(1100, 720), P(1040, 710), stroke: 3pt)
  draw.content(P(1080, 630), text(size: 5.98pt, weight: "bold", fill: ink)[3’G(CH3)-5’], anchor: "center")
  draw.content(P(950, 790), text(size: 6.44pt, weight: "bold", fill: ink)[AAAAAAA-3’], anchor: "center")
  // 右侧蓝色帽结构与紫色尾部
  draw.line(P(1115, 615), P(1138, 600), P(1160, 612), P(1155, 640), P(1125, 645), close: true, fill: blue, stroke: none)
  draw.line(P(990, 790), P(1015, 782), P(1045, 790), P(1040, 812), P(1000, 810), close: true, fill: purple, stroke: none)
  // TRANSLATION 大箭头
  draw.content(P(310, 790), text(size: 9.19pt, weight: "bold", fill: ink)[TRANSLATION], anchor: "center")
  draw.line(P(660, 770), P(565, 810), stroke: 2.4pt)
  draw.line(P(580, 800), P(562, 812), P(580, 818), stroke: 2.4pt)
})
