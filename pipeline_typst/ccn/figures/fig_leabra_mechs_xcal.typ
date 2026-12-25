// Leabra 机制总览：深层皮层片、双向兴奋、k-Winners 抑制竞争、学习规则与点神经元
#set page(width: 15cm, height: 13.93cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(1063, 987, wcm: 15.0)
#let (P, txt, ln, curve, circle, rect, arr) = (K.P, K.txt, K.ln, K.curve, K.circle, K.rect, K.arr)
// 一个皮层片（平行四边形），含两排金字塔神经元
#let slab(y0, fill) = {
  draw.line(P(90, y0), P(620, y0), P(690, y0 + 80), P(160, y0 + 80), close: true, fill: fill, stroke: st(ink, 0.9pt))
  // 两排神经元（小三角）
  for r in range(2) {
    for c in range(9) {
      let x = 150 + c * 52 + r * 24
      let y = y0 + 24 + r * 34
      draw.line(P(x - 9, y + 12), P(x + 9, y + 12), P(x, y - 8), close: true, stroke: st(rgb("#555555"), 0.6pt), fill: rgb("#f5b8b8"))
    }
  }
}
#context canvas({
  draw.rect(P(0,0), P(1063,987), fill: white, stroke: none)
  txt(530, 36, [Leabra 机制], size: 16pt)
  // 左侧三层皮层片
  slab(100, rgb("#e6d8f5"))
  slab(250, rgb("#e8e0f0"))
  slab(420, rgb("#e8e8f0"))
  txt(40, 100, [深层], size: 8pt); txt(40, 116, [(many], size: 8pt); txt(40, 132, [layers)], size: 8pt)
  txt(40, 300, [双向], size: 8pt); txt(40, 316, [兴奋], size: 8pt)
  // 层间双向竖直箭头
  arr((120, 180), (120, 250), scale: 0.4); arr((130, 250), (130, 180), scale: 0.4)
  arr((120, 330), (120, 420), scale: 0.4); arr((130, 420), (130, 330), scale: 0.4)
  arr((450, 180), (450, 250), scale: 0.4); arr((460, 250), (460, 180), scale: 0.4)
  arr((450, 330), (450, 420), scale: 0.4); arr((460, 420), (460, 330), scale: 0.4)
  // 右侧学习说明
  txt(740, 160, [学习], size: 9pt)
  txt(740, 190, [Δw = x y\*(y- - x y)  (Error-driven)], size: 7pt)
  txt(740, 208, [    + x y\*(y - y-)    (BCM Hebbian)], size: 7pt)
  // 中部抑制竞争
  txt(740, 300, [k-赢者], size: 8pt)
  txt(740, 316, [抑制性], size: 8pt)
  txt(740, 332, [竞争], size: 8pt)
  txt(840, 302, [(sparse], size: 6pt); txt(840, 316, [分布式], size: 6pt); txt(840, 330, [representations)], size: 6pt)
  // 底部放大圆圈：点神经元
  circle(760, 720, 130, fill: rgb("#e8f0fa"), stroke: st(rgb("#4a7ab8"), 1.4pt))
  // 圆内：输入、胞体三角形、输出
  for x in (680, 730, 780) { arr((x, 800), (730, 730), scale: 0.35) }
  draw.line(P(680, 720), P(780, 720), P(730, 660), close: true, stroke: st(ink, 1.2pt), fill: rgb("#d0e0f5"))
  txt(730, 700, [σ], size: 9pt)
  arr((730, 660), (730, 620), scale: 0.4)
  txt(730, 850, [整合发放], size: 8pt)
  txt(730, 868, [点神经元], size: 8pt)
  txt(760, 620, [θ], size: 8pt)
})
