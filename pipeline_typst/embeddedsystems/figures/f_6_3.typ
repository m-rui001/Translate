// 图 6.3 调度表与分发器（Dispatcher）最坏执行时间
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 233 / 452, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(452, 233, wcm: 12)
  bg()
  // 表格
  let x0 = 15
  let y0 = 14
  let cw = 85
  let rh = 37
  rect(x0, y0, x0 + cw * 3, y0 + rh * 8, fill: white, stroke: ink, lw: 0.8)
  for i in range(1, 3) { ln(x0 + i * cw, y0, x0 + i * cw, y0 + rh * 8, lw: 0.7) }
  for j in range(1, 8) { ln(x0, y0 + j * rh, x0 + cw * 3, y0 + j * rh, lw: 0.7) }
  let rows = (
    ("Time", "Action", "WCET"),
    ("10", "start τ1", "12"),
    ("17", "send M5", ""),
    ("22", "stop τ1", ""),
    ("38", "start τ2", "20"),
    ("47", "send M3", ""),
    ("...", "...", "..."),
  )
  for j in range(rows.len()) {
    for i in range(3) {
      txt(x0 + i * cw + cw / 2, y0 + j * rh + 18, rows.at(j).at(i), px: 17)
    }
  }
  // 分发器
  arr(270, 120, 306, 120, lw: 0.9, scale: 0.3)
  rect(308, 80, 430, 190, fill: white, stroke: ink, lw: 0.9)
  txt(369, 164, [Dispatcher], px: 20)
  // 时钟图标
  circ(369, 116, 17, fill: white, lw: 0.8)
  pl(((369, 116), (369, 104)), lw: 0.9)
  pl(((369, 116), (380, 120)), lw: 0.9)
})
