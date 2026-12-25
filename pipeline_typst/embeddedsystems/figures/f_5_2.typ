// 图 5.2 双目标优化：支配/被支配/无差异区域
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 320 / 1111, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1111, 320, wcm: 14)
  bg()
  // —— 左图：目标空间区域划分 ——
  arr(30, 290, 260, 290, lw: 0.9, scale: 0.3)
  arr(30, 290, 30, 30, lw: 0.9, scale: 0.3)
  txt(270, 292, $O_1$, px: 21, style: "italic")
  txt(20, 60, [min], px: 17, angle: 90deg)
  txt(260, 310, [min], px: 17)
  txt(30, 310, "", px: 17)
  txt(130, 40, [indifferent], px: 18)
  txt(190, 110, [dominated by (1)], px: 17)
  txt(175, 134, [(inferior designs)], px: 17)
  txt(60, 190, [dominating (1)], px: 17)
  txt(70, 214, [(superior designs)], px: 17)
  txt(130, 288, [indifferent], px: 17)
  // 点 (1) 与虚线划分
  circ(150, 160, 6, fill: ink, stroke: none)
  txt(162, 164, [(1)], px: 16)
  ln(150, 160, 150, 290, lw: 0.7, dash: (3pt, 2pt))
  ln(150, 160, 30, 160, lw: 0.7, dash: (3pt, 2pt))
  // —— 右图：支配设计点 ——
  arr(360, 290, 700, 290, lw: 0.9, scale: 0.3)
  arr(360, 290, 360, 30, lw: 0.9, scale: 0.3)
  txt(710, 292, $O_1$, px: 21, style: "italic")
  txt(350, 60, [min], px: 17, angle: 90deg)
  txt(700, 310, [min], px: 17)
  // 阶梯边界
  pl(((380, 60), (450, 60), (450, 130), (520, 130), (520, 200), (590, 200), (590, 250), (650, 250)), lw: 1.1)
  // 被支配点及箭头
  for (x, y) in ((470, 80), (540, 150), (610, 220)) {
    circ(x, y, 5, fill: ink, stroke: none)
    arr(x - 4, y + 4, x - 30, y + 24, lw: 0.7, scale: 0.25)
  }
  txt(480, 36, [dominated], px: 18)
  txt(520, 60, [design points], px: 18)
})
