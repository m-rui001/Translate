// =====================================================================
// 图 3.5 —— 大型给水预热器与 Swinglok 换热器实物照片
// 原图：figures/fig03-05.png（1744×2070 px）
// 说明：照片用灰阶矢量示意近似，配图说明文字完整重排。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 2070
#let u = W / 1744
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1744, 2070), fill: white, stroke: none)

  // ---------- 左上照片：筒体（管束抽出） ----------
  let ax0 = 90
  let ay0 = 60
  let ax1 = 620
  let ay1 = 1060
  draw.rect(P(ax0, ay0), P(ax1, ay1), fill: rgb("#e6e6e6"), stroke: 1.2pt)
  // 地面/阴影
  draw.rect(P(ax0, 600), P(ax1, ay1), fill: rgb("#c9c9c9"), stroke: none)
  // 大筒体（斜向透视）
  draw.line(..(P(180, 980), P(230, 760), P(330, 640), P(430, 600), P(520, 610), P(560, 690), P(540, 990), P(360, 1030), P(200, 1020)), close: true, fill: rgb("#9c9c9c"), stroke: 2pt, curve: "catmull-rom")
  // 筒体开口（上端椭圆）
  draw.circle(P(430, 610), radius: 85 * u * 1cm, fill: rgb("#555"), stroke: 2pt)
  draw.circle(P(430, 610), radius: 62 * u * 1cm, fill: rgb("#2e2e2e"), stroke: 1.4pt)
  // 抽出管束（格栅状长条）
  for i in range(8) {
    let x = 260 + i * 34
    draw.line(P(x, 650), P(x + 120, 160), stroke: 2pt)
  }
  for j in range(16) {
    let t = j / 15
    draw.line(P(255 + t * 90, 640 - t * 360), P(465 + t * 100, 680 - t * 330), stroke: 1.2pt)
  }
  // 旁侧小筒体
  draw.line(..(P(90, 700), P(180, 690), P(190, 780), P(100, 800)), close: true, fill: rgb("#bcbcbc"), stroke: 1.6pt)
  // 说明文字
  draw.content(
    P(650, 360),
    block(width: 640 * u * 1cm, {
      set text(size: fs(21))
      par(justify: true, leading: 0.8em)[
        #emph[上方与左侧：] 一台大型给水预热器。管束已从壳体左侧抽出；上方插图为插入管束前的折流板。（照片由 Southwest Engineering Co. 提供）
      ]
    }),
    anchor: "north-west",
  )

  // ---------- 右上照片：巨大管束/翅片块 ----------
  let bx0 = 680
  let by0 = 60
  let bx1 = 1630
  let by1 = 790
  draw.rect(P(bx0, by0), P(bx1, by1), fill: rgb("#dcdcdc"), stroke: 1.2pt)
  // 密集网格（管束/翅片）
  for i in range(38) {
    let x = bx0 + i * 25
    draw.line(P(x, by0 + 20), P(x + 30, by1 - 150), stroke: (paint: rgb("#777"), thickness: 0.7pt))
  }
  for j in range(22) {
    let y = by0 + 25 + j * 26
    draw.line(P(bx0 + 5, y), P(bx1 - 5, y - 120), stroke: (paint: rgb("#777"), thickness: 0.7pt))
  }
  // 底部支座
  for i in range(5) {
    let x = 780 + i * 160
    draw.line(P(x, 660), P(x, 790), stroke: (paint: rgb("#666"), thickness: 6pt))
    draw.line(P(x - 40, 790), P(x + 80, 790), stroke: (paint: rgb("#555"), thickness: 10pt))
  }
  // 斜向大管
  draw.line(P(680, 650), P(1640, 470), stroke: (paint: rgb("#8c8c8c"), thickness: 24pt))
  draw.line(P(680, 650), P(1640, 470), stroke: (paint: rgb("#c4c4c4"), thickness: 10pt))

  // 下方文字
  draw.content(
    P(650, 1140),
    block(width: 1000 * u * 1cm, {
      set text(size: fs(21))
      par(justify: true, leading: 0.8em)[
        #emph[下方：] 小型“Swinglok”换热器，管束已从壳体抽出。（照片由 Graham Manufacturing Co. Inc. 提供）
      ]
    }),
    anchor: "north-west",
  )

  // ---------- 底部照片：Swinglok 换热器 ----------
  let cx0 = 90
  let cy0 = 1280
  let cx1 = 1650
  let cy1 = 1600
  draw.rect(P(cx0, cy0), P(cx1, cy1), fill: rgb("#efefef"), stroke: 1.2pt)
  // 水平筒体
  draw.rect(P(150, 1400), P(1600, 1520), fill: rgb("#9a9a9a"), stroke: 2pt)
  // 筒体内部管束（细线）
  for i in range(40) {
    let x = 350 + i * 30
    draw.line(P(x, 1415), P(x, 1505), stroke: (paint: rgb("#555"), thickness: 1.4pt))
  }
  // 端部法兰
  draw.rect(P(100, 1370), P(180, 1550), fill: rgb("#6d6d6d"), stroke: 2pt)
  draw.rect(P(1580, 1370), P(1680, 1550), fill: rgb("#6d6d6d"), stroke: 2pt)
  // 上方接管
  draw.rect(P(430, 1340), P(520, 1410), fill: rgb("#7a7a7a"), stroke: 2pt)
  draw.rect(P(1320, 1340), P(1410, 1410), fill: rgb("#7a7a7a"), stroke: 2pt)
  // 底部支座
  for x in (360, 1380) {
    draw.rect(P(x, 1520), P(x + 150, 1580), fill: rgb("#555"), stroke: 1.4pt)
  }
})
