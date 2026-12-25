// ============================================================
//  图：乙酰胆碱的清除（FoN_OER_13-1_Acetylcholine-Termination，1281x761）
//  突触间隙中的乙酰胆碱被乙酰胆碱酯酶分解为胆碱和乙酸；
//  胆碱经突触前膜转运体回收，突触后膜上分布有受体。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 761 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 受体（橙色跨膜蛋白）
#let rec(x, y, rot: 0deg) = {
  draw.rect(P(x - 10, y - 22), P(x + 10, y + 22), fill: LORANGE, stroke: 1.1pt + ORANGE, radius: 0.04)
  draw.line(P(x - 10, y), P(x + 10, y), stroke: 0.8pt + BROWN)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 761), fill: white, stroke: none)

  // 突触前末梢轮廓（左侧开口囊袋）
  draw.bezier(P(390, 175), P(690, 200), P(520, 210), P(620, 225), stroke: 2.2pt + black)
  draw.bezier(P(690, 200), P(700, 330), P(705, 250), P(710, 300), stroke: 2.2pt + black)
  draw.bezier(P(700, 330), P(650, 370), P(690, 350), P(675, 365), stroke: 2.2pt + black)
  draw.bezier(P(650, 370), P(700, 430), P(665, 395), P(685, 420), stroke: 2.2pt + black)
  draw.bezier(P(700, 430), P(690, 610), P(705, 500), P(700, 570), stroke: 2.2pt + black)
  draw.bezier(P(690, 610), P(420, 690), P(600, 670), P(520, 690), stroke: 2.2pt + black)
  draw.bezier(P(420, 690), P(350, 520), P(380, 620), P(360, 570), stroke: 2.2pt + black)
  draw.bezier(P(350, 520), P(360, 280), P(350, 420), P(355, 350), stroke: 2.2pt + black)

  // 突触前囊泡（含蓝色递质）
  for (cx, cy) in ((520, 360), (510, 530)) {
    draw.circle(P(cx, cy), radius: 0.48, fill: white, stroke: 1.8pt + black)
    for (dx, dy) in ((-14, -12), (12, -10), (-6, 12), (12, 12)) {
      draw.circle(P(cx + dx, cy + dy), radius: 0.09, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
    }
  }
  // 突触间隙中的游离递质
  let nts = ((750, 390), (780, 450), (860, 520), (700, 560), (760, 620), (900, 630), (820, 590), (870, 370), (930, 460))
  for (x, y) in nts {
    draw.circle(P(x, y), radius: 0.09, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
  }

  // 胆碱转运体（突触前膜上方）与回流箭头
  draw.rect(P(600, 190), P(640, 250), fill: LBLUE, stroke: 1.3pt + DBLUE, radius: 0.05)
  ARR(P(760, 210), P(660, 195), stroke: 1.2pt + black, scale: 0.45)
  T(P(760, 160), [胆碱], size: 10pt, anchor: "start")

  // 乙酰胆碱酯酶（间隙上方）
  draw.rect(P(830, 270), P(870, 320), fill: rgb("#4a4a4a"), stroke: 1pt + black, radius: 0.04)
  T(P(860, 295), [乙酰胆碱酯酶], size: 9pt, anchor: "start")
  ARR(P(830, 290), P(800, 320), stroke: 1pt + black, scale: 0.4)
  T(P(770, 150), [乙酸], size: 10pt, anchor: "start")

  // 突触后膜（右侧竖线）与受体
  draw.line(P(1040, 105), P(1030, 690), stroke: 2.6pt + black)
  for y in (190, 280, 370, 460, 550) {
    draw.rect(P(1010, y - 20), P(1034, y + 20), fill: LORANGE, stroke: 1.1pt + ORANGE, radius: 0.04)
    draw.line(P(1010, y), P(1034, y), stroke: 0.8pt + BROWN)
  }
  T(P(900, 745), [带受体的突触后膜], size: 10pt)
  T(P(680, 720), [突触前膜], size: 10pt)

  // 乙酰胆碱结构式（间隙下方）
  T(P(820, 495), [乙酰胆碱], size: 10pt)
  let sy = 560
  T(P(700, sy), [H#sub[3]C], size: 8.5pt)
  draw.line(P(725, sy), P(750, sy - 6), stroke: 1pt + black)
  T(P(760, sy - 18), [O], size: 8.5pt)
  draw.line(P(765, sy), P(795, sy), stroke: 1pt + black)
  draw.line(P(770, sy), P(765, sy - 18), stroke: 0.8pt + black)
  T(P(805, sy), [O], size: 8.5pt)
  draw.line(P(820, sy), P(840, sy + 12), stroke: 1pt + black)
  draw.line(P(840, sy + 12), P(860, sy), stroke: 1pt + black)
  draw.line(P(860, sy), P(880, sy + 12), stroke: 1pt + black)
  T(P(890, sy + 4), [N], size: 8.5pt)
  T(P(905, sy - 14), [+], size: 7pt)
  T(P(880, sy - 20), [H#sub[3]C], size: 8pt)
  T(P(880, sy + 30), [CH#sub[3]], size: 8pt)
  T(P(940, sy + 14), [CH#sub[3]], size: 8pt)

  // 图例
  draw.circle(P(110, 80), radius: 0.10, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
  T(P(145, 80), [神经递质], size: 10pt, anchor: "start")
  draw.rect(P(100, 112), P(120, 150), fill: LORANGE, stroke: 1.1pt + ORANGE, radius: 0.04)
  T(P(145, 130), [受体], size: 10pt, anchor: "start")
})
