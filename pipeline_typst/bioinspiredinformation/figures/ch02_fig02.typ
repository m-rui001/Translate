// =====================================================================
//  图 ch02_fig02 —— 计算范式在「生物启发性–认知性能」空间的分布：
//  左侧 time-independent（mem-computing、Deep learning networks），
//  右侧 time-dependent（Oscillator based computing、Spiking neural networks）
//  原图：figures/ch02_fig02.png（685×344），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, teal

#let W = 685
#let kit = kit(685, 344, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 344 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, 344), fill: white, stroke: none)

  // ---------------- 坐标轴 ----------------
  arr((30, 300), (30, 8), col: rgb("#e07a3f"), t: 1.6pt, scale: 0.5)
  arr((30, 300), (682, 300), col: rgb("#e07a3f"), t: 1.6pt, scale: 0.5)
  txt(16, 150, [认知表现], size: 11pt, angle: 90deg)
  txt(556, 326, [生物学启发], size: 11pt)

  // ---------------- 左侧：time-independent ----------------
  rect(42, 112, 420, 320, fill: rgb("#b9dbe8"), stroke: none, radius: 14pt)
  txt(242, 128, [时间无关], size: 11.5pt, fill: rgb("#0f3a5c"))
  // 蓝色椭圆：mem-computing
  ellipse(108, 252, 72, 50, fill: rgb("#1f5f8b"), stroke: none)
  txt(104, 240, [mem-], size: 9.5pt, fill: white)
  txt(104, 256, [计算], size: 9.5pt, fill: white)
  // 橙色圆：Deep learning networks
  circle(244, 220, 88, fill: rgb("#ef7a1f"), stroke: none)
  txt(244, 206, [深度学习], size: 10.5pt, fill: white)
  txt(244, 222, [网络], size: 10.5pt, fill: white)

  // ---------------- 右侧：time-dependent ----------------
  rect(390, 10, 652, 250, fill: rgb("#f6d6c2"), stroke: none, radius: 14pt)
  // 绿色椭圆：Spiking neural networks
  ellipse(540, 82, 76, 60, fill: rgb("#4f9f55"), stroke: none)
  txt(540, 64, [脉冲], size: 9.5pt, fill: white)
  txt(540, 80, [神经], size: 9.5pt, fill: white)
  txt(540, 96, [网络], size: 9.5pt, fill: white)
  // 黄色椭圆：Oscillator based computing
  ellipse(478, 146, 86, 48, fill: rgb("#efb51c"), stroke: st(rgb("#c99710"), 1.0pt))
  txt(478, 132, [振荡器], size: 9.5pt, fill: white)
  txt(478, 148, [基于], size: 9.5pt, fill: white)
  txt(478, 164, [计算], size: 9.5pt, fill: white)
  txt(540, 218, [时间依赖], size: 11.5pt, fill: rgb("#d9621f"))
})
