// 图 14.1 常见矿床类型、岩石与流体的 δ65Cu 范围
#import "iso_lib.typ": *
#set page(width: 12cm, height: 12cm * 1040 / 1053, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1053
#let H = 1040
#let u = 12cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 40; let y0 = 15; let w = 990; let h = 850
  frame(u, x0, y0, w, h, sw: 1.4pt)
  let fx(v) = x0 + (v + 12) / 24 * w
  // 0 附近绿带
  rc(u, fx(-0.3), y0, fx(0.3) - fx(-0.3), h, fill: rgb("#e8f0b8"), stroke: none)
  ln(u, fx(0), y0, fx(0), y0 + h, w: 1pt, dash: "dotted")
  for v in range(-12, 13, step: 2) { ln(u, fx(v), y0 + h, fx(v), y0 + h - 10, w: 1.1pt) }
  for v in (-12, -6, 0, 6, 12) { txt(u, fx(v), y0 + h + 28, str(v), size: 9.5pt) }
  txt(u, x0 + w/2, y0 + h + 68, [$δ^(65)"Cu"$ (‰)], size: 10.5pt)
  // 横条（左侧或右侧文字）
  let bar(y, a, b, name, side) = {
    rc(u, fx(a), y - 8, fx(b) - fx(a), 16, fill: black, stroke: none)
    if side == "l" { txt(u, fx(a) - 12, y, name, size: 9pt, anchor: "east") }
    else if side == "r" { txt(u, fx(b) + 12, y, name, size: 9pt, anchor: "west") }
  }
  bar(y0 + 45, -1.6, 1.2, [深生], "l")
  bar(y0 + 105, -0.2, 6.5, [表生], "l")
  bar(y0 + 165, -9.5, -0.2, [淋滤帽], "r")
  bar(y0 + 240, -6.5, 2.4, [高硫化型浅成低温热液矿床], "r")
  bar(y0 + 310, -2.0, 2.8, [夕卡岩矿床], "r")
  bar(y0 + 380, -6.6, 11.6, [], "r")
  lines(u, fx(-6.7), y0 + 368, ([海底热液], [矿床]), size: 9pt, lh: 28, anchor: "east")
  bar(y0 + 460, -0.9, 0.2, [VMS 矿床], "r")
  bar(y0 + 520, -4.9, 1.1, [SSC 矿床], "r")
  bar(y0 + 580, -3.0, 2.3, [Cu-Ni-PGE 矿床], "r")
  bar(y0 + 640, -3.0, 0.1, [脉型矿床], "r")
  bar(y0 + 695, 0.1, 0.9, [洋壳原生铜], "r")
  bar(y0 + 755, -6.7, 11.6, [岩石], "l")
  bar(y0 + 815, -4.0, 4.4, [流体], "l")
  // 斑岩矿床括号
  ln(u, fx(7.1), y0 + 35, fx(7.5), y0 + 35, w: 1.3pt, c: rgb("#606060"))
  ln(u, fx(7.5), y0 + 35, fx(7.5), y0 + 160, w: 1.3pt, c: rgb("#606060"))
  ln(u, fx(7.5), y0 + 160, fx(7.1), y0 + 160, w: 1.3pt, c: rgb("#606060"))
  txt(u, fx(7.7), y0 + 98, [斑岩矿床], size: 9pt, anchor: "west")
  // 红色标注
  txt(u, fx(11.8), y0 + h + 66, [$0.06 ± 0.20$ (2SD; BSE)], size: 9pt, c: rgb("#c03020"), anchor: "east")
})
