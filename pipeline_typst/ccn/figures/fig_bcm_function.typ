// BCM 可塑性函数 φ(y)：S 形曲线、滑动阈值 θ_M、坐标轴 y
#set page(width: 14cm, height: 10.57cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 817
#let H = 617
#let K = kit(W, H, wcm: 14.0)
#let (P, arr, txt, curve, dash) = (K.P, K.arr, K.txt, K.curve, K.dash)
#let ln = K.ln
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 坐标轴（y 水平、φ 垂直，原点在虚线交汇）
  let ox = 150.0
  let oy = 330.0
  dash((10, oy), (817, oy), t: 1.2pt, d: (4pt, 4pt))
  dash((ox, 10), (ox, 600), t: 1.2pt, d: (4pt, 4pt))
  arr((ox, oy), (790, oy), scale: 0.6)
  txt(730, 355, [y], size: 22pt, anchor: "start")
  // φ(y) 曲线：负值谷再 S 形上升
  curve(((ox, oy), (200, 420), (240, 470), (290, 490), (340, 485), (390, 440), (440, 330),
         (475, 210), (520, 110), (565, 52), (620, 30), (680, 22)), stroke: st(rgb("#1533c4"), 3.0pt))
  txt(58, 130, [φ(y)], size: 26pt, style: "italic")
  // θ_M 红箭头与虚线阈值
  let tx = 478.0
  for yy in range(0, 12) {
    let y0 = 460 + yy * 12
    if y0 < 570 { draw.line(P(tx, y0), P(tx, y0 + 6), stroke: st(rgb("#d32f2f"), 2.0pt)) }
  }
  arr((245, 270), (460, 270), col: rgb("#d32f2f"), t: 2.0pt, scale: 0.6)
  arr((500, 270), (700, 270), col: rgb("#d32f2f"), t: 2.0pt, scale: 0.6)
  txt(480, 235, [θ], size: 22pt, style: "italic")
  txt(495, 250, [M], size: 14pt, style: "italic")
})
