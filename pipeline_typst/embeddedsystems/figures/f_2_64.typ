// 图 2.64 十态抽象：两轮 W/L/H 与 X/0/1/Z（晶体管级行为抽象）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 8cm, height: 8cm * 516 / 197, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(197, 516, wcm: 8)
  bg()
  let c = rgb("#2b4fa8")
  let cxs = 98
  // 状态纵坐标与标签
  let rows = (
    (28, "X", 0), (78, "0", -42), (78, "1", 42),
    (128, "W", 0), (178, "L", -42), (178, "H", 42),
    (240, "W", 0), (290, "L", -42), (290, "H", 42),
    (350, "W", 0), (400, "L", -42), (400, "H", 42),
    (460, "Z", 0),
  )
  for r in rows {
    txt(cxs + r.at(2), r.at(0), r.at(1), px: 16)
  }
  let ar(x1, y1, x2, y2) = arr(x1, y1, x2, y2, col: c, lw: 0.75, scale: 0.28)
  ar(cxs - 8, 40, cxs - 34, 66)
  ar(cxs + 8, 40, cxs + 34, 66)
  ar(cxs - 34, 90, cxs - 8, 116)
  ar(cxs + 34, 90, cxs + 8, 116)
  ar(cxs - 8, 140, cxs - 34, 166)
  ar(cxs + 8, 140, cxs + 34, 166)
  ar(cxs - 34, 190, cxs - 8, 228)
  ar(cxs + 34, 190, cxs + 8, 228)
  ar(cxs - 8, 252, cxs - 34, 278)
  ar(cxs + 8, 252, cxs + 34, 278)
  ar(cxs - 34, 302, cxs - 8, 338)
  ar(cxs + 34, 302, cxs + 8, 338)
  ar(cxs - 8, 362, cxs - 34, 388)
  ar(cxs + 8, 362, cxs + 34, 388)
  ar(cxs - 34, 412, cxs - 8, 448)
  ar(cxs + 34, 412, cxs + 8, 448)
  // 右侧分组括号
  for (ya, yb) in ((68, 92), (116, 142), (168, 192), (228, 252), (278, 302), (338, 362), (388, 412)) {
    pl(((150, ya), (164, ya), (164, yb), (150, yb)), stroke: c, lw: 0.9)
  }
  pl(((150, 68), (164, 68), (164, 192), (150, 192)), stroke: c, lw: 0.9)
})
