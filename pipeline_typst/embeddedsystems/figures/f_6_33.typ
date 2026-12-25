// 图 6.33 硬件映射网络：RISC、HWM1/HWM2 与共享/PTP 总线
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 179 / 314, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(314, 179, wcm: 12)
  bg()
  let c = rgb("#d62728")
  // 节点位置
  let n = (
    (20, "RISC", 80, 34), (40, "HWM1", 230, 34),
    (60, "shared", 130, 100), (64, "bus", 130, 135),
    (88, "PTP bus", 240, 112), (120, "HWM2", 90, 152),
  )
  for i in range(6) {
    circ(n.at(i).at(2), n.at(i).at(3), 17, fill: white, stroke: c, lw: 0.9)
  }
  txt(18, 34, [RISC], px: 21)
  txt(250, 34, [HWM1], px: 21)
  txt(40, 118, [shared], px: 20)
  txt(66, 151, [bus], px: 19)
  txt(250, 98, [PTP bus], px: 19)
  txt(22, 156, [HWM2], px: 21)
  // 边（红色）
  let edges = ((4, 1), (5, 2), (3, 4), (4, 5), (6, 5), (4, 2), (5, 3), (1, 4), (1, 5))
  for e in edges {
    let a = n.at(e.at(0) - 1)
    let b = n.at(e.at(1) - 1)
    arr(a.at(2), a.at(3), b.at(2), b.at(3), lw: 0.8, scale: 0.25, col: c)
  }
})
