// ============================================================
//  图：脑腹侧面（FoN_OER_18-8_Ventral-Surface-of-the-Brain，1281x751）
//  脑底面：蓝色额叶、绿色颞叶、中央脑桥/延髓、紫色小脑与黄色脊髓；
//  标注纵裂、额叶、颞叶、脑桥、延髓、脊髓、小脑。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 751 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 751), fill: white, stroke: none)

  // 大脑外轮廓（腹面）
  let outer = (
    P(640, 110), P(560, 115), P(480, 140), P(420, 185), P(385, 245), P(375, 320),
    P(390, 385), P(415, 440), P(455, 480), P(450, 530), P(500, 580), P(580, 610),
    P(640, 615), P(700, 610), P(780, 580), P(830, 530), P(825, 480), P(865, 440),
    P(890, 385), P(905, 320), P(895, 245), P(860, 185), P(800, 140), P(720, 115),
  )
  draw.line(..outer, close: true, fill: white, stroke: 2.4pt + black)

  // 额叶（上部两侧蓝色）
  draw.line(..(P(640, 112), P(560, 118), P(480, 142), P(420, 188), P(386, 246), P(380, 300), P(500, 330), P(640, 250)), close: true, fill: rgb("#48aade"), stroke: none)
  draw.line(..(P(640, 112), P(720, 118), P(800, 142), P(860, 188), P(894, 246), P(900, 300), P(780, 330), P(640, 250)), close: true, fill: rgb("#48aade"), stroke: none)
  // 颞叶（两侧绿色）
  draw.line(..(P(380, 340), P(392, 390), P(416, 442), P(456, 482), P(452, 532), P(500, 580), P(540, 598), P(560, 500), P(540, 400), P(520, 345)), close: true, fill: rgb("#37a55f"), stroke: none)
  draw.line(..(P(900, 340), P(888, 390), P(864, 442), P(824, 482), P(828, 532), P(780, 580), P(740, 598), P(720, 500), P(740, 400), P(760, 345)), close: true, fill: rgb("#37a55f"), stroke: none)
  // 外轮廓重描
  draw.line(..outer, close: true, fill: none, stroke: 2.4pt + black)
  // 纵裂（顶部中央）
  draw.line(P(640, 110), P(640, 300), stroke: 3pt + black)
  // 脑沟纹理
  for i in range(6) {
    let y = 160 + i * 26
    draw.bezier(P(440 + i * 6, y), P(500 + i * 4, y + 16), P(465 + i * 5, y + 12), P(495 + i * 4, y + 4), stroke: 1pt + black)
    draw.bezier(P(760 - i * 4, y), P(830 - i * 6, y + 14), P(795 - i * 5, y + 4), P(825 - i * 6, y + 12), stroke: 1pt + black)
  }
  for i in range(5) {
    let y = 400 + i * 32
    draw.bezier(P(430 + i * 2, y), P(500 + i * 4, y + 14), P(460 + i * 3, y + 10), P(490 + i * 4, y + 2), stroke: 1pt + black)
    draw.bezier(P(850 - i * 2, y), P(780 - i * 4, y + 14), P(820 - i * 3, y + 4), P(790 - i * 4, y + 12), stroke: 1pt + black)
  }

  // 小脑（底部两侧紫色，横行条纹）
  for s in (-1, 1) {
    draw.line(..(P(640, 560), P(640 + s * 70, 560), P(640 + s * 150, 590), P(640 + s * 160, 640), P(640 + s * 110, 680), P(640 + s * 40, 690), P(640, 690)), close: true, fill: rgb("#7a4f96"), stroke: 2pt + black)
    for i in range(7) {
      let yy = 575 + i * 15
      draw.bezier(P(640 + s * 10, yy), P(640 + s * 100, yy + 8), P(640 + s * 55, yy + 4), P(640 + s * 140, yy + 6), stroke: 0.9pt + rgb("#4a2f66"))
    }
  }
  // 脑干：脑桥（棕黄色横纹）与延髓
  draw.circle(P(640, 420), radius: (70 * u, 55 * u), fill: rgb("#b5813f"), stroke: 2pt + black)
  for i in range(7) {
    draw.bezier(P(580, 390 + i * 10), P(700, 390 + i * 10), P(620, 386 + i * 10), P(660, 394 + i * 10), stroke: 0.9pt + rgb("#6b4a1f"))
  }
  // 延髓（向下变细）
  draw.line(..(P(600, 470), P(680, 470), P(672, 560), P(656, 620), P(640, 635), P(624, 620), P(608, 560)), close: true, fill: rgb("#c99a5a"), stroke: 2pt + black)
  // 脊髓（黄色）
  draw.rect(P(628, 630), P(652, 735), fill: rgb("#f2c94c"), stroke: 1.6pt + black)

  // 标签
  T(P(640, 40), [纵裂], size: 10.5pt)
  ARR(P(640, 60), P(640, 105), stroke: 0.9pt + black, scale: 0.45)
  T(P(1050, 140), [额叶], size: 10.5pt, anchor: "start")
  ARR(P(1045, 150), P(915, 220), stroke: 0.9pt + black, scale: 0.45)
  T(P(1060, 400), [颞叶], size: 10.5pt, anchor: "start")
  ARR(P(1055, 405), P(820, 440), stroke: 0.9pt + black, scale: 0.45)
  T(P(280, 440), [脑桥], size: 10.5pt, anchor: "end")
  ARR(P(285, 440), P(570, 430), stroke: 0.9pt + black, scale: 0.45)
  T(P(280, 500), [延髓], size: 10.5pt, anchor: "end")
  ARR(P(285, 495), P(610, 520), stroke: 0.9pt + black, scale: 0.45)
  T(P(280, 660), [脊髓], size: 10.5pt, anchor: "end")
  ARR(P(285, 650), P(625, 670), stroke: 0.9pt + black, scale: 0.45)
  T(P(1080, 660), [小脑], size: 10.5pt, anchor: "start")
  ARR(P(1075, 660), P(800, 640), stroke: 0.9pt + black, scale: 0.45)
})
