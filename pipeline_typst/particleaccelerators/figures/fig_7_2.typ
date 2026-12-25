// 图 7.2  同步回旋加速器（synchrocyclotron）剖面工程示意图
// 无文字标注：磁铁极靴（上下阴影块）、真空室、D 形电极、推进小车与引出装置的线稿
// 原图 1063×787 px，按像素位置重绘主要轮廓
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 11.1cm, margin: 0pt)
#let W = 1063
#let H = 787
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 上下磁铁极靴（带斜线阴影） =====
  for (yy0, yy1) in ((8, 162), (630, 782)) {
    draw.rect(P(572, yy0), P(930, yy1), fill: rgb("#f4f4f4"), stroke: 1pt)
    for i in range(0, 33) {
      let xx = 580 + i * 10
      draw.line(P(xx, yy0 + 6), P(xx + 34, yy0 + 46), stroke: (paint: rgb("#666666"), thickness: 0.35pt))
      draw.line(P(xx, yy1 - 40), P(xx + 34, yy1 - 6), stroke: (paint: rgb("#666666"), thickness: 0.35pt))
    }
    draw.line(P(750, yy0 + 4), P(750, yy1 - 4), stroke: (paint: blk, thickness: 0.5pt, dash: "dashed"))
  }

  // ===== 真空室与中央电极区 =====
  let chamber = (
    P(535, 215), P(600, 195), P(700, 188), P(820, 196), P(890, 215),
    P(925, 255), P(955, 300), P(960, 430), P(940, 530), P(900, 580),
    P(840, 605), P(700, 608), P(600, 600), P(545, 570), P(530, 520),
    P(528, 420), P(530, 300),
  )
  draw.line(..chamber, P(535, 215), stroke: 1.4pt)
  // 内部圆形 D 盒轮廓
  draw.line(..range(0, 65).map(i => {
    let t = -calc.pi * 0.35 + i / 64 * calc.pi * 1.7
    P(735 + 170 * calc.cos(t), 395 + 175 * calc.sin(t))
  }), stroke: 1pt)
  // 中心水平轴线
  draw.line(P(520, 390), P(1060, 390), stroke: (paint: blk, thickness: 0.45pt, dash: "dash-dotted"))
  draw.line(P(490, 390), P(700, 390), stroke: 1pt)
  // 内部弧线与电极间隙（D 形电极）
  draw.line(P(700, 390), P(760, 390), stroke: 1pt)
  draw.line(P(760, 330), P(780, 360), P(780, 420), P(760, 450), stroke: 1pt)
  draw.line(P(780, 360), P(860, 300), stroke: 0.7pt)
  draw.line(P(780, 420), P(855, 480), stroke: 0.7pt)
  draw.line(P(640, 330), P(720, 390), stroke: 0.7pt)
  draw.line(P(640, 455), P(720, 400), stroke: 0.7pt)
  // 下部弧形引出通道
  draw.line(..range(0, 25).map(i => {
    let t = 0.15 + i / 24 * 1.15
    P(735 + 190 * calc.cos(t), 395 + 195 * calc.sin(t))
  }), stroke: 1.2pt)
  draw.line(..range(0, 25).map(i => {
    let t = 0.15 + i / 24 * 1.15
    P(735 + 180 * calc.cos(t), 395 + 185 * calc.sin(t))
  }), stroke: 1pt)

  // ===== 左侧推进导轨与离子源小车 =====
  // 上下导轨
  for yy in (255, 495) {
    draw.line(P(130, yy), P(535, yy), stroke: 1pt)
    draw.line(P(130, yy + 28), P(535, yy + 28), stroke: 1pt)
    draw.line(P(130, yy), P(130, yy + 28), stroke: 1pt)
    for xx in (145, 250, 405, 500) {
      draw.line(P(xx, yy - 8), P(xx, yy + 36), stroke: 1pt)
      draw.line(P(xx + 12, yy - 4), P(xx + 12, yy + 32), stroke: 1pt)
    }
  }
  // 左端与上下导轨连接的粗梁
  draw.line(P(0, 258), P(130, 258), stroke: (paint: blk, thickness: 6pt))
  draw.line(P(0, 520), P(130, 520), stroke: (paint: blk, thickness: 6pt))
  // 左侧箱体（含内部线圈/磁体）
  draw.rect(P(180, 300), P(322, 468), fill: white, stroke: 1.2pt)
  draw.line(P(190, 310), P(310, 310), stroke: 0.7pt)
  draw.line(P(190, 458), P(310, 458), stroke: 0.7pt)
  for yy in (350, 420) {
    draw.line(P(190, yy), P(310, yy), stroke: 0.8pt)
  }
  for xx in (245, 270) {
    draw.circle(P(xx, 370), radius: 5 * u, stroke: 0.6pt)
    draw.circle(P(xx, 440), radius: 5 * u, stroke: 0.6pt)
  }
  // 中央离子源/谐振腔长箱
  draw.rect(P(310, 330), P(520, 458), fill: white, stroke: 1.2pt)
  draw.line(P(325, 360), P(505, 360), P(505, 432), P(325, 432), P(325, 360), stroke: 0.8pt)
  draw.line(P(325, 396), P(505, 396), stroke: 0.8pt)
  // 左端连接管
  draw.line(P(130, 320), P(180, 320), stroke: 1pt)
  draw.line(P(130, 445), P(180, 445), stroke: 1pt)
  // 垂直支撑柱
  draw.rect(P(286, 468), P(350, 598), fill: white, stroke: 1.2pt)
  draw.rect(P(292, 598), P(344, 606), fill: white, stroke: 1pt)
  // 斜向引线
  draw.line(P(46, 108), P(560, 196), stroke: 0.6pt)

  // ===== 右侧高频馈入与引出装置 =====
  draw.line(P(900, 195), P(962, 60), stroke: 0.8pt)
  // 右上角 RF 馈线（斜置矩形 + 小圆）
  let rf = (P(885, 250), P(945, 215), P(950, 245), P(892, 278))
  draw.line(..rf, P(885, 250), stroke: 1pt)
  for i in range(0, 6) {
    let t = i / 5
    draw.circle(P(892 + 55 * t, 240 + 12 * t), radius: 4 * u, stroke: 0.6pt)
  }
  draw.line(P(935, 230), P(1030, 255), stroke: 1pt)
  draw.rect(P(995, 240), P(1018, 262), fill: white, stroke: 1pt)
  // 右下大圆（阀/泵）与附件
  draw.circle(P(948, 530), radius: 42 * u, fill: white, stroke: 1.2pt)
  draw.circle(P(948, 530), radius: 30 * u, stroke: 0.7pt)
  draw.rect(P(978, 495), P(1022, 538), fill: white, stroke: 1pt)
  draw.line(P(990, 538), P(990, 590), stroke: 1pt)
  draw.line(P(1000, 560), P(1022, 560), stroke: 1pt)
  draw.circle(P(1008, 572), radius: 8 * u, stroke: 0.8pt)
  draw.circle(P(1020, 500), radius: 12 * u, stroke: 0.8pt)
})
