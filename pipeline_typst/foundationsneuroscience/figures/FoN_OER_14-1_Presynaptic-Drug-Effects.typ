// ============================================================
//  图：作用于突触前的药物（FoN_OER_14-1_Presynaptic-Drug-Effects，1281x713）
//  左：对照（合成→包装入囊泡）；右：药物处理（L-DOPA 增加合成、
//  利血平阻断囊泡包装）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 713 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 五边形前体小图标
#let pent(cx, cy) = {
  let pts = (0, 1, 2, 3, 4).map(i => P(cx + 10 * calc.cos(72deg * i - 90deg), cy + 10 * calc.sin(72deg * i - 90deg)))
  draw.line(..pts, close: true, fill: GREEN, stroke: 0.8pt + rgb("#256b33"))
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 713), fill: white, stroke: none)

  draw.line(P(640, 20), P(640, 695), stroke: 1.2pt + black)

  // ---------- 左：对照 ----------
  T(P(310, 40), [对照], size: 11pt)
  // 突触前末梢轮廓（上端开口的囊袋）
  draw.bezier(P(120, 175), P(300, 110), P(200, 120), P(260, 110), stroke: 2.2pt + black)
  draw.bezier(P(300, 110), P(500, 145), P(380, 105), P(450, 115), stroke: 2.2pt + black)
  draw.bezier(P(500, 145), P(520, 300), P(525, 210), P(528, 255), stroke: 2.2pt + black)
  draw.bezier(P(520, 300), P(480, 560), P(510, 420), P(500, 500), stroke: 2.2pt + black)
  draw.bezier(P(480, 560), P(420, 620), P(460, 590), P(445, 610), stroke: 2.2pt + black)
  draw.bezier(P(420, 620), P(240, 600), P(340, 615), P(290, 610), stroke: 2.2pt + black)
  draw.bezier(P(240, 600), P(160, 430), P(200, 530), P(175, 480), stroke: 2.2pt + black)
  draw.bezier(P(160, 430), P(120, 250), P(140, 350), P(128, 300), stroke: 2.2pt + black)
  // 合成：前体五边形 → 绿色酶 → 蓝色递质
  T(P(180, 125), [合成], size: 9.5pt)
  for (dx, dy) in ((-28, -18), (0, -26), (28, -16), (-8, 0)) {
    pent(190 + dx, 195 + dy)
  }
  draw.circle(P(190, 265), radius: 0.26, fill: GREEN, stroke: 1pt + rgb("#256b33"))
  ARR(P(190, 300), P(190, 360), stroke: 1.4pt + black, scale: 0.5)
  for (dx, dy) in ((-10, 386), (10, 392), (-4, 410)) {
    draw.circle(P(190 + dx, dy), radius: 0.085, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
  }
  // 包装入囊泡
  T(P(330, 500), [包装], size: 9.5pt)
  for (cx, cy) in ((350, 390), (280, 520)) {
    draw.circle(P(cx, cy), radius: 0.72, fill: white, stroke: 1.8pt + black)
    for (dx, dy) in ((-20, -14), (16, -16), (0, 16), (18, 14), (-16, 16)) {
      draw.circle(P(cx + dx, cy + dy), radius: 0.09, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
    }
  }
  // 膜上的包装转运体（斜线）
  draw.line(P(250, 470), P(286, 440), stroke: 2.4pt + black)
  draw.line(P(262, 486), P(298, 456), stroke: 2.4pt + black)
  ARR(P(200, 500), P(250, 490), stroke: 1.2pt + black, scale: 0.45)
  T(P(445, 620), [突触前膜], size: 9.5pt)

  // ---------- 右：药物处理 ----------
  T(P(900, 40), [药物处理], size: 11pt)
  draw.bezier(P(720, 175), P(900, 110), P(800, 120), P(860, 110), stroke: 2.2pt + black)
  draw.bezier(P(900, 110), P(1100, 145), P(980, 105), P(1050, 115), stroke: 2.2pt + black)
  draw.bezier(P(1100, 145), P(1120, 300), P(1125, 210), P(1128, 255), stroke: 2.2pt + black)
  draw.bezier(P(1120, 300), P(1080, 560), P(1110, 420), P(1100, 500), stroke: 2.2pt + black)
  draw.bezier(P(1080, 560), P(1020, 620), P(1060, 590), P(1045, 610), stroke: 2.2pt + black)
  draw.bezier(P(1020, 620), P(840, 600), P(940, 615), P(890, 610), stroke: 2.2pt + black)
  draw.bezier(P(840, 600), P(760, 430), P(800, 530), P(775, 480), stroke: 2.2pt + black)
  draw.bezier(P(760, 430), P(720, 250), P(740, 350), P(728, 300), stroke: 2.2pt + black)
  // 外源 L-DOPA：更多五边形
  T(P(770, 125), [例: L-DOPA], size: 9.5pt)
  for (dx, dy) in ((-30, -20), (0, -28), (30, -18), (-14, 0), (16, 2), (-4, 14)) {
    pent(790 + dx, 195 + dy)
  }
  draw.circle(P(790, 275), radius: 0.26, fill: GREEN, stroke: 1pt + rgb("#256b33"))
  ARR(P(790, 310), P(790, 370), stroke: 1.4pt + black, scale: 0.5)
  for (dx, dy) in ((-20, 400), (4, 396), (24, 404), (-8, 420), (16, 426), (-26, 418)) {
    draw.circle(P(790 + dx, dy), radius: 0.085, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
  }
  // 囊泡（内容较少）与利血平阻断
  for (cx, cy) in ((940, 390), (880, 520)) {
    draw.circle(P(cx, cy), radius: 0.72, fill: white, stroke: 1.8pt + black)
    draw.circle(P(cx - 16, cy - 8), radius: 0.09, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
    draw.circle(P(cx + 14, cy + 12), radius: 0.09, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
  }
  // 被阻断的转运体（黄色）
  draw.line(P(850, 470), P(886, 440), stroke: 2.4pt + black)
  draw.line(P(862, 486), P(898, 456), stroke: 2.4pt + black)
  draw.circle(P(874, 500), radius: 0.15, fill: YELLOW, stroke: 1.2pt + black)
  // 箭头被弹回
  draw.bezier(P(800, 470), P(840, 500), P(820, 490), P(835, 500), stroke: 1.2pt + black)
  ARR(P(840, 500), P(800, 520), stroke: 1.2pt + black, scale: 0.45)
  T(P(840, 590), [例: 利血平], size: 9.5pt)
  T(P(1040, 620), [突触前膜], size: 9.5pt)
})
