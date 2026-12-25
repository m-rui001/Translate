// ============================================================
//  图：痛觉转导（FoN_OER_27-3_Pain-Transduction，1281x~600）
//  左：机械力 → Piezo 通道 → Aδ-I 纤维去极化；
//  右：有害热/辣椒素 → TRPV1 通道 → Aδ-II 纤维去极化；
//  两侧均示电压门控钠通道与 Na+/Ca2+ 内流。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 神经末梢囊袋轮廓
#let terminal(x0, y0) = {
  draw.line(P(x0, y0), P(x0 + 240, y0), stroke: 2pt + black)
  draw.line(P(x0 + 240, y0), P(x0 + 260, y0 + 80), stroke: 2pt + black)
  draw.line(P(x0 + 260, y0 + 80), P(x0 + 250, y0 + 220), stroke: 2pt + black)
  draw.line(P(x0 + 250, y0 + 220), P(x0 + 200, y0 + 280), stroke: 2pt + black)
  draw.line(P(x0 + 200, y0 + 280), P(x0 + 80, y0 + 280), stroke: 2pt + black)
  draw.line(P(x0 + 80, y0 + 280), P(x0 + 30, y0 + 220), stroke: 2pt + black)
  draw.line(P(x0 + 30, y0 + 220), P(x0 + 20, y0 + 80), stroke: 2pt + black)
  draw.line(P(x0 + 20, y0 + 80), P(x0, y0), stroke: 2pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  // ---------- 左：机械力 / Piezo ----------
  terminal(150, 150)
  // Piezo 通道（顶部两个蓝色小通道）
  for x in (230, 330) {
    draw.rect(P(x - 16, 140), P(x + 16, 175), fill: rgb("#8a8ad0"), stroke: 1.4pt + black, radius: 0.04)
    draw.line(P(x, 150), P(x, 165), stroke: 1pt + black)
  }
  T(P(280, 105), [Piezo], size: 10pt)
  T(P(110, 55), [机械], size: 11pt, anchor: "end")
  T(P(110, 85), [力], size: 11pt, anchor: "end")
  ARR(P(115, 70), P(220, 130), stroke: 1.4pt + black, scale: 0.4)
  ARR(P(255, 75), P(325, 130), stroke: 1.4pt + black, scale: 0.4)
  // 离子与标签
  T(P(200, 210), [Na#super[+]], size: 9pt)
  T(P(320, 215), [Ca#super[2+]], size: 9pt)
  for (x, y) in ((180, 190), (210, 195), (300, 200), (330, 190), (250, 260), (270, 275), (290, 258), (240, 280)) {
    draw.circle(P(x, y), radius: 0.06, fill: if calc.rem(x + y, 2) == 0 { rgb("#3f6fc8") } else { rgb("#8a5aa8") }, stroke: 0.6pt + black)
  }
  T(P(230, 250), [Na#super[+]], size: 9pt)
  // 下方电压门控钠通道（两侧）
  for s in (-1, 1) {
    draw.rect(P(280 + s * 80 - 16, 320), P(280 + s * 80 + 16, 350), fill: rgb("#8a8ad0"), stroke: 1.4pt + black, radius: 0.04)
  }
  T(P(430, 335), [电压门控], size: 11pt, anchor: "start")
  T(P(430, 365), [钠通道], size: 11pt, anchor: "start")
  // 轴突向下箭头
  draw.line(P(280, 430), P(280, 490), stroke: 2pt + black)
  draw.line(..(P(272, 478), P(280, 495), P(288, 478)), close: true, fill: black, stroke: none)
  T(P(280, 530), [Aδ-I 纤维], size: 11pt)

  // ---------- 右：有害热/辣椒素 / TRPV1 ----------
  terminal(740, 150)
  for x in (820, 920) {
    draw.rect(P(x - 16, 140), P(x + 16, 175), fill: rgb("#f0a0c0"), stroke: 1.4pt + black, radius: 0.04)
    draw.line(P(x, 150), P(x, 165), stroke: 1pt + black)
  }
  T(P(870, 105), [TRPV1], size: 10pt)
  T(P(790, 55), [有害], size: 11pt)
  T(P(790, 85), [热], size: 11pt)
  ARR(P(820, 95), P(845, 130), stroke: 1.4pt + black, scale: 0.4)
  T(P(1000, 45), [辣椒素], size: 11pt, anchor: "start")
  ARR(P(995, 55), P(940, 130), stroke: 1.4pt + black, scale: 0.4)
  // 离子
  T(P(800, 210), [Na#super[+]], size: 9pt)
  T(P(920, 215), [Ca#super[2+]], size: 9pt)
  for (x, y) in ((780, 190), (810, 195), (900, 200), (930, 190), (850, 260), (870, 275), (890, 258), (840, 280)) {
    draw.circle(P(x, y), radius: 0.06, fill: if calc.rem(x + y, 2) == 0 { rgb("#3f6fc8") } else { rgb("#8a5aa8") }, stroke: 0.6pt + black)
  }
  T(P(850, 250), [Na#super[+]], size: 9pt)
  for s in (-1, 1) {
    draw.rect(P(880 + s * 80 - 16, 320), P(880 + s * 80 + 16, 350), fill: rgb("#8a8ad0"), stroke: 1.4pt + black, radius: 0.04)
  }
  draw.line(P(880, 430), P(880, 490), stroke: 2pt + black)
  draw.line(..(P(872, 478), P(880, 495), P(888, 478)), close: true, fill: black, stroke: none)
  T(P(880, 530), [Aδ-II 纤维], size: 11pt)
})
