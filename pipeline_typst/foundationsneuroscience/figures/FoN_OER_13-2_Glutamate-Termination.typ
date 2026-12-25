// ============================================================
//  图：谷氨酸的清除与回收（FoN_OER_13-2_Glutamate-Termination，1281x762）
//  突触间隙的谷氨酸由胶质细胞摄取，经谷氨酰胺合成酶转为谷氨酰胺，
//  再运回突触前末梢；突触后膜分布有受体。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 762 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 762), fill: white, stroke: none)

  // 突触前末梢轮廓（左）
  draw.bezier(P(330, 185), P(600, 200), P(450, 215), P(540, 220), stroke: 2.2pt + black)
  draw.bezier(P(600, 200), P(610, 330), P(615, 250), P(620, 300), stroke: 2.2pt + black)
  draw.bezier(P(610, 330), P(570, 380), P(605, 350), P(590, 370), stroke: 2.2pt + black)
  draw.bezier(P(570, 380), P(610, 440), P(580, 400), P(600, 425), stroke: 2.2pt + black)
  draw.bezier(P(610, 440), P(590, 620), P(605, 500), P(600, 570), stroke: 2.2pt + black)
  draw.bezier(P(590, 620), P(400, 700), P(540, 670), P(470, 690), stroke: 2.2pt + black)
  draw.bezier(P(400, 700), P(350, 520), P(380, 620), P(360, 570), stroke: 2.2pt + black)
  draw.bezier(P(350, 520), P(340, 280), P(350, 420), P(345, 350), stroke: 2.2pt + black)

  // 胶质细胞（上方弧线）
  draw.bezier(P(300, 190), P(500, 140), P(390, 160), P(450, 145), stroke: 2.2pt + black)
  draw.bezier(P(500, 140), P(760, 150), P(600, 130), P(700, 135), stroke: 2.2pt + black)
  draw.bezier(P(760, 150), P(900, 260), P(830, 190), P(870, 220), stroke: 2.2pt + black)

  // 囊泡
  for (cx, cy) in ((500, 520), (470, 640)) {
    draw.circle(P(cx, cy), radius: 0.46, fill: white, stroke: 1.8pt + black)
    for (dx, dy) in ((-14, -12), (12, -10), (-6, 12), (12, 12)) {
      draw.circle(P(cx + dx, cy + dy), radius: 0.09, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
    }
  }
  // 间隙中的谷氨酸
  let nts = ((700, 400), (760, 500), (660, 570), (720, 640), (800, 620), (850, 540), (820, 440), (790, 560), (880, 430))
  for (x, y) in nts {
    draw.circle(P(x, y), radius: 0.09, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
  }

  // 谷氨酰胺 / 谷氨酸转运体（上方）
  draw.rect(P(690, 155), P(730, 210), fill: rgb("#e8e6a0"), stroke: 1.2pt + rgb("#8a8a20"), radius: 0.05)
  T(P(640, 150), [谷氨酰胺], size: 10pt, anchor: "end")
  ARR(P(830, 170), P(740, 175), stroke: 1pt + black, scale: 0.45)
  T(P(850, 135), [谷氨酰胺合成酶], size: 10pt, anchor: "start")
  // 兴奋性氨基酸转运体（膜上）
  draw.rect(P(780, 190), P(820, 235), fill: LORANGE, stroke: 1.2pt + ORANGE, radius: 0.05)
  T(P(830, 260), [兴奋性氨基酸转运体], size: 9.5pt, anchor: "start")
  // Na+ 依赖的回收转运体（上膜左侧）
  draw.rect(P(540, 205), P(580, 245), fill: rgb("#e8e6a0"), stroke: 1.2pt + rgb("#8a8a20"), radius: 0.05)
  T(P(590, 265), [Na#super[+]], size: 9pt, anchor: "start")
  ARR(P(520, 260), P(460, 245), stroke: 1pt + black, scale: 0.45)

  // 突触后膜与受体
  draw.line(P(980, 120), P(960, 700), stroke: 2.6pt + black)
  for y in (220, 310, 400, 490, 580) {
    draw.rect(P(950, y - 20), P(974, y + 20), fill: LORANGE, stroke: 1.1pt + ORANGE, radius: 0.04)
    draw.line(P(950, y), P(974, y), stroke: 0.8pt + BROWN)
  }
  T(P(860, 745), [带受体的突触后膜], size: 10pt)
  T(P(540, 730), [突触前膜], size: 10pt)
  T(P(340, 155), [胶质细胞], size: 10.5pt)

  // 谷氨酸结构式（间隙下方）
  T(P(760, 495), [谷氨酸], size: 10pt)
  let sy = 560
  T(P(640, sy), [HO], size: 8.5pt)
  draw.line(P(662, sy), P(680, sy), stroke: 1pt + black)
  T(P(690, sy - 10), [O], size: 8.5pt)
  draw.line(P(680, sy), P(695, sy - 12), stroke: 0.8pt + black)
  draw.line(P(680, sy), P(705, sy + 12), stroke: 1pt + black)
  draw.line(P(705, sy + 12), P(725, sy), stroke: 1pt + black)
  draw.line(P(725, sy), P(745, sy + 12), stroke: 1pt + black)
  draw.line(P(745, sy + 12), P(765, sy - 6), stroke: 1pt + black)
  T(P(778, sy - 20), [O], size: 8.5pt)
  draw.line(P(765, sy - 6), P(776, sy - 18), stroke: 0.8pt + black)
  T(P(785, sy - 2), [OH], size: 8.5pt)
  draw.line(P(765, sy - 6), P(800, sy - 2), stroke: 1pt + black)
  T(P(745, sy + 28), [NH#sub[2]], size: 8.5pt)

  // 图例
  draw.circle(P(110, 80), radius: 0.10, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
  T(P(145, 80), [神经递质], size: 10pt, anchor: "start")
  draw.rect(P(100, 112), P(120, 150), fill: LORANGE, stroke: 1.1pt + ORANGE, radius: 0.04)
  T(P(145, 130), [受体], size: 10pt, anchor: "start")
})
