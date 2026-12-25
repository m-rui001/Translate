// 图 7.16 多级 LLIR 编译器框架（解析、优化与 WCET 分析）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 377 / 695, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(695, 377, wcm: 14)
  bg()
  let yl = rgb("#fdf3c8")
  let bl = rgb("#dbe8f7")
  // 左侧：C Sources -> ICD-C Parser -> HL-IR
  box(10, 130, 90, 180, [C Sources], px: 18, fill: yl)
  box(108, 120, 176, 190, [ICD-C\nParser], px: 17, fill: bl)
  box(194, 122, 260, 188, [HL-IR], px: 19, fill: yl)
  arr(90, 155, 106, 155, lw: 0.8, scale: 0.28)
  arr(176, 155, 192, 155, lw: 0.8, scale: 0.28)
  // 中间：Code Selector -> LLIR
  box(290, 100, 360, 180, [Code\nSelector], px: 17, fill: bl)
  arr(260, 155, 288, 140, lw: 0.8, scale: 0.28)
  rect(380, 120, 450, 200, fill: bl, stroke: ink, lw: 0.8)
  txt(415, 150, [LLIR], px: 19)
  arr(360, 150, 378, 160, lw: 0.8, scale: 0.28)
  // 右侧：CRL2 / aiT
  box(480, 80, 540, 140, [CRL2], px: 18, fill: yl)
  box(480, 160, 540, 230, [aiT], px: 18, fill: yl)
  pl(((450, 150), (478, 110)), lw: 0.8)
  arr(476, 112, 480, 110, lw: 0.8, scale: 0.25)
  pl(((450, 170), (478, 190)), lw: 0.8)
  arr(476, 188, 480, 190, lw: 0.8, scale: 0.25)
  box(580, 160, 660, 230, [CRL2+\nWCET_EST], px: 16, fill: yl)
  arr(540, 195, 578, 195, lw: 0.8, scale: 0.28)
  // 底部：Back-annotation 与 WCET-Optimized Assembly
  box(290, 270, 360, 340, [Back-\nannotation], px: 17, fill: bl)
  arr(415, 200, 415, 260, lw: 0.8, scale: 0.28)
  arr(360, 305, 415, 305, lw: 0.8, scale: 0.28)
  box(380, 270, 530, 350, [WCET-\nOptimized\nAssembly], px: 17, fill: yl)
  arr(530, 310, 560, 310, lw: 0.8, scale: 0.28)
  // 顶部与左侧优化框
  box(290, 30, 440, 70, [Optimizations], px: 18, fill: bl)
  box(194, 30, 260, 70, [Optimizations], px: 17, fill: bl)
  arr(327, 70, 327, 98, lw: 0.8, scale: 0.28)
  arr(227, 70, 227, 100, lw: 0.8, scale: 0.28)
  // 竖排标签 CRL2/LLIR 与 LLIR2CRL
  txt(468, 170, [CRL2 / LLIR], px: 15, angle: 90deg)
  txt(550, 150, [CRL2 / LLIR], px: 15, angle: 90deg)
  txt(560, 250, [CRL2 / LLIR], px: 15, angle: 90deg)
})
