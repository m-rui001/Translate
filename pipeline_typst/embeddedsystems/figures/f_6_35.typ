// 图 6.35 映射方案 (a) 与局部放大 (b)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 842 / 507, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(507, 842, wcm: 12)
  bg()
  let blue = rgb("#2b5fb0")
  let red = rgb("#d62728")
  // —— 上图 (a)：完整任务图与硬件网络 ——
  let tasks = (
    (1, 20, 24, 14), (5, 70, 24, 14), (3, 20, 62, 14), (7, 70, 62, 14),
    (2, 20, 104, 14), (6, 70, 104, 14), (4, 20, 146, 14),
  )
  for t in tasks {
    circ(t.at(1), t.at(2), 14, fill: white, stroke: blue, lw: 0.7)
    txt(t.at(1), t.at(2), str(t.at(0)), px: 13)
  }
  for (a, b) in ((1, 5), (5, 3), (3, 7), (2, 6), (6, 4), (5, 7)) {
    let p1 = tasks.at(a - 1)
    let p2 = tasks.at(b - 1)
    arr(p1.at(1), p1.at(2) + 14, p2.at(1), p2.at(2) - 14, lw: 0.6, scale: 0.2, col: blue)
  }
  let hw = ((160, 24), (160, 70), (160, 116), (160, 162), (160, 208))
  for h in hw { circ(h.at(0), h.at(1), 15, fill: white, stroke: red, lw: 0.8) }
  txt(196, 24, [RISC], px: 16)
  txt(196, 70, [shared b], px: 16)
  txt(196, 116, [HWM1], px: 16)
  txt(196, 162, [PTP bus], px: 16)
  txt(196, 208, [HWM2], px: 16)
  for (a, b) in ((0, 1), (1, 2), (1, 3), (2, 3), (3, 4), (2, 4)) {
    arr(hw.at(a).at(0), hw.at(a).at(1), hw.at(b).at(0), hw.at(b).at(1), lw: 0.7, scale: 0.22, col: red, both: true)
  }
  for t in tasks {
    arr(t.at(1) + 14, t.at(2), 145, 116, lw: 0.5, scale: 0.2, dash: (2pt, 2pt))
  }
  txt(110, 240, [(a)], px: 19)

  // —— 下图 (b)：局部放大 ——
  let y0 = 290
  let tasks2 = (
    (1, 20, y0 + 24), (5, 70, y0 + 24), (3, 20, y0 + 64), (7, 70, y0 + 64),
    (2, 20, y0 + 104), (6, 70, y0 + 104), (4, 20, y0 + 144),
  )
  for t in tasks2 {
    circ(t.at(1), t.at(2), 14, fill: white, stroke: blue, lw: 0.7)
    txt(t.at(1), t.at(2), str(t.at(0)), px: 13)
  }
  for (a, b) in ((1, 5), (5, 3), (3, 7), (2, 6), (6, 4), (5, 7)) {
    let p1 = tasks2.at(a - 1)
    let p2 = tasks2.at(b - 1)
    arr(p1.at(1), p1.at(2) + 14, p2.at(1), p2.at(2) - 14, lw: 0.6, scale: 0.2, col: blue)
  }
  let hw2 = ((300, y0 + 24), (300, y0 + 70), (300, y0 + 116), (300, y0 + 162), (300, y0 + 208))
  for h in hw2 { circ(h.at(0), h.at(1), 15, fill: white, stroke: red, lw: 0.8) }
  txt(336, y0 + 24, [RISC], px: 16)
  txt(336, y0 + 70, [shared b], px: 16)
  txt(336, y0 + 116, [HWM1], px: 16)
  txt(336, y0 + 162, [PTP bus], px: 16)
  txt(336, y0 + 208, [HWM2], px: 16)
  for (a, b) in ((0, 1), (1, 2), (1, 3), (2, 3), (3, 4), (2, 4)) {
    arr(hw2.at(a).at(0), hw2.at(a).at(1), hw2.at(b).at(0), hw2.at(b).at(1), lw: 0.7, scale: 0.22, col: red, both: true)
  }
  for t in tasks2 {
    arr(t.at(1) + 14, t.at(2), 285, y0 + 116, lw: 0.5, scale: 0.2, dash: (2pt, 2pt))
  }
  txt(110, y0 + 240, [(b)], px: 19)
})
