// ============================================================
//  图：轴突长度（FoN_OER_1-6_Axon-Length，1281x851）
//  左侧人体轮廓显示脑与脊髓；右上放大框为脊髓横断面：
//  灰质内的中间神经元轴突短，而支配下肢的感觉/运动神经元轴突长。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 851 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 851), fill: white, stroke: none)

  // ---------- 人体侧面/正面轮廓 ----------
  let oc = 1.6pt + rgb("#333333")
  // 头部
  draw.circle(P(470, 120), radius: (78 * u), fill: white, stroke: oc)
  // 面部/下颌简化
  draw.bezier(P(545, 95), P(575, 150), P(560, 150), P(548, 190), stroke: oc)
  draw.bezier(P(548, 190), P(500, 210), P(530, 205), P(510, 210), stroke: oc)
  // 颈部
  draw.line(P(455, 195), P(450, 235), stroke: oc)
  draw.line(P(540, 185), P(545, 235), stroke: oc)
  // 躯干与肩
  draw.bezier(P(450, 235), P(330, 250), P(390, 240), P(350, 245), stroke: oc)
  draw.bezier(P(350, 245), P(320, 380), P(325, 310), P(315, 350), stroke: oc)
  draw.bezier(P(320, 380), P(345, 520), P(325, 460), P(338, 495), stroke: oc)
  draw.bezier(P(345, 520), P(380, 700), P(360, 610), P(372, 660), stroke: oc)
  // 左腿与脚
  draw.bezier(P(380, 700), P(355, 790), P(370, 750), P(360, 780), stroke: oc)
  draw.bezier(P(355, 790), P(400, 820), P(365, 815), P(385, 822), stroke: oc)
  // 右腿
  draw.bezier(P(500, 520), P(480, 700), P(490, 610), P(485, 660), stroke: oc)
  draw.bezier(P(480, 700), P(470, 800), P(478, 750), P(470, 785), stroke: oc)
  draw.bezier(P(470, 800), P(520, 825), P(485, 822), P(505, 826), stroke: oc)
  // 右侧躯干
  draw.bezier(P(545, 235), P(650, 255), P(600, 240), P(630, 250), stroke: oc)
  draw.bezier(P(650, 255), P(675, 380), P(668, 310), P(678, 350), stroke: oc)
  draw.bezier(P(675, 380), P(640, 510), P(662, 450), P(650, 485), stroke: oc)
  draw.bezier(P(640, 510), P(610, 690), P(630, 600), P(618, 650), stroke: oc)
  draw.bezier(P(610, 690), P(640, 790), P(620, 740), P(635, 775), stroke: oc)
  draw.bezier(P(640, 790), P(600, 825), P(628, 815), P(610, 826), stroke: oc)
  // 左臂
  draw.bezier(P(335, 265), P(290, 450), P(310, 350), P(295, 410), stroke: oc)
  draw.bezier(P(290, 450), P(300, 560), P(292, 500), P(298, 535), stroke: oc)
  draw.bezier(P(300, 560), P(320, 580), P(305, 578), P(315, 585), stroke: oc)
  // 右臂
  draw.bezier(P(660, 265), P(700, 450), P(690, 350), P(705, 410), stroke: oc)
  draw.bezier(P(700, 450), P(695, 560), P(702, 500), P(696, 535), stroke: oc)
  draw.bezier(P(695, 560), P(675, 580), P(690, 578), P(680, 585), stroke: oc)
  // 脑（颅腔内灰色团块）
  draw.circle(P(490, 95), radius: (55 * u, 42 * u), fill: rgb("#b9b9b9"), stroke: 1pt + DGRAY)
  for i in range(5) {
    draw.bezier(P(450 + i * 16, 70), P(460 + i * 16, 90), P(470 + i * 16, 75), P(480 + i * 16, 100), stroke: 0.7pt + DGRAY)
  }
  // 脊髓（自脑干沿躯干下行，双线）
  draw.line(P(492, 140), P(486, 300), P(470, 520), P(462, 720), P(465, 810), stroke: 2.2pt + rgb("#333333"))
  draw.line(P(500, 140), P(494, 300), P(478, 520), P(470, 720), P(473, 810), stroke: 0.8pt + rgb("#333333"))

  // ---------- 右上放大框：脊髓横断面 ----------
  draw.rect(P(700, 300), P(1020, 610), fill: white, stroke: 1.2pt + black)
  draw.line(P(496, 260), P(700, 302), stroke: 1pt + DGRAY)
  draw.line(P(486, 300), P(700, 608), stroke: 1pt + DGRAY)
  // 脊髓外周（灰白质）
  draw.circle(P(860, 470), radius: (115 * u, 112 * u), fill: rgb("#d9d9d9"), stroke: 1.4pt + black)
  // 灰质蝴蝶形（蓝色）
  draw.bezier(P(860, 400), P(800, 400), P(790, 420), P(800, 455), stroke: 1pt + black)
  draw.bezier(P(800, 455), P(760, 470), P(770, 500), P(820, 500), stroke: 1pt + black)
  draw.bezier(P(820, 500), P(840, 520), P(855, 540), P(860, 545), stroke: 1pt + black)
  draw.bezier(P(860, 545), P(865, 520), P(880, 500), P(900, 500), stroke: 1pt + black)
  draw.bezier(P(900, 500), P(950, 500), P(950, 470), P(920, 455), stroke: 1pt + black)
  draw.bezier(P(920, 455), P(930, 420), P(920, 400), P(860, 400), stroke: 1pt + black)
  draw.line(P(700, 470), P(745, 470), stroke: 1pt + black)
  // 中央管
  draw.circle(P(860, 468), radius: 0.06, fill: white, stroke: 0.9pt + black)
  // 短轴突（灰质内的小星形中间神经元）
  draw.circle(P(855, 462), radius: 0.10, fill: rgb("#8a6a4a"), stroke: 0.8pt + black)
  for a in (20deg, 100deg, 180deg, 260deg, 320deg) {
    draw.line(P(855, 462), P(855 + calc.cos(a) * 22, 462 + calc.sin(a) * 22), stroke: 0.9pt + rgb("#5a4630"))
  }

  // ---------- 标签 ----------
  T(P(850, 650), [短轴突], size: 9.5pt)
  T(P(860, 680), [(例: 中间神经元)], size: 9.5pt)
  ARR(P(880, 640), P(858, 500), stroke: 0.9pt + black, scale: 0.45)
  T(P(560, 730), [长轴突], size: 10pt, anchor: "start")
  T(P(570, 765), [(例: 感觉或\ 运动神经元)], size: 9.5pt, anchor: "start")
  ARR(P(565, 750), P(470, 705), stroke: 0.9pt + black, scale: 0.45)
})
