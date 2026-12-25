// ============================================================
//  图：可卡因对多巴胺转运体的作用（CocaineEffect-1024x488）
//  上：对照（多巴胺经转运体回收）；下：可卡因阻断转运体，
//  多巴胺留在突触间隙并持续作用于突触后受体。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 488 / 1024 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1024
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1024, 488), fill: white, stroke: none)

  // 突触后细胞体（右侧竖线）
  draw.line(P(815, 10), P(805, 460), stroke: 2.2pt + black)
  // 突触后膜上的受体（橙色通道蛋白）
  for y in (150, 190, 230, 330, 370) {
    draw.rect(P(790, y), P(812, y + 26), fill: LORANGE, stroke: 1.2pt + ORANGE, radius: 0.05)
    draw.line(P(789, y + 16), P(813, y + 16), stroke: 0.8pt + BROWN)
  }

  // 突触前轴突终末（左上弧形）
  draw.bezier(P(170, 55), P(620, 35), P(330, 20), P(520, 25), stroke: 2.2pt + black)
  draw.bezier(P(620, 35), P(640, 150), P(645, 80), P(648, 120), stroke: 2.2pt + black)
  draw.bezier(P(640, 150), P(520, 132), P(600, 150), P(560, 142), stroke: 2.2pt + black)
  draw.bezier(P(520, 132), P(300, 220), P(400, 160), P(340, 195), stroke: 2.2pt + black)
  draw.bezier(P(300, 220), P(420, 300), P(330, 245), P(390, 285), stroke: 2.2pt + black)
  // 上方终末（对照）释放位点与多巴胺转运体
  draw.line(P(490, 62), P(520, 80), stroke: 2.5pt + DGRAY)
  draw.line(P(505, 58), P(535, 76), stroke: 2.5pt + DGRAY)
  draw.bezier(P(520, 110), P(545, 120), P(530, 118), P(540, 122), stroke: 1pt + black)
  // 下方终末（可卡因处理）转运体被阻断
  draw.line(P(480, 300), P(510, 318), stroke: 2.5pt + DGRAY)
  draw.line(P(495, 296), P(525, 314), stroke: 2.5pt + DGRAY)
  draw.circle(P(530, 300), radius: 0.10, fill: rgb("#e040a0"), stroke: 0.7pt + black)
  draw.bezier(P(540, 320), P(575, 330), P(550, 326), P(565, 330), stroke: 1pt + black)

  // 多巴胺（蓝色小点）
  let dop = ((535, 105), (555, 135), (640, 120), (585, 190), (700, 150), (760, 175), (740, 120),
             (540, 345), (560, 365), (660, 330), (720, 300), (780, 250), (760, 200), (700, 210))
  for (x, y) in dop {
    draw.circle(P(x, y), radius: 0.085, fill: rgb("#3fa9d8"), stroke: 0.5pt + DBLUE)
  }

  // 左侧文字与分隔线
  T(P(100, 80), [对照], size: 10pt, anchor: "start")
  T(P(100, 300), [可卡因处理], size: 10pt, anchor: "start")
  draw.line(P(40, 250), P(1000, 250), stroke: 0.8pt + DGRAY)
  T(P(260, 215), [来自腹侧被盖区的轴突], size: 8.5pt, anchor: "start")
  T(P(870, 210), [伏隔核中的胞体], size: 8.5pt, anchor: "start")

  // 图例
  draw.circle(P(80, 430), radius: 0.09, fill: rgb("#3fa9d8"), stroke: 0.5pt + DBLUE)
  T(P(100, 430), [多巴胺], size: 8pt, anchor: "start")
  draw.rect(P(240, 418), P(256, 442), fill: LORANGE, stroke: 1pt + ORANGE, radius: 0.04)
  T(P(268, 430), [受体], size: 8pt, anchor: "start")
  draw.rect(P(400, 416), P(410, 444), fill: DGRAY, stroke: 0.5pt + black)
  T(P(420, 430), [多巴胺转运体], size: 8pt, anchor: "start")
  draw.rect(P(650, 414), P(668, 446), fill: rgb("#e040a0"), stroke: 0.8pt + black, radius: 0.06)
  T(P(680, 430), [可卡因], size: 8pt, anchor: "start")
})
