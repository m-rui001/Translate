// 噪声 XX1 激活函数：Noise=.005（红实线）与 Noise=0（蓝虚线）
#set page(width: 13cm, height: 10.15cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(533, 416, wcm: 13.0)
#let (P, txt, arr, pl, ln, curve, rect, dash) = (K.P, K.txt, K.arr, K.pl, K.ln, K.curve, K.rect, K.dash)
#let pl2 = pl
#context canvas({
  draw.rect(P(0,0), P(533,416), fill: white, stroke: none)
  txt(266, 24, [Noisy XX1 激活函数], size: 12pt)
  let ox = 90.0; let oy = 360.0; let sx = 9000.0; let sy = 310.0
  // 坐标轴
  arr((ox, oy), (ox + 430, oy), scale: 0.45)
  arr((ox, oy), (ox, oy - 330), scale: 0.45)
  txt(46, 200, [激活值], size: 10pt, angle: -90deg)
  txt(430, 398, [g_e - g_e^0], size: 10pt)
  // x 刻度 -0.02..0.04，原点在 g=0
  let x0 = ox + 0.02 * sx
  for v in (-0.02, 0.0, 0.02, 0.04) {
    let x = x0 + v * sx
    ln((x, oy), (x, oy + 4), stroke: st(ink, 0.6pt)); txt(x, oy + 16, [#v], size: 7pt)
  }
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let y = oy - v * sy
    ln((ox - 4, y), (ox, y), stroke: st(ink, 0.6pt)); txt(ox - 10, y, [#v], size: 7pt, anchor: "end")
  }
  // Noise=.005 红实线 S 形
  curve(((ox, oy), (x0 - 20, oy), (x0, oy - 12), (x0 + 15, oy - 70), (x0 + 30, oy - 190), (x0 + 55, oy - 260), (x0 + 100, oy - 288), (x0 + 200, oy - 300), (ox + 430, oy - 302)), stroke: st(rgb("#e53935"), 1.6pt))
  // Noise=0 蓝虚线（阈值 0 处突跳后平滑）
  pl(((ox, oy), (x0, oy), (x0 + 2, oy - 240), (x0 + 20, oy - 260), (x0 + 60, oy - 280), (x0 + 140, oy - 296), (ox + 430, oy - 302)), stroke: st(rgb("#3949ab"), 1.6pt, dash: (5pt, 3pt)))
  // 图例
  rect(300, 280, 450, 340, fill: white, stroke: st(ink, 0.8pt))
  ln((310, 296), (350, 296), stroke: st(rgb("#e53935"), 1.6pt)); txt(358, 296, [Noise = .005], size: 8pt, anchor: "start")
  ln((310, 320), (350, 320), stroke: st(rgb("#3949ab"), 1.6pt, dash: (5pt, 3pt))); txt(358, 320, [Noise = 0], size: 8pt, anchor: "start")
})
