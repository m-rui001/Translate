// =====================================================================
// 图 shot_cartpole_balancing_keypoints —— 倒立摆平衡关键点截图（近似）
// 原图：data/shot_cartpole_balancing_keypoints.png（501×301）
// 画面：小车轨道 + 摆杆 + 关键点标记 + 底部播放控制条。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 501
#let H = 301
#let k = kit(W, H, wcm: 10.0)
#let (P, rect, circle, ln, arr, pl, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.txt)

#set page(width: 10.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f5f7fb"), stroke: none)
  // 地面
  ln((20, 220), (480, 220), stroke: st(ink, 2pt))
  // 小车
  rect(205, 185, 305, 220, fill: rgb("#6b7a99"), stroke: st(ink, 1.4pt), radius: 4pt)
  circle(230, 222, 10, fill: ink, stroke: none)
  circle(280, 222, 10, fill: ink, stroke: none)
  // 摆杆
  ln((255, 190), (290, 70), stroke: st(rgb("#3b6fb5"), 5pt))
  // 关键点（绿色圆点）
  for (x, y) in ((255, 190), (290, 70), (230, 222), (280, 222), (205, 200), (305, 200)) {
    circle(x, y, 6, fill: rgb("#39b54a"), stroke: st(white, 1pt))
  }
  // 底部控制条
  rect(0, 255, W, H, fill: rgb("#e6ebf2"), stroke: none)
  pl(((25, 270), (25, 288), (42, 279)), fill: rgb("#333333"), stroke: none, close: true)
  rect(60, 276, 430, 282, fill: rgb("#9aa5b8"), stroke: none, radius: 2pt)
  circle(250, 279, 7, fill: rgb("#333333"), stroke: none)
  txt(460, 279, [1.0x], size: 8pt)
})
