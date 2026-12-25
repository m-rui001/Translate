// 图 6.34 任务图到硬件网络的映射（虚线连接）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 431 / 453, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(453, 431, wcm: 12)
  bg()
  let blue = rgb("#2b5fb0")
  let red = rgb("#d62728")
  // 左侧任务节点
  let tasks = ((1, 30, 20), (5, 30, 60), (3, 30, 100), (7, 30, 140), (2, 30, 210), (6, 30, 250), (4, 30, 290))
  for t in tasks {
    circ(t.at(1), t.at(2), 15, fill: white, stroke: blue, lw: 0.8)
    txt(t.at(1), t.at(2), str(t.at(0)), px: 15)
  }
  // 任务图边
  for (a, b) in ((1, 5), (5, 3), (3, 7), (2, 6), (6, 4)) {
    let p1 = tasks.at(a - 1)
    let p2 = tasks.at(b - 1)
    arr(p1.at(1), p1.at(2) + 15, p2.at(1), p2.at(2) - 15, lw: 0.7, scale: 0.22, col: blue)
  }
  // 右侧硬件节点
  let hw = ((160, 30), (160, 110), (160, 190), (160, 270), (160, 350))
  for h in hw { circ(h.at(0), h.at(1), 17, fill: white, stroke: red, lw: 0.9) }
  txt(200, 30, [RISC], px: 20)
  txt(200, 110, [shared bus], px: 20)
  txt(210, 190, [HWM1], px: 20)
  txt(210, 270, [PTP bus], px: 20)
  txt(210, 350, [HWM2], px: 20)
  // 硬件网络边
  for (a, b) in ((0, 1), (1, 2), (1, 3), (2, 3), (3, 4), (2, 4)) {
    arr(hw.at(a).at(0), hw.at(a).at(1), hw.at(b).at(0), hw.at(b).at(1), lw: 0.8, scale: 0.25, col: red, both: true)
  }
  // 虚线映射
  for t in tasks {
    arr(t.at(1) + 15, t.at(2), 143, 180, lw: 0.6, scale: 0.22, dash: (3pt, 2pt))
  }
})
