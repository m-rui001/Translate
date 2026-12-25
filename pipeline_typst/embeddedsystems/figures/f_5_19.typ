// 图 5.19 功耗色标（200→120 mW 的彩色标尺）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 167 / 819, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(819, 167, wcm: 14)
  bg()
  // 17 段从蓝到红的色带
  let cols = (rgb("#1f3fa0"), rgb("#2b5fc0"), rgb("#3b7fd0"), rgb("#4f9fd8"), rgb("#63b8c8"),
    rgb("#76c8a8"), rgb("#8ad080"), rgb("#a4d860"), rgb("#c0e040"), rgb("#e0e030"),
    rgb("#f4d820"), rgb("#f8c010"), rgb("#f8a000"), rgb("#f48000"), rgb("#e85a00"),
    rgb("#d83800"), rgb("#c01800"))
  for i in range(17) {
    rect(40 + i * 42, 50, 40 + (i + 1) * 42, 108, fill: cols.at(i), stroke: cols.at(i), lw: 0.2)
  }
  txt(400, 140, [Power (mW)], px: 24)
  // 刻度值
  let labs = ("200", "192", "184", "176", "168", "160", "152", "144", "136", "128", "120")
  for i in range(11) {
    let x = 40 + i * (42 * 1.6)
    txt(x, 36, labs.at(i), px: 17)
    ln(x, 194, x, 202, lw: 0.5)
  }
  for i in range(11) {
    let x = 40 + i * 67.2
    ln(x, 44, x, 50, lw: 0.5)
  }
})
