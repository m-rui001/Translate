// =====================================================================
// 图 12.8 —— (a) 运动激波阵面的几何关系（M_x、M_t、M_rel、χ、μ、ℓ）
//           (b) 波法线/射线直角三角形（wavenormal、ray、χ、M_x）
// 原图：figures/fig_12.8.png（1010×602 px）
//   (a) 倾斜激波面（粗黑楔形）与速度合成；(b) 归一化三角形 1、cosχ、sinχ−M_x
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1010
#let H = 602
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

#let arrow(a, b, stroke: 1.8pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let hx = b.at(0) - 12 * ux
  let hy = b.at(1) - 12 * uy
  let nx = -uy * 4.5
  let ny = ux * 4.5
  draw.line(P(hx + nx, hy + ny), P(b.at(0), b.at(1)), P(hx - nx, hy - ny), stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.content(P(18, 560), text(size: 12pt)[(a)], anchor: "west")
  // 竖直/倾斜参考线（两条平行斜线）
  draw.line(P(205, 30), P(282, 215), stroke: 1.2pt)
  draw.line(P(265, 20), P(342, 205), stroke: 1.2pt)
  // 水平参考线
  draw.line(P(125, 186), P(265, 186), stroke: (paint: black, thickness: 1.1pt, dash: (8pt, 5pt)))
  // 角度 χ 弧（在 (222,160) 附近）
  draw.line(P(222, 160), P(260, 160), stroke: 1pt)
  draw.content(P(175, 148), text(size: 12pt)[χ], anchor: "center")

  // 激波面（粗黑楔形）：上段从 (290,130) 到 (405,110)，下段从 (295,320) 到 (420,280)
  draw.line(P(290, 132), P(402, 112), P(392, 126), close: true, fill: black, stroke: black)
  draw.line(P(296, 322), P(418, 282), P(404, 296), close: true, fill: black, stroke: black)
  // 间距 ℓ 双箭头
  draw.line(P(430, 108), P(430, 282), stroke: 1.2pt)
  draw.line(P(430, 108), P(425, 120), stroke: 1.1pt)
  draw.line(P(430, 108), P(435, 120), stroke: 1.1pt)
  draw.line(P(430, 282), P(425, 270), stroke: 1.1pt)
  draw.line(P(430, 282), P(435, 270), stroke: 1.1pt)
  draw.line(P(405, 108), P(445, 108), stroke: 1pt)
  draw.line(P(420, 282), P(452, 282), stroke: 1pt)
  draw.content(P(450, 196), text(size: 12pt)[ℓ], anchor: "west")

  // 速度矢量：M_x 向右，M_t 向上，M_rel 虚线斜向上
  arrow((105, 425), (290, 325))
  draw.line(P(105, 425), P(290, 325), stroke: 1.8pt)
  arrow((105, 425), (105, 318))
  draw.line(P(105, 425), P(300, 320), stroke: 1.8pt)
  // M_t 竖直
  arrow((105, 425), (105, 320))
  // M_rel 虚线
  draw.line(P(100, 465), P(298, 322), stroke: (paint: black, thickness: 1.8pt, dash: (9pt, 5pt)))
  draw.line(P(298, 322), P(284, 325), stroke: 1.8pt)
  draw.line(P(298, 322), P(288, 334), stroke: 1.8pt)

  // 标注
  draw.content(P(70, 378), text(size: 12pt)[M#sub[t]], anchor: "east")
  draw.content(P(185, 330), text(size: 12pt)[M#sub[x]], anchor: "center")
  draw.content(P(195, 416), text(size: 12pt)[M#sub[rel]], anchor: "center")
  // 角度 μ 弧（x 轴与斜线之间）
  draw.line(P(300, 320), P(342, 322), stroke: 1pt)
  draw.content(P(312, 284), text(size: 12pt)[μ], anchor: "center")
  // 入射射线（虚线向上）
  draw.line(P(298, 322), P(404, 186), stroke: (paint: black, thickness: 1.6pt, dash: (9pt, 5pt)))
  draw.line(P(404, 186), P(398, 200), stroke: 1.6pt)
  draw.line(P(404, 186), P(392, 197), stroke: 1.6pt)

  // ================= (b) =================
  draw.content(P(560, 560), text(size: 12pt)[(b)], anchor: "west")
  // 直角三角形：A(570,465) → C(880,230) → B(880,465) → A
  draw.line(P(570, 465), P(880, 230), stroke: 1.8pt)
  draw.line(P(880, 230), P(880, 465), stroke: 1.8pt)
  draw.line(P(570, 465), P(880, 465), stroke: 1.8pt)
  // 箭头（水平与斜边）
  arrow((570, 465), (880, 465))
  arrow((570, 465), (880, 230))
  // 直角符号
  draw.line(P(880, 450), P(865, 450), P(865, 465), stroke: 1.1pt)
  // 斜边标注 1
  draw.content(P(705, 330), text(size: 12pt)[1], anchor: "center")
  // 顶点角 χ 弧
  draw.line(P(880, 250), P(888, 248), stroke: 1pt)
  draw.content(P(858, 278), text(size: 12pt)[χ], anchor: "center")
  // 虚线射线：(570,465) → (740,365)
  draw.line(P(570, 465), P(742, 357), stroke: (paint: black, thickness: 1.6pt, dash: (9pt, 5pt)))
  draw.line(P(742, 357), P(728, 360), stroke: 1.6pt)
  draw.line(P(742, 357), P(732, 368), stroke: 1.6pt)
  draw.content(P(736, 326), text(size: 12pt)[(v#sub[g]/c)], anchor: "center")

  // 底边：M_x 与 sinχ − M_x
  draw.content(P(650, 500), text(size: 12pt)[M#sub[x]], anchor: "center")
  draw.line(P(737, 490), P(880, 490), stroke: 1.2pt)
  draw.line(P(737, 485), P(737, 495), stroke: 1.2pt)
  draw.line(P(880, 485), P(880, 495), stroke: 1.2pt)
  draw.content(P(808, 520), text(size: 12pt)[sin χ − M#sub[x]], anchor: "center")

  // 右侧竖边：cos χ
  draw.line(P(910, 230), P(910, 465), stroke: 1.2pt)
  draw.line(P(905, 230), P(915, 230), stroke: 1.2pt)
  draw.line(P(905, 465), P(915, 465), stroke: 1.2pt)
  draw.line(P(880, 230), P(920, 230), stroke: 1pt)
  draw.line(P(880, 465), P(920, 465), stroke: 1pt)
  draw.content(P(926, 348), text(size: 12pt)[cos χ], anchor: "west")

  // Wavenormal / Ray 标注
  draw.content(P(630, 210), text(size: 12pt)[波法线], anchor: "center")
  draw.line(P(670, 232), P(700, 260), stroke: 1.2pt)
  draw.content(P(792, 380), text(size: 12pt)[射线], anchor: "center")
})
