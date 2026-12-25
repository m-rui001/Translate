// 图 1.5：教儿童区分番茄与玉米的监督学习过程（照片示意近似）
#import "../fig_common.typ": *
#let W = 1381
#let H = 823
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左侧儿童照片：背景 + 儿童半身像
  rect(P, 0, 130, 350, 680, fill: rgb("#e8d5d5"), stroke: none)
  rect(P, 0, 130, 350, 210, fill: rgb("#d9c0bd"), stroke: none)
  // 头发
  draw.circle(P(160, 210), radius: (105 * u, 95 * u), fill: rgb("#3a2b20"), stroke: none)
  // 脸
  draw.circle(P(170, 310), radius: (82 * u, 105 * u), fill: rgb("#d8a47a"), stroke: none)
  // 眼睛、嘴
  draw.circle(P(132, 300), radius: 8 * u, fill: rgb("#2a1a12"), stroke: none)
  draw.circle(P(205, 300), radius: 8 * u, fill: rgb("#2a1a12"), stroke: none)
  draw.circle(P(170, 355), radius: (24 * u, 12 * u), fill: rgb("#8a4a3a"), stroke: none)
  // 粉色连衣裙
  poly(P, ((55, 400), (290, 400), (345, 680), (0, 680)), fill: rgb("#e9c0d0"), stroke: rgb("#c98aa2"), w: 1pt, close: true)
  // 右侧玉米
  let corn-pts = ()
  draw.circle(P(1085, 150), radius: (290 * u, 125 * u), fill: rgb("#f5c518"), stroke: rgb("#c99a10"), w: 1.5pt)
  // 谷物颗粒纹理
  for i in range(9) {
    let yy = 45 + i * 26
    draw.line(P(815, yy), P(1315, yy + 40), stroke: (paint: rgb("#e0ac10"), thickness: 1pt))
  }
  for i in range(14) {
    let xx = 840 + i * 34
    draw.line(P(xx, 35 + i * 8), P(xx - 60, 265 + i * 2), stroke: (paint: rgb("#e8b414"), thickness: 0.8pt))
  }
  draw.circle(P(1320, 185), radius: (40 * u, 60 * u), fill: rgb("#efe7d2"), stroke: rgb("#c9b98a"), w: 1pt)
  // 右侧番茄
  draw.circle(P(1130, 630), radius: (250 * u, 180 * u), fill: rgb("#e03a2a"), stroke: rgb("#b32418"), w: 1.5pt)
  draw.circle(P(1190, 560), radius: (90 * u, 55 * u), fill: rgb("#f06a55"), stroke: none)
  // 番茄蒂
  for a in range(6) {
    let ang = a * 60deg
    let ex = 1105 + 85 * calc.cos(ang)
    let ey = 470 + 35 * calc.sin(ang)
    poly(P, ((1105, 475), (ex, ey), (1085, 470)), fill: rgb("#3f7a2a"), stroke: rgb("#2a5a1a"), w: 0.8pt, close: true)
  }
  draw.line(P(1105, 475), P(1110, 425), stroke: (paint: rgb("#4a6b2a"), thickness: 4pt))
  // 粗黑箭头
  arrow(P, 380, 345, 830, 180, w: 3.2pt, size: 8pt)
  arrow(P, 380, 345, 790, 585, w: 3.2pt, size: 8pt)
})
