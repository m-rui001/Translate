// 粗略编码：连续维度上三个重叠的激活调谐曲线（红/绿/蓝）
#set page(width: 12cm, height: 4.57cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 433
#let H = 165
#let K = kit(W, H, wcm: 12.0)
#let (P, txt, arr, curve, circle) = (K.P, K.txt, K.arr, K.curve, K.circle)
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 坐标轴
  arr((48, 128), (410, 128), scale: 0.5)
  arr((48, 128), (48, 14), scale: 0.5)
  txt(24, 66, [激活], size: 8pt, angle: -90deg)
  txt(228, 156, [连续维度], size: 9pt)
  txt(228, 143, [（光频率）], size: 8pt)
  // 三条调谐曲线（虚线分峰）
  let red = rgb("#d32f2f")
  let green = rgb("#2e9b3a")
  let blue = rgb("#3949ab")
  // 红峰
  curve(((52, 128), (90, 118), (118, 72), (140, 40), (160, 64), (190, 118), (220, 128)), stroke: st(red, 1.3pt))
  // 绿峰（虚线）
  curve(((130, 128), (160, 116), (186, 80), (210, 52), (236, 82), (264, 118), (292, 128)), stroke: st(green, 1.3pt))
  // 蓝峰（点线）
  curve(((210, 128), (242, 120), (276, 82), (302, 56), (328, 86), (360, 120), (394, 128)), stroke: st(blue, 1.3pt))
  // 峰顶三个球
  circle(158, 36, 10, fill: rgb("#e53935"), stroke: st(rgb("#7b1010"), 0.7pt))
  circle(210, 48, 10, fill: rgb("#43a047"), stroke: st(rgb("#1b5e20"), 0.7pt))
  circle(300, 52, 10, fill: rgb("#5c6bc0"), stroke: st(rgb("#1a237e"), 0.7pt))
})
