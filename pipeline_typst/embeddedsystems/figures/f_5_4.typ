// 图 5.4 执行时间分布与 BCET/WCET 估计
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 241 / 538, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(538, 241, wcm: 14)
  bg()
  let ink = luma(30)
  let redc = rgb("#e3342f")
  // 坐标轴
  arr(44, 200, 522, 200, lw: 1.1, scale: 0.42)
  arr(44, 200, 44, 26, lw: 1.1, scale: 0.42)
  txt(502, 178, $t$, px: 22, style: "italic")
  // 纵轴说明（中文，置于轴右侧，避免压住箭头）
  txt(58, 38, [执行时间分布], px: 20, anchor: "west")
  // 直方图阶梯包络（BCET 与 WCET 之间）
  let bars = (
    (160, 5), (176, 12), (190, 24), (204, 17), (218, 44),
    (232, 36), (246, 62), (260, 54), (274, 92), (288, 86),
    (302, 70), (316, 49), (330, 67), (344, 57), (358, 33),
    (372, 28), (386, 38), (400, 25), (414, 18), (428, 11),
  )
  let step = ((160, 200),)
  for (x, h) in bars {
    step.push((x, 200 - h))
    step.push((x + 14, 200 - h))
  }
  step.push((442, 200))
  pl(step, stroke: redc, lw: 1.15)
  // 四条关键时刻标记
  let mark(x, y0: 78, y1: 215) = {
    ln(x, y0, x, y1, stroke: ink, lw: 1.05)
  }
  mark(82, y0: 82, y1: 216)
  mark(154, y0: 78, y1: 215)
  mark(446, y0: 78, y1: 215)
  mark(506, y0: 82, y1: 216)
  // 标签
  txt(84, 230, [$"BCET"_"EST"$], px: 18)
  txt(154, 66, [BCET], px: 21)
  txt(446, 66, [WCET], px: 21)
  txt(499, 230, [$"WCET"_"EST"$], px: 18)
})
