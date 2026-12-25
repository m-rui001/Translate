// 图 6.37 MOSES → EXPO → SPEA2 的设计空间探索流程
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 216 / 802, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(802, 216, wcm: 14)
  bg()
  let green = rgb("#d5e8d4")
  let blue = rgb("#dbe8f7")
  let pink = rgb("#f8c8c8")
  // 三个模块
  box(10, 44, 130, 136, [MOSES], px: 24, fill: green)
  box(250, 44, 380, 136, [EXPO], px: 24, fill: green)
  box(670, 44, 790, 136, [SPEA2], px: 24, fill: pink)
  txt(240, 26, [task graph,], px: 17)
  txt(240, 46, [use cases,], px: 17)
  txt(240, 66, [flows &], px: 17)
  txt(240, 86, [resources], px: 17)
  txt(540, 100, [exploration], px: 17)
  txt(540, 122, [cycle], px: 17)
  txt(430, 26, [system architecture], px: 17)
  txt(430, 46, [performance values], px: 17)
  txt(470, 208, [selection of], px: 17)
  txt(470, 228, ["good" architectures], px: 17)
  // 双向箭头：MOSES <-> EXPO
  arr(132, 90, 248, 90, lw: 0.9, scale: 0.35, both: true)
  // EXPO <-> SPEA2 两条弯曲双向箭头
  curve(((382, 70), (470, 40), (600, 40), (668, 74)), lw: 0.9)
  arr(666, 72, 670, 76, lw: 0.9, scale: 0.3)
  curve(((668, 112), (580, 146), (460, 146), (382, 112)), lw: 0.9)
  arr(384, 110, 380, 108, lw: 0.9, scale: 0.3)
  txt(540, 34, [exploration cycle], px: 17)
  txt(540, 160, [performance values], px: 17)
  arr(734, 150, 734, 174, lw: 0.9, scale: 0.3)
  txt(700, 180, [selection of "good" architectures], px: 16)
})
