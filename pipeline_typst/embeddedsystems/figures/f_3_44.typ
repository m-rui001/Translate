// 图 3.44 工作集大小对不同 NPAD 的性能影响（四条曲线）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 609 / 846, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(846, 609, wcm: 14)
  bg()
  // 网格与坐标轴
  let x0 = 70
  let x1 = 760
  let y0 = 510
  let y1 = 40
  arr(x0, y0, x1, y0, lw: 0.9, scale: 0.35)
  arr(x0, y0, x0, y1, lw: 0.9, scale: 0.35)
  for i in range(9) {
    let y = y0 - i * 50
    ln(x0, y, x1, y, stroke: rgb("#d0d0d0"), lw: 0.6)
    txt(50, y, str(i * 50), px: 16)
  }
  for i in range(7) {
    let x = x0 + i * 115
    ln(x, y0, x, y0 + 8, lw: 0.7)
    txt(x, y0 + 24, "$2^#(10 + 3*i)$", px: 16)
  }
  txt(400, 570, [Working Set Size (Bytes)], px: 21)
  // 四条阶梯/曲线
  let c31 = rgb("#8c4a00")
  let c15 = rgb("#2ca02c")
  let c7 = rgb("#2b6fa8")
  let c0 = rgb("#d4a017")
  // NPAD=0 基准低平线
  pl(((70, 480), (430, 474), (520, 440), (600, 448), (680, 438), (760, 436)), stroke: c0, lw: 1.1)
  // NPAD=7 中低
  pl(((70, 456), (300, 452), (380, 436), (470, 300), (540, 280), (620, 286), (700, 282), (760, 286)), stroke: c7, lw: 1.1)
  // NPAD=15
  pl(((70, 432), (300, 426), (380, 418), (470, 180), (540, 160), (620, 166), (700, 160), (760, 162)), stroke: c15, lw: 1.1)
  // NPAD=31
  pl(((70, 404), (300, 398), (380, 388), (470, 62), (540, 44), (620, 48), (700, 42), (760, 44)), stroke: c31, lw: 1.1)
  // 标签
  txt(790, 44, [NPAD=31], px: 18, anchor: "west")
  txt(790, 160, [NPAD=15], px: 18, anchor: "west")
  txt(790, 282, [NPAD=7], px: 18, anchor: "west")
  txt(790, 436, [NPAD=0], px: 18, anchor: "west")
})
