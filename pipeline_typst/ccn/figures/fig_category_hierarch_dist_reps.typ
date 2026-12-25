// 类别层级与分布式表征：从 V1/V2/V4 到后部/前部 IT 的层级示意
#set page(width: 15.5cm, height: 4.93cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2127
#let H = 677
#let K = kit(W, H, wcm: 15.5)
#let (P, txt, arr, rect, ln, circle, curve) = (K.P, K.txt, K.arr, K.rect, K.ln, K.circle, K.curve)
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 左侧头像轮廓 + 眼睛（简化人侧脸）
  curve(((120, 260), (150, 180), (240, 150), (250, 230), (245, 310), (290, 360), (240, 390), (230, 470), (150, 450), (100, 360)), stroke: st(rgb("#c8a020"), 1.4pt), fill: rgb("#f5d76e55"), close: true)
  circle(255, 255, 14, fill: white, stroke: st(rgb("#555555"), 1.0pt))
  circle(255, 255, 6, fill: rgb("#2b2b2b"))
  // 五列脑区色块
  let cols = (
    (rgb("#b7e6c0"), [V1], 360), (rgb("#c8e6f0"), [V2], 580), (rgb("#cfe2f3"), [V4], 800),
    (rgb("#e0c8f0"), [IT 后部], 1030), (rgb("#f5c6c6"), [IT 前部], 1300),
  )
  let x0 = 330
  // V1
  rect(330, 220, 570, 500, fill: rgb("#c4efd0"), stroke: st(gray, 0.8pt)); txt(450, 522, [V1], size: 9pt)
  // V2
  rect(580, 200, 810, 510, fill: rgb("#c4e8f5"), stroke: st(gray, 0.8pt)); txt(695, 532, [V2], size: 9pt)
  // V4
  rect(860, 180, 1080, 500, fill: rgb("#cfe2f8"), stroke: st(gray, 0.8pt)); txt(970, 522, [V4], size: 9pt)
  // IT-posterior
  rect(1120, 160, 1360, 470, fill: rgb("#e3c8f5"), stroke: st(gray, 0.8pt)); txt(1240, 492, [IT 后部], size: 9pt)
  // IT-anterior
  rect(1420, 140, 1700, 450, fill: rgb("#f8c8c8"), stroke: st(gray, 0.8pt)); txt(1560, 472, [IT 前部], size: 9pt)
  // V1 中的朝向条/小点
  for i in range(7) {
    ln((380 + i * 24, 300 + calc.rem(i, 3) * 22), (390 + i * 24, 340 + calc.rem(i, 3) * 22), stroke: st(ink, 0.6pt))
  }
  // V2 中的正弦状轮廓线
  for i in range(3) { curve(((600, 300 + i * 40), (630, 280 + i * 40), (660, 320 + i * 40), (690, 290 + i * 40), (720, 320 + i * 40)), stroke: st(ink, 0.5pt)) }
  // V4 中的形状轮廓
  curve(((900, 300), (940, 270), (980, 300), (950, 340), (900, 330)), stroke: st(ink, 0.6pt), close: true)
  curve(((970, 350), (1010, 340), (1030, 380), (990, 400)), stroke: st(ink, 0.6pt), close: true)
  // IT 中的对象小图标（椭圆/圆形/脸）
  for i in range(2) {
    for j in range(3) { circle(1160 + i * 80, 230 + j * 85, 22, fill: rgb("#d8b8f0"), stroke: st(gray, 0.6pt)) }
  }
  for j in range(3) { circle(1480, 220 + j * 85, 30, fill: rgb("#f0c8c8"), stroke: st(gray, 0.6pt)) }
  // 层间连线（右侧轮廓括号）
  curve(((1640, 90), (1690, 120), (1690, 360), (1640, 400)), stroke: st(gray, 1.2pt))
  // 标签
  txt(1240, 54, [IT 后部], size: 8pt)
  txt(1560, 54, [IT 前部], size: 8pt)
  txt(970, 54, [V4], size: 8pt)
  txt(695, 54, [V2], size: 8pt)
  txt(450, 54, [V1], size: 8pt)
})
