// =====================================================================
// 图 13.4 —— 五种执行平台的针对调整相似度矩阵
// 原图：figures/13.4.png（751×631）
// 行：Niagara2, Nehalem, Barcelona, Clovertown, BG/P；
// 列：原生, BG/P, Clovertown, Barcelona, Nehalem, Niagara2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 751
#let H = 631
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, rtxt, txt, bg, st) = (K.P, K.L, K.line, K.rect, K.rtxt, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let rows = ("Niagara2", "Nehalem", "Barcelona", "Clovertown", "BG/P")
  let cols = ("原生", "BG/P", "Clovertown", "Barcelona", "Nehalem", "Niagara2")
  let vals = (
    (0.55, 0.04, 0.05, 0.05, 0.23, 1),
    (0.28, 0.17, 0.37, 0.43, 1, 0.61),
    (0.25, 0.24, 0.75, 1, 0.74, 0.65),
    (0.52, 0.28, 1, 0.97, 0.85, 0.79),
    (0.35, 1, 0.4, 0.54, 0.78, 0.55),
  )
  // 色阶：绿(0) -> 黄 -> 橙/红 -> 紫 -> 蓝 -> 青(1)
  let cellcol(v) = {
    if v < 0.1 { rgb("#70b030") } else if v < 0.3 { rgb("#b0c040") } else if v < 0.55 { rgb("#e0b080") } else if v < 0.65 { rgb("#d89090") } else if v < 0.72 { rgb("#c070c0") } else if v < 0.82 { rgb("#a080c8") } else if v < 0.9 { rgb("#8090d8") } else if v < 0.99 { rgb("#60a8c8") } else { rgb("#40c090") }
  }
  let x0 = 210
  let y0 = 64
  let cw = 72
  let ch = 82
  for i in range(5) {
    txt(x0 - 24, y0 + i * ch + ch / 2, rows.at(i), px: 31, anchor: "east")
    for j in range(6) {
      let v = vals.at(i).at(j)
      rect(x0 + j * cw, y0 + i * ch, x0 + (j + 1) * cw, y0 + (i + 1) * ch, fill: cellcol(v), c: ink, w: 2.6)
      txt(x0 + j * cw + cw / 2, y0 + i * ch + ch / 2, str(v), px: 29)
    }
  }
  for j in range(6) {
    rtxt(x0 + j * cw + cw / 2, y0 + 5 * ch + 64, 90deg, cols.at(j), px: 28)
  }
  rtxt(42, (y0 + y0 + 5 * ch) / 2, 90deg, [执行于], px: 36)
  txt((x0 + x0 + 6 * cw) / 2, 610, [针对调整], px: 36)
})
