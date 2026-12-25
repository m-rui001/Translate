// =====================================================================
// 图 3.6 —— 交叉流换热器实例照片：汽车散热器、空调冷凝器、板翅式回热器
// 原图：figures/fig03-06.png（1924×1898 px）
// 说明：照片用灰阶矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 1898
#let u = W / 1924
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1924, 1898), fill: white, stroke: none)

  // ================= a) 1980 Chevette 散热器 =================
  let ax0 = 80
  let ay0 = 60
  let ax1 = 830
  let ay1 = 620
  draw.rect(P(ax0, ay0), P(ax1, ay1), fill: rgb("#e9e9e9"), stroke: 1.4pt)
  // 散热器外框
  draw.rect(P(130, 110), P(770, 570), fill: rgb("#cfcfcf"), stroke: (paint: rgb("#333"), thickness: 4pt))
  // 顶部水室
  draw.rect(P(130, 110), P(770, 180), fill: rgb("#bdbdbd"), stroke: 2pt)
  // 底部水室
  draw.rect(P(130, 510), P(770, 570), fill: rgb("#bdbdbd"), stroke: 2pt)
  // 竖直扁管（密集细线）
  for i in range(34) {
    let x = 155 + i * 18
    draw.line(P(x, 185), P(x, 505), stroke: (paint: rgb("#666"), thickness: 1.2pt))
  }
  // 侧边安装耳
  draw.rect(P(100, 130), P(130, 200), fill: rgb("#444"), stroke: none)
  draw.rect(P(770, 470), P(800, 540), fill: rgb("#444"), stroke: none)
  // 加注口
  draw.circle(P(690, 140), radius: 22 * u * 1cm, fill: rgb("#555"), stroke: 2pt)
  // 文字说明 a
  draw.content(
    P(100, 690),
    block(width: 740 * u * 1cm, {
      set text(size: fs(24))
      par(justify: true, leading: 0.8em)[
        a. 1980 年 Chevette 散热器，两流体均不混合的交叉流换热器，可见竖直扁管边缘。
      ]
    }),
    anchor: "north-west",
  )

  // ================= b) 汽车空调冷凝器段 =================
  let bx0 = 430
  let by0 = 1010
  let bx1 = 900
  let by1 = 1480
  draw.rect(P(bx0, by0), P(bx1, by1), fill: rgb("#ededed"), stroke: 1.4pt)
  // 多排竖直波纹翅片
  for i in range(7) {
    let x = bx0 + 40 + i * 58
    draw.line(P(x, by0 + 30), P(x, by0 + 360), stroke: (paint: rgb("#9a9a9a"), thickness: 10pt))
    draw.line(P(x, by0 + 30), P(x, by0 + 360), stroke: (paint: rgb("#dcdcdc"), thickness: 3pt))
  }
  // 顶部集管
  for i in range(9) {
    let x = bx0 + 15 + i * 50
    draw.rect(P(x, by0 + 20), P(x + 28, by0 + 55), fill: rgb("#aaa"), stroke: 1.4pt)
  }
  // 文字说明 b
  draw.content(
    P(390, 1520),
    block(width: 520 * u * 1cm, {
      set text(size: fs(24))
      par(justify: true, leading: 0.8em)[
        b. 汽车空调冷凝器局部。气流穿过水平波浪管，横向掠过竖直翅片。
      ]
    }),
    anchor: "north-west",
  )

  // ================= c) 板翅式回热器模块 =================
  let cx0 = 1050
  let cy0 = 640
  let cx1 = 1830
  let cy1 = 1330
  // 模块外框（透视立方体）
  draw.line(..(P(cx0 + 60, cy0 + 160), P(cx1 - 40, cy0), P(cx1, cy0 + 540), P(cx0 + 130, cy0 + 700)), close: true, fill: rgb("#e4e4e4"), stroke: 2pt)
  // 内部斜层（板翅通道）
  for i in range(14) {
    let t = i / 14
    let x1 = cx0 + 60 + t * 640
    let y1 = cy0 + 160 - t * 160
    draw.line(P(x1, y1), P(x1 + 70, y1 + 540), stroke: (paint: rgb("#8f8f8f"), thickness: 9pt))
    draw.line(P(x1 + 8, y1), P(x1 + 78, y1 + 540), stroke: (paint: rgb("#d0d0d0"), thickness: 2pt))
  }
  // 文字说明 c
  draw.content(
    P(1020, 1380),
    block(width: 800 * u * 1cm, {
      set text(size: fs(24))
      par(justify: true, leading: 0.8em)[
        c. The basic 1 ft. × 1 ft. × 2 ft. module for a waste heat recuperator. It is a plate-fin, gas-to-air cross-flow heat exchanger with neither flow mixed.
      ]
    }),
    anchor: "north-west",
  )
})
