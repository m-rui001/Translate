// 图 3.28 超标量/超长指令流水线结构（取指、译码、保留站与执行簇）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 581 / 899, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(899, 581, wcm: 12)
  bg()
  let bl = rgb("#dbe8f7")
  let yl = rgb("#fdf3c8")
  // 顶部取指/译码/保留/执行
  for (x, lab, col) in (
    (50, "F1", bl), (120, "F2", bl), (190, "F3", bl), (260, "F4", bl), (330, "F5", bl),
    (410, "D1", bl), (470, "D2", bl), (530, "D3", bl),
    (600, "R1", white), (660, "R2", white),
    (730, "P1", white), (800, "P2", white),
  ) {
    rect(x, 30, x + 48, 70, fill: col, stroke: ink, lw: 0.8)
    txt(x + 24, 50, lab, px: 20)
  }
  // 下方集群
  rect(20, 120, 875, 560, fill: yl, stroke: ink, lw: 0.8)
  let rows = (
    (210, "Single Cluster 0 pipe", "WB"),
    (280, "Single Cluster 1 pipe", "WB"),
    (360, "MAC pipe", "WB"),
    (440, "Complex Cluster pipe\n(variable length)", "WB"),
    (520, "Complex Cluster 0 pipe", "WB"),
  )
  for r in rows {
    rect(50, r.at(0) - 24, 120, r.at(0) + 20, fill: white, stroke: ink, lw: 0.7)
    txt(85, r.at(0), [I1  E1], px: 17)
    txt(260, r.at(0), r.at(1), px: 20)
    pl(((120, r.at(0)), (700, r.at(0))), lw: 0.8)
    arr(698, r.at(0), 742, r.at(0), lw: 0.8, scale: 0.3)
    rect(745, r.at(0) - 20, 795, r.at(0) + 20, fill: white, stroke: ink, lw: 0.7)
    txt(770, r.at(0), r.at(2), px: 18)
  }
  // 最下方长执行序列
  let cs = ("I1", "E1", "E2", "E3", "E4", "E5", "E6", "E7", "E8", "E9", "E10")
  for i in range(cs.len()) {
    let x = 50 + i * 62
    rect(x, 530, x + 50, 560, fill: white, stroke: ink, lw: 0.7)
    txt(x + 25, 545, cs.at(i), px: 16)
  }
  arr(738, 545, 745, 545, lw: 0.8, scale: 0.3)
  rect(745, 525, 795, 565, fill: white, stroke: ink, lw: 0.7)
  txt(770, 545, [WB], px: 18)
  txt(60, 490, [Complex Cluster pipe], px: 17)
  txt(210, 508, [(variable length)], px: 17)
})
