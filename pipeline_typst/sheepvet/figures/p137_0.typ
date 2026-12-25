// =====================================================================
// p137_0 —— 植被生长三阶段的牧草生物量与饲草价值变化示意
// 原图：p137_0.jpg（601×488）
// 内容：纵轴 Total herbage biomass (kg/ha) 0–3,500，横轴 Time after start of vegetative growth；
//       黑色 S 形曲线 pasture growth rate；灰色虚线 Pasture feed value；
//       两条竖直点线划分 Phase I / II / III，各阶段下注 slow/rapid/no growth 等；
//       另标注 dry grass and leaf、max. growth rate、minimum residue to maximise growth。
// 说明：曲线与文字位置按原图像素量取（y 轴 0 在 y=463，3500 在 y=91）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 601
#let H = 488
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")

#let c-dash = rgb("#a8a8a8")
#let c-red = rgb("#c02020")

// 黑色 S 形曲线（像素坐标）
#let solid = (
  (130, 411), (150, 400), (170, 386), (190, 372), (210, 356), (230, 342),
  (250, 328), (270, 314), (290, 300), (310, 286), (330, 277), (350, 238),
  (370, 203), (390, 170), (410, 142), (430, 121), (450, 107), (470, 93),
  (490, 83), (510, 76), (530, 71), (550, 69), (580, 67),
)
// 灰色虚线（Pasture feed value）
#let dashed = (
  (135, 148), (180, 160), (225, 175), (270, 195), (310, 220), (350, 255),
  (390, 300), (425, 345), (460, 380), (500, 402), (540, 414), (585, 420),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(127, 463), P(590, 463), stroke: st(ink, 1.4pt))
  draw.line(P(127, 463), P(127, 40), stroke: st(ink, 1.4pt))
  // y 刻度 0–3500 每 500
  for i in range(0, 8) {
    let v = i * 500
    let y = 463 - v * 372 / 3500
    draw.line(P(119, y), P(127, y), stroke: st(ink, 1.1pt))
    if v == 0 {
      txt(120, y, [0], size: 8pt, anchor: "east")
    } else if v >= 1000 {
      txt(80, y, str(v / 1000) + ",000", size: 8pt, anchor: "east")
    } else {
      txt(80, y, str(v), size: 8pt, anchor: "east")
    }
  }
  txt(100, 30, [3,500], size: 8pt, anchor: "east")
  // 横轴刻度 0–500 每 100
  for i in range(0, 6) {
    let x = 127 + i * 93
    draw.line(P(x, 463), P(x, 470), stroke: st(ink, 1.1pt))
    txt(x, 482, str(i * 100), size: 7.6pt)
  }
  // 轴标题
  txt(34, 250, [总牧草生物量（kg/ha）], size: 7.8pt, weight: "bold", angle: -90deg)
  txt(400, 474, [营养生长开始后的时间], size: 7.8pt, weight: "bold")

  // ---------------- 阶段分隔点线 ----------------
  draw.line(P(298, 45), P(298, 463), stroke: st(ink, 1pt, dash: (array: (1.5pt, 2.5pt))))
  draw.line(P(445, 45), P(445, 463), stroke: st(ink, 1pt, dash: (array: (1.5pt, 2.5pt))))

  // ---------------- 两条曲线 ----------------
  pl(dashed, stroke: st(c-dash, 1.8pt, dash: (array: (4pt, 2.6pt))))
  pl(solid, stroke: st(ink, 2.2pt))

  // ---------------- 阶段标题与说明 ----------------
  txt(225, 22, [阶段 I], size: 10.5pt)
  txt(225, 44, [缓慢生长], size: 7.4pt)
  txt(225, 62, [高质], size: 7.4pt)
  txt(368, 22, [阶段 II], size: 10.5pt)
  txt(368, 44, [快速生长], size: 7.4pt)
  txt(368, 62, [高质], size: 7.4pt)
  txt(515, 22, [阶段 III], size: 10.5pt)
  txt(515, 44, [停止生长], size: 7.4pt)
  txt(515, 62, [低质], size: 7.4pt)

  // ---------------- 曲线文字与注释 ----------------
  txt(205, 430, [牧草生长速率], size: 7pt, angle: -33deg)
  txt(232, 140, [牧草饲用价值], size: 7pt, fill: rgb("#8a8a8a"), style: "italic", angle: -17deg)

  // dry grass and leaf（箭头指向曲线）
  txt(525, 157, [干草与枯叶], size: 7.2pt, anchor: "west")
  draw.line(P(510, 152), P(462, 128), stroke: st(ink, 0.8pt), mark: (end: "stealth", scale: 0.55, fill: ink))

  // max. growth rate（水平箭头向左指向曲线最陡处）
  txt(525, 280, [最大生长速率], size: 7.2pt, anchor: "west")
  draw.line(P(490, 280), P(385, 288), stroke: st(ink, 0.8pt), mark: (end: "stealth", scale: 0.55, fill: ink))

  // 红色注释
  txt(390, 372, [实现最大生长所需的最小留茬量], size: 7.2pt, fill: c-red, weight: "bold")
})
