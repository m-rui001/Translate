// =====================================================================
// 图 1.4 —— 约瑟夫·傅里叶（J.-B. J. Fourier）肖像版画
// 原图：figures/fig01-04.png（1327×1643 px）
// 说明：人物版画用灰阶矢量线条/色块示意近似（非逐笔复制）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let Hpx = 1643
#let u = W / 1327
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1327, 1643), fill: white, stroke: none)
  // 版画外框
  draw.rect(P(120, 80), P(1210, 1560), fill: rgb("#f4f4f2"), stroke: 2pt)

  // ---------- 肩部/外套（深色色块） ----------
  draw.line(
    ..(
      P(200, 1500), P(215, 1180), P(310, 1020), P(480, 940),
      P(880, 930), P(1060, 1000), P(1150, 1200), P(1155, 1500),
    ),
    close: true, fill: rgb("#5a5a58"), stroke: 1.5pt,
  )
  // 大衣翻领（浅色）
  draw.line(
    ..(P(430, 980), P(560, 1420), P(650, 1200), P(660, 960)),
    close: true, fill: rgb("#cfcfcb"), stroke: 1.5pt,
  )
  // 高领白衬衫
  draw.line(
    ..(P(600, 890), P(760, 1000), P(730, 1380), P(640, 1380), P(620, 1050)),
    close: true, fill: rgb("#f2f2ee"), stroke: 1.4pt,
  )
  // 领结/领巾
  draw.line(
    ..(P(600, 980), P(760, 1010), P(790, 1170), P(670, 1120), P(570, 1190)),
    close: true, fill: rgb("#e8e8e2"), stroke: 1.4pt,
  )

  // ---------- 颈部 ----------
  draw.line(
    ..(P(540, 760), P(760, 760), P(760, 980), P(650, 1030), P(530, 960)),
    close: true, fill: rgb("#dcd6c8"), stroke: 1.5pt,
  )

  // ---------- 头部 ----------
  // 脸轮廓
  draw.line(
    ..(P(470, 360), P(740, 300), P(890, 430), P(900, 640),
     P(820, 810), P(700, 900), P(560, 870), P(450, 740), P(420, 520)),
    close: true, fill: rgb("#e5dece"), stroke: 1.8pt,
  )

  // ---------- 卷发（用许多小弧/圆团表现） ----------
  let curls = (
    (450, 300, 58), (520, 240, 62), (600, 210, 60), (680, 205, 62),
    (760, 225, 64), (820, 280, 62), (865, 350, 58), (890, 430, 52),
    (410, 390, 52), (400, 470, 50), (420, 545, 48), (870, 500, 46),
    (885, 570, 44),
  )
  for c in curls {
    draw.circle(P(c.at(0), c.at(1)), radius: c.at(2) * u * 1cm,
      fill: rgb("#3c3832"), stroke: rgb("#1c1a16"), thickness: 1.5pt)
  }
  // 卷发高光小弧
  for c in curls {
    draw.arc(P(c.at(0) - 8, c.at(1) - 12), radius: c.at(2) * 0.6 * u * 1cm,
      start: 200deg, stop: 320deg, stroke: rgb("#8a8378"), thickness: 1.2pt)
  }

  // ---------- 五官（简化的版画式线条） ----------
  // 眉毛
  draw.line(P(545, 500), P(660, 485), stroke: 3pt)
  draw.line(P(710, 480), P(820, 495), stroke: 3pt)
  // 眼睛
  draw.circle(P(600, 545), radius: 26 * u * 1cm, fill: white, stroke: 1.8pt)
  draw.circle(P(760, 545), radius: 26 * u * 1cm, fill: white, stroke: 1.8pt)
  draw.circle(P(600, 548), radius: 10 * u * 1cm, fill: rgb("#2b2620"), stroke: none)
  draw.circle(P(760, 548), radius: 10 * u * 1cm, fill: rgb("#2b2620"), stroke: none)
  // 鼻梁与鼻翼
  draw.line(P(680, 540), P(670, 680), stroke: 2pt)
  draw.arc(P(672, 700), radius: 30 * u * 1cm, start: 0deg, stop: 180deg, stroke: 2pt)
  draw.line(P(650, 700), P(640, 690), stroke: 1.6pt)
  // 嘴
  draw.arc(P(680, 760), radius: 55 * u * 1cm, start: 200deg, stop: 340deg, stroke: 2.2pt)
  draw.line(P(635, 770), P(725, 770), stroke: 1.4pt)
  // 脸颊/下巴阴影线
  for i in range(6) {
    draw.line(P(520 + i * 7, 720 + i * 8), P(555 + i * 7, 700 + i * 8), stroke: (paint: rgb("#8c8578"), thickness: 1pt))
  }

  // ---------- 版画署名 ----------
  draw.content(P(300, 1490), text(size: fs(24), style: "italic")[J. Boilly 绘], anchor: "center")
  draw.content(P(1010, 1520), text(size: fs(24), style: "italic")[G. Fiesinger 雕版], anchor: "center")
  // 底边框
  draw.rect(P(120, 80), P(1210, 1560), fill: none, stroke: 2pt)
})
