// 图 23.8：He 束速度选择器与 LiF 晶体衍射装置（(a) 装置剖面，(b) 右下角衍射曲线缩图）
// 原图 1270×819 px；黑白线描示意，橙色标注为 He source、LiF crystal、Detector 与 Fizeau 型开槽盘速度选择器。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1270
#let H = 819
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let orange = rgb("#b85a14")
#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

#context canvas({
  // 椭圆辅助（CeTZ 0.5.3 无 draw.ellipse；以 48 边折线逼近，坐标均为 Canvas 单位）
  let ell(c, rx, ry, fill: none, stroke: none) = {
    let pts = ()
    for k in range(0, 49) {
      let t = 2 * calc.pi * k / 48
      pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 装置剖面线条 ============
  // 中央竖直大腔
  draw.line(P(470, 110), P(470, 760), P(640, 760), P(640, 110), stroke: 2.5pt + black)
  draw.line(P(458, 130), P(470, 110), P(470, 760), stroke: 2.0pt + black)
  draw.line(P(640, 110), P(652, 130), P(652, 760), P(640, 760), stroke: 2.0pt + black)
  // 顶部到 Pump 的通道
  draw.line(P(510, 110), P(510, 30), P(540, 30), P(540, 110), stroke: 2.2pt + black)
  draw.line(P(590, 110), P(590, 20), P(640, 20), P(640, 90), P(620, 90), stroke: 2.2pt + black)
  draw.line(P(520, 0), P(520, 20), stroke: 2pt + black)
  draw.line(P(540, 0), P(540, 20), stroke: 2pt + black)
  draw.content(P(430, 40), text(size: 11pt, style: "italic")[接泵])
  // 右上方至 Pump 的弯管
  draw.line(P(850, 80), P(880, 100), P(880, 300), P(930, 340), P(960, 320), P(960, 60), P(1000, 60), P(1000, 340), P(1065, 340), P(1065, 70), stroke: 2.2pt + black)
  draw.line(P(850, 80), P(850, 190), P(940, 260), P(940, 420), stroke: 2.0pt + black)
  draw.line(P(1060, 360), P(1060, 440), stroke: 2.2pt + black)
  draw.content(P(880, 494), text(size: 11pt, style: "italic")[泵])
  // 右侧横向束管与探测器
  draw.line(P(652, 110), P(840, 110), P(840, 190), P(820, 200), stroke: 2.4pt + black)
  draw.line(P(652, 150), P(800, 150), P(800, 240), P(890, 240), P(890, 300), P(820, 300), stroke: 2.4pt + black)
  // 探测器小室
  draw.line(P(700, 160), P(740, 162), P(760, 176), P(790, 176), stroke: 2.2pt + black)
  draw.line(P(700, 190), P(740, 200), P(800, 205), stroke: 2.0pt + black)
  draw.line(P(780, 175), P(780, 240), stroke: 2.0pt + black)
  draw.content(P(767, 246), text(size: 10pt, style: "italic")[炉])
  // 左上方 He 源（斜置喷管）
  draw.line(P(330, 180), P(440, 130), P(470, 150), P(470, 230), P(440, 250), P(330, 300), close: true, stroke: 2.2pt + black)
  draw.line(P(360, 196), P(430, 160), P(460, 170), P(460, 220), P(430, 230), P(360, 266), stroke: 1.8pt + black)
  draw.line(P(205, 300), P(330, 240), stroke: 2.0pt + black)
  draw.line(P(205, 300), P(330, 330), stroke: 1.8pt + black)
  // 阀/波纹管
  for k in range(0, 8) {
    draw.line(P(380 + k * 8, 180 - k * 2), P(380 + k * 8, 300 + k * 2), stroke: 1.0pt + black)
  }
  // 下方速度选择器（水平轴，左右圆盘、中间转子）
  draw.line(P(410, 470), P(840, 470), stroke: 2.4pt + black)
  draw.line(P(410, 510), P(840, 510), stroke: 2.4pt + black)
  draw.rect(P(420, 390), P(472, 500), stroke: 2.2pt + black, fill: none)
  draw.rect(P(472, 390), P(590, 500), stroke: 2.0pt + black, fill: none)
  // 转子（法拉第盘）
  ell(P(690, 468), 26 * u, 62 * u, stroke: 2.4pt + black, fill: none)
  draw.line(P(690, 410), P(690, 526), stroke: 1.6pt + black)
  for k in range(0, 5) {
    draw.line(P(682, 420 + k * 22), P(698, 420 + k * 22), stroke: 1.4pt + black)
  }
  draw.rect(P(740, 440), P(840, 504), stroke: 2.2pt + black, fill: none)
  // 传动轴到右侧电机
  draw.line(P(840, 468), P(900, 468), stroke: 2.2pt + black)
  draw.rect(P(900, 430), P(944, 506), stroke: 2.2pt + black, fill: none)
  // 下方真空腔体
  draw.line(P(472, 500), P(472, 760), stroke: 2.4pt + black)
  draw.line(P(590, 500), P(590, 760), stroke: 2.4pt + black)
  draw.content(P(520, 742), text(size: 12pt, style: "italic")[高真空])
  // 右侧泵支管
  draw.line(P(652, 380), P(760, 380), P(760, 410), stroke: 2.2pt + black)
  draw.line(P(652, 420), P(730, 420), P(730, 446), stroke: 2.2pt + black)
  draw.line(P(736, 380), P(736, 340), stroke: 2.0pt + black)
  draw.line(P(752, 380), P(752, 340), stroke: 2.0pt + black)
  draw.content(P(672, 340), text(size: 11pt, style: "italic")[接泵])
  // 字母标注
  draw.content(P(600, 560), text(size: 11pt, style: "italic")[I])
  draw.content(P(600, 654), text(size: 11pt, style: "italic")[I#sub[2]])
  draw.content(P(404, 640), text(size: 11pt, style: "italic")[Z#sub[1]])
  draw.content(P(664, 640), text(size: 11pt, style: "italic")[Z#sub[2]])
  draw.content(P(614, 510), text(size: 11pt, style: "italic")[A])
  draw.content(P(682, 424), text(size: 11pt, style: "italic")[K])
  // 上方冷阱/圆顶
  draw.line(P(690, 20), P(690, 110), stroke: 2.2pt + black)
  draw.line(P(760, 20), P(760, 110), stroke: 2.2pt + black)
  draw.line(P(690, 20), P(760, 20), stroke: 2.6pt + black)
  draw.line(P(690, 70), P(760, 70), stroke: 2.2pt + black)
  draw.line(P(700, 4), P(700, 110), stroke: 2.0pt + black)
  draw.line(P(750, 4), P(750, 110), stroke: 2.0pt + black)

  // ============ 橙色标注 ============
  draw.content(P(8, 214), text(size: 22pt, font: "Arial", fill: orange, weight: "bold")[He 源])
  draw.line(P(152, 262), P(380, 262), stroke: 3pt + orange)
  draw.line(P(358, 250), P(380, 262), stroke: 3pt + orange)
  draw.line(P(358, 274), P(380, 262), stroke: 3pt + orange)
  draw.content(P(292, 356), text(size: 22pt, font: "Arial", fill: orange, weight: "bold")[LiF])
  draw.content(P(262, 420), text(size: 22pt, font: "Arial", fill: orange, weight: "bold")[晶体])
  draw.line(P(346, 416), P(432, 264), stroke: 3pt + orange)
  draw.line(P(414, 266), P(432, 264), stroke: 3pt + orange)
  draw.line(P(424, 282), P(432, 264), stroke: 3pt + orange)
  draw.content(P(640, 22), text(size: 22pt, font: "Arial", fill: orange, weight: "bold")[探测器])
  draw.line(P(662, 70), P(662, 160), stroke: 3pt + orange)
  draw.line(P(650, 140), P(662, 160), stroke: 3pt + orange)
  draw.line(P(674, 140), P(662, 160), stroke: 3pt + orange)
  draw.content(P(4, 568), text(size: 22pt, font: "Arial", fill: orange, weight: "bold")[Fizeau 型开槽])
  draw.content(P(4, 626), text(size: 22pt, font: "Arial", fill: orange, weight: "bold")[圆盘速度选择器])
  draw.content(P(4, 702), text(size: 22pt, font: "Arial", fill: orange, weight: "bold")[转速 133 转/秒])
  draw.line(P(380, 594), P(448, 534), stroke: 3pt + orange)
  draw.line(P(430, 536), P(448, 534), stroke: 3pt + orange)
  draw.line(P(440, 550), P(448, 534), stroke: 3pt + orange)

  // ============ (b) 右下角缩图 ============
  let ix0 = 700
  let iy0 = 548
  let ix1 = 1254
  let iy1 = 744
  draw.rect(P(ix0, iy0), P(ix1, iy1), fill: white, stroke: 2.4pt + black)
  // 内坐标轴
  let ax0 = ix0 + 66
  let ax1 = ix1 - 12
  let ay0 = iy0 + 10
  let ay1 = iy1 - 30
  draw.line(P(ax0, ay0), P(ax0, ay1), P(ax1, ay1), stroke: 1.4pt + black)
  // 刻度
  for k in range(0, 8) {
    let xx = ax0 + 28 + k * 64
    draw.line(P(xx, ay1 - 8), P(xx, ay1), stroke: 0.9pt + black)
  }
  draw.content(P(ax0 + 46, ay1 + 22), text(size: 7pt)[-30°])
  draw.content(P(ax0 + 356, ay1 + 22), text(size: 7pt)[-10°])
  draw.content(P(ax0 + 456, ay1 + 22), text(size: 7pt)[10°])
  draw.content(P(ax0 + 556, ay1 + 22), text(size: 7pt)[+30°])
  draw.line(P(ix0 + 70, 100), P(ix0 + 70, 50), stroke: 0.8pt + black)
  draw.content(P(ix0 + 26, iy0 + 106), text(size: 7pt)[曲线 30])
  draw.content(P(ix0 + 56, iy0 + 60), text(size: 7pt)[ℐ])
  // 曲线：三峰（左宽峰、中尖峰、右宽峰）
  let c = ()
  for k in range(0, 160) {
    let t = k / 159 * 40 - 20
    let v = 0.12
    v += 0.45 * calc.exp(-calc.pow((t + 17) / 4.2, 2))
    v += 0.86 * calc.exp(-calc.pow((t + 0.0) / 1.1, 2))
    v += 0.55 * calc.exp(-calc.pow((t - 15.5) / 3.8, 2))
    let xx = ax0 + (t + 20) / 40 * (ax1 - ax0)
    let yy = ay1 - v * (ay1 - ay0)
    c.push(P(xx, yy))
  }
  draw.line(..c, stroke: 1.3pt + black)
  draw.content(P(ix0 + 286, iy1 - 8), text(size: 7pt)[图 17.])
})
