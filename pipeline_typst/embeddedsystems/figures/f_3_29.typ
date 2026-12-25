// 图 3.29 三条并行流水线（整数、MAC、浮点）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 188 / 1032, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1032, 188, wcm: 14)
  bg()
  let yl = rgb("#fdf3c8")
  let bl = rgb("#dbe8f7")
  // 顶部：三组流水级的水平轴
  ln(80, 18, 420, 18, lw: 0.9)
  ln(80, 18, 80, 42, lw: 0.8)
  ln(300, 18, 300, 42, lw: 0.8)
  txt(112, 32, [Ex1], px: 19)
  txt(260, 32, [Ex2], px: 19)
  txt(360, 10, [Integer pipe], px: 19)
  // 整数流水线 F1-F5
  for i in range(5) {
    let x = 60 + i * 70
    box(x, 48, x + 52, 86, [F#(i + 1)], px: 18, fill: yl)
    if i < 4 { arr(x + 52, 67, x + 69, 67, lw: 0.7, scale: 0.25) }
  }
  arr(408, 67, 470, 67, lw: 0.8, scale: 0.3)
  // MAC 流水线
  txt(700, 32, [MAC pipe], px: 19)
  let xs = (500, 560, 620)
  for (i, x) in xs.enumerate() {
    box(x, 20, x + 48, 54, [M#(i + 1)], px: 18, fill: bl)
  }
  txt(740, 32, [WB], px: 19)
  arr(676, 37, 720, 37, lw: 0.8, scale: 0.3)
  // 浮点流水线（定长）
  for i in range(5) {
    let x = 700 + i * 65
    box(x, 122, x + 50, 160, [F#(i + 1)], px: 18, fill: rgb("#e8d8f0"))
    if i < 4 { arr(x + 50, 141, x + 64, 141, lw: 0.7, scale: 0.25) }
  }
  txt(846, 104, [Floating pipe], px: 19)
  txt(846, 122, [(fixed length)], px: 17)
  arr(1022, 141, 1028, 141, lw: 0.8, scale: 0.25)
  txt(990, 174, [F5?], px: 15)
})
