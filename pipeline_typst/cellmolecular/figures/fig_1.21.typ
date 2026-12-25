// =====================================================================
// 图 1.21 —— 植物细胞叶绿体超微结构透射电镜照片（矢量示意）
// 原图：figures/fig_1.21.jpeg（475×491）
// 顶部黑色横条为原截图自带标题栏（文字未截入）；图内标注 PL（质体膜/基粒）、
// m（膜）、S（淀粉粒）及比例尺 "µm"。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 475
#let H = 491
#let k = kit(W, H, wcm: 9.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 9.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.94pt, lang: "zh", region: "cn")

#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1) * 43758.5453
  v - calc.floor(v)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部黑色横条（原图截图上缘）
  rect(0, 0, 475, 46, fill: rgb("#080808"), stroke: none)

  // 电镜灰底（右下角较暗）
  rect(0, 46, 475, 491, fill: rgb("#b9b9b9"), stroke: none)
  // 底部较暗的细胞壁/相邻细胞带（原图左下深色带）
  poly(((0, 455), (120, 448), (360, 470), (475, 462), (475, 491), (0, 491)),
    close: true, fill: rgb("#7a7a7a"), stroke: none)

  // 中央斜贯的叶绿体轮廓（浅色被膜）
  let chl = ((8, 420), (40, 310), (120, 180), (250, 90), (390, 62), (465, 96),
             (450, 180), (370, 300), (250, 400), (120, 470), (30, 480))
  poly(chl, close: true, fill: rgb("#9c9c9c"), stroke: st(rgb("#e6e6e6"), 3pt))

  // 类囊体膜/基粒：成排的深色细线带
  for j in range(12) {
    let pts = ()
    for t in range(14) {
      let x = 30 + t * 31 + j * 12
      let y = 250 + j * 11 + 22 * calc.sin(t * 0.55 + j * 0.35)
      pts.push((x, y))
    }
    poly(pts, stroke: st(rgb("#2c2c2c"), 2.4pt))
  }
  // 上部基粒密集带
  for j in range(8) {
    let pts = ()
    for t in range(12) {
      let x = 140 + t * 28 + j * 6
      let y = 130 + j * 9 + 14 * calc.sin(t * 0.6 + j * 0.4)
      pts.push((x, y))
    }
    poly(pts, stroke: st(rgb("#333333"), 2.2pt))
  }
  // 淀粉粒 S（浅色椭圆）
  circle(236, 206, 42, fill: rgb("#d8d8d8"), stroke: st(rgb("#555555"), 2.4pt))
  circle(232, 200, 30, fill: rgb("#efefef"))
  // 基质颗粒
  for i in range(180) {
    let x = 20 + rnd(i + 5) * 440
    let y = 60 + rnd(i + 105) * 420
    circle(x, y, 1 + rnd(i + 9) * 1.4, fill: rgb("#3a3a3a"))
  }

  // 标注
  txt(40, 84, [PL], size: 6.58pt, weight: "bold", fill: white)
  txt(130, 68, [m], size: 6.58pt, weight: "bold", fill: rgb("#1a1a1a"))
  txt(236, 206, [S], size: 7.13pt, weight: "bold", fill: rgb("#111111"))
  // 箭头：PL / m 指向类囊体片层
  arr((46, 96), (62, 148), col: rgb("#111111"), t: 1.8pt, scale: 0.45)
  arr((138, 82), (152, 160), col: rgb("#111111"), t: 1.8pt, scale: 0.45)
  // 右侧细引线（指向基粒）
  arr((392, 112), (346, 184), col: rgb("#222222"), t: 1.2pt, scale: 0.35)
  arr((426, 148), (360, 232), col: rgb("#222222"), t: 1.2pt, scale: 0.35)
  // 比例尺（仅有单位 µm，原图未标数值）
  ln((350, 478), (440, 478), stroke: st(rgb("#111111"), 2pt))
  txt(395, 460, [µm], size: 5.49pt, weight: "bold", fill: rgb("#111111"))
})
