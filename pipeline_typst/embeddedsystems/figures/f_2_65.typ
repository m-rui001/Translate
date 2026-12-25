// 图 2.65 通信与计算的时间抽象二维分类（A–F）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 394 / 885, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(885, 394, wcm: 14)
  bg()
  // 坐标轴
  arr(220, 335, 820, 335, lw: 1.0, scale: 0.35)
  arr(220, 335, 220, 20, lw: 1.0, scale: 0.35)
  txt(825, 358, [Computation], px: 23, anchor: "east")
  txt(18, 26, [Communication], px: 23, anchor: "west")
  // 纵轴标签与刻度
  txt(205, 88, [Cycle-timed], px: 22, anchor: "east")
  txt(205, 190, [Approximate-], px: 22, anchor: "east")
  txt(205, 215, [timed], px: 22, anchor: "east")
  txt(205, 290, [Untimed], px: 22, anchor: "east")
  for y in (100, 200, 300) {
    ln(212, y - 12, 228, y + 12, lw: 0.9)
    ln(212, y + 12, 228, y - 12, lw: 0.9)
  }
  // 横轴标签
  txt(240, 368, [Untimed], px: 22)
  txt(440, 368, [Approximate-], px: 22)
  txt(440, 394, [timed], px: 22)
  txt(640, 368, [Cycle-timed], px: 22)
  txt(760, 300, [Computation], px: 23)
  // 节点
  let nodes = ((250, 300, "A"), (445, 300, "B"), (455, 200, "C"), (455, 100, "D"), (620, 100, "F"), (625, 200, "E"))
  for n in nodes {
    circ(n.at(0), n.at(1), 24, fill: white, lw: 0.9)
    txt(n.at(0), n.at(1), n.at(2), px: 22)
  }
  // 水平/竖直辅助虚线
  ln(250, 100, 800, 100, lw: 0.7, dash: (7pt, 5pt))
  ln(250, 200, 800, 200, lw: 0.7, dash: (7pt, 5pt))
  ln(630, 200, 630, 325, lw: 0.7, dash: (7pt, 5pt))
  // 实线转移
  arr(274, 300, 421, 300, lw: 0.9, scale: 0.3)
  arr(455, 276, 455, 124, lw: 0.9, scale: 0.3)
  arr(479, 200, 601, 200, lw: 0.9, scale: 0.3)
  arr(479, 100, 596, 100, lw: 0.9, scale: 0.3)
  arr(479, 184, 596, 114, lw: 0.9, scale: 0.3)
  arr(274, 284, 431, 216, lw: 0.9, scale: 0.3)
  arr(625, 176, 625, 124, lw: 0.9, scale: 0.3)
})
