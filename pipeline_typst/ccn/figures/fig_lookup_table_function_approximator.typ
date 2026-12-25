// 查表函数逼近器：f(x) 曲线、若干竖直查表柱与输入 x 轴
#set page(width: 15cm, height: 8.37cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(982, 548, wcm: 15.0)
#let (P, txt, rect, ln, curve, dash, pl, arr) = (K.P, K.txt, K.rect, K.ln, K.curve, K.dash, K.pl, K.arr)
#context canvas({
  draw.rect(P(0,0), P(982,548), fill: white, stroke: none)
  txt(24, 210, [f(x)], size: 32pt)
  txt(400, 520, [x], size: 32pt)
  // 图框
  rect(110, 40, 880, 490, stroke: st(ink, 1.2pt))
  // f(x) 曲线（虚线）
  let pts = ((115, 350), (160, 290), (210, 190), (260, 130), (320, 100), (390, 90), (460, 100), (520, 140),
             (560, 220), (590, 340), (620, 400), (660, 420), (700, 380), (740, 290), (780, 250), (820, 280), (860, 360), (870, 390))
  pl(pts, stroke: st(ink, 1.8pt, dash: (5pt, 2.5pt)))
  // 四个查表柱
  for x in (290, 330, 370, 730) {
    rect(x, 55, x + 16, 450, stroke: st(ink, 0.8pt))
    ln((x + 8, 55), (x + 8, 450), stroke: st(ink, 0.5pt))
  }
  // 柱顶小箭头（在曲线交点）
  arr((300, 140), (290, 100), t: 0.8pt, scale: 0.35)
  arr((340, 110), (330, 90), t: 0.8pt, scale: 0.35)
  arr((380, 95), (370, 90), t: 0.8pt, scale: 0.35)
  arr((738, 290), (730, 330), t: 0.8pt, scale: 0.35)
  // 说明文字
  txt(660, 110, [查找表], size: 14pt)
  txt(650, 145, [存储已学], size: 14pt)
  txt(650, 180, [输入/输出], size: 14pt)
  txt(650, 215, [配对], size: 14pt)
})
