// =====================================================================
// 图 2.2 —— 室内温度对加热功率阶跃的响应（仿真）与一阶模型拟合
// 原图：figures/fig2.2.png（722×239）
// 左轴温度 y(t)（°C），右轴加热功率（kW）；蓝实线为温度响应，灰虚线为一阶模型。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 722
#let kit = kit(722, 239, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 239 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cblue = rgb("#2a60aa")
#let cgray = rgb("#aeaeaf")
#let caxis = rgb("#a0a0a0")

// 蓝实线：温度响应 y(t)（按原图像素量取）
#let y-blue = (
  (58, 207), (120, 207), (180, 207), (206, 207),
  (215, 211), (231, 193), (247, 172), (263, 155), (278, 142),
  (294, 132), (310, 123), (326, 117), (341, 112), (357, 107),
  (373, 104), (389, 102), (404, 100), (420, 98), (436, 96),
  (452, 95), (468, 94), (483, 93), (499, 93), (515, 92),
  (531, 92), (546, 92), (562, 92), (578, 92), (594, 92),
  (609, 91), (625, 91), (641, 91), (657, 91), (672, 91),
)
// 灰虚线：一阶模型 y_m(t)
#let y-gray = (
  (58, 207), (120, 207), (180, 207), (205, 207),
  (215, 203), (231, 184), (247, 161), (263, 148), (278, 137),
  (294, 127), (310, 120), (341, 108), (357, 104), (373, 101),
  (389, 98), (404, 96), (420, 94), (436, 93), (452, 92),
  (468, 91), (500, 91), (560, 91), (620, 91), (672, 91),
)

#context canvas({
  draw.rect(P(0, 0), P(W, 239), fill: white, stroke: none)

  // 左右纵轴（原图两条竖直灰线贯穿整高）
  ln((58, 0), (58, 239), stroke: st(caxis, 0.8pt))
  ln((672, 0), (672, 239), stroke: st(caxis, 0.8pt))
  // 纵轴刻度与标签
  for (yp, l, r) in ((100, "20", "6"), (208, "18", "4")) {
    ln((58, yp), (50, yp), stroke: st(caxis, 0.8pt))
    ln((672, yp), (680, yp), stroke: st(caxis, 0.8pt))
    draw.content(P(47, yp), anchor: "east", text(size: 13.5pt, fill: ink, l))
    draw.content(P(682, yp), anchor: "west", text(size: 13.5pt, fill: ink, r))
  }

  // 一阶模型（灰色虚线）
  pl(y-gray, stroke: st(cgray, 2.2pt, dash: (4pt, 3pt)))
  // 温度响应（蓝实线）
  pl(y-blue, stroke: st(cblue, 2.2pt))

  // 图例（左上）
  ln((86, 28), (132, 28), stroke: st(cblue, 2.2pt))
  draw.content(P(165, 28), anchor: "west", text(size: 13.5pt, fill: ink)[温度 #h(0.15em)#emph[$y(t)$]])
  ln((86, 57), (132, 57), stroke: st(cgray, 2.2pt, dash: (4pt, 3pt)))
  draw.content(P(165, 57), anchor: "west", text(size: 13.5pt, fill: ink)[一阶模型 #emph[$y_m(t)$]])
})
