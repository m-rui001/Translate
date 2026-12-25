// V1 简单细胞边缘检测器：LGN 圆形感受野汇聚到 V1 细胞（含狗边缘示意）
#set page(width: 11cm, height: 13.44cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(316, 386, wcm: 11.0)
#let (P, txt, circle, curve, ln, arr, rect) = (K.P, K.txt, K.circle, K.curve, K.ln, K.arr, K.rect)
#context canvas({
  draw.rect(P(0,0), P(316,386), fill: white, stroke: none)
  txt(150, 26, [V1 简单细胞边缘检测器], size: 10pt)
  // 左侧灰背景带（dog 图像近似）
  rect(16, 44, 150, 360, fill: rgb("#9a9a9a"), stroke: none)
  rect(16, 44, 40, 360, fill: rgb("#555555"), stroke: none)
  // LGN 圆形感受野：5 个蓝圆竖向排列，内含红圆
  for i in range(5) {
    let y = 100 + i * 52
    circle(90, y, 46, fill: rgb("#3030d0"), stroke: st(rgb("#1a1a9a"), 1.4pt))
    circle(100, y - 4, 30, fill: rgb("#f05050"), stroke: st(rgb("#c02020"), 1.2pt))
  }
  // V1 绿色细胞
  circle(255, 230, 34, fill: rgb("#30d030"), stroke: st(rgb("#1a9a1a"), 1.8pt))
  txt(280, 280, [V1], size: 10pt)
  // 汇聚连线：从各 LGN 圆到 V1
  for i in range(5) {
    let y = 100 + i * 52
    ln((140, y), (228, 230), stroke: st(ink, 1.4pt))
  }
  txt(70, 370, [LGN], size: 10pt)
})
