// 图 2.20 阶段交替时序（Status / Step，三个 3 phases）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 126 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 126, wcm: 14)
  bg()
  let xs = (45, 162, 280, 398, 516, 634)
  let labs = ("Status", "Step", "Status", "Step", "Status", "Step")
  for i in range(6) {
    circ(xs.at(i), 55, 8, fill: white, lw: 0.9)
    txt(xs.at(i), 20, labs.at(i), px: 16)
  }
  // 交替方向箭头：Status -> Step（下）、Step -> Status（上）
  for i in range(5) {
    if calc.rem(i, 2) == 0 {
      arr(xs.at(i) + 8, 55, xs.at(i + 1) - 8, 55, lw: 0.8, scale: 0.35)
    } else {
      arr(xs.at(i + 1) - 8, 55, xs.at(i) + 8, 55, lw: 0.8, scale: 0.35)
    }
  }
  // 三组 3 phases 标注
  for c in (104, 340, 576) {
    txt(c, 92, [3 phases], px: 16)
  }
})
