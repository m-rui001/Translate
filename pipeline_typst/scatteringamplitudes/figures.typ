// ============================================================
//  CeTZ 重绘的关键示意图（附中文注释）
//  原图：图 2.1 色序振幅在多粒子极点上的因子化
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let cetz-factorisation() = canvas({
  import draw: *
  // 左右两个灰底振幅块
  set-style(stroke: (paint: luma(60), thickness: 0.7pt), fill: luma(238))
  rect((-3.2, -0.7), (-1.45, 0.7), radius: 0.08)
  rect((1.45, -0.7), (3.2, 0.7), radius: 0.08)
  // 中间的极点传播子（粗线），标注 P_ij
  set-style(stroke: (paint: luma(30), thickness: 1.8pt))
  line((-1.45, 0), (1.45, 0))
  // 左侧入射外腿与右侧出射外腿
  set-style(stroke: (paint: luma(40), thickness: 0.95pt))
  line((-3.9, 0.45), (-3.2, 0.25))
  line((-3.9, -0.45), (-3.2, -0.25))
  line((3.2, 0.25), (3.9, 0.45))
  line((3.2, -0.25), (3.9, -0.45))
  // 标注（数学符号与原文一致）
  set-style(stroke: none, fill: luma(20))
  content((-2.35, 0.05), $A_L$)
  content((2.35, 0.05), $A_R$)
  content((0, 0.34), $P_(i j) -> 0$)
  content((-3.62, 0.62), $p_i$)
  content((-3.62, -0.62), $p_(j+1)$)
  content((3.62, 0.62), $p_(i-1)$)
  content((3.62, -0.62), $p_j$)
})
