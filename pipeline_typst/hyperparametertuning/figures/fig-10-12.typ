// 图 10.12：x6 与 x11 的热图（y 着色）+ 右侧色标
#set page(width: 14cm, height: 14cm * 653 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 653
#let u = 14cm / W

// 单元格颜色：7 行（自上而下 x11=7..1）× 4 列（x6 分段）
#let cellcols = (
  ("#1AAD17", "#2DB41A", "#E4E124", "#ECB177"),
  ("#10A815", "#1AAD17", "#C4DA20", "#F4F4F4"),
  ("#1AAD17", "#1AAD17", "#E6D418", "#EEB48E"),
  ("#10A815", "#10A815", "#C4DA20", "#EAB25F"),
  ("#10A815", "#1AAD17", "#E4E124", "#ECB177"),
  ("#10A815", "#59BD1D", "#E6D418", "#ECB177"),
  ("#10A815", "#10A815", "#C4DA20", "#ECB177"),
)
#let rowy = ((39, 79), (79, 158), (158, 238), (238, 318), (318, 398), (398, 478), (478, 518))
#let colx = ((132, 476), (476, 699), (699, 930), (930, 1041))

// 红点位置（x6, x11）
#let dots = (
  (4, 7), (6, 7), (4, 6), (5, 6), (6, 6), (7, 6), (4, 5), (5, 5), (6, 5),
  (4, 4), (5, 4), (6, 4), (7, 4), (4, 3), (5, 3), (6, 3), (4, 2), (5, 2), (6, 2), (7, 2), (4, 1),
)
#let X6(v) = 129 + (v - 3) / 4 * (1044 - 129)
#let X11(v) = 518 - (v - 1) / 6 * (518 - 39)

// 色标颜色（按数值 y 的近似渐变）
#let ramp(y) = {
  if y < 5 { rgb("#0E9611") }
  else if y < 8 { rgb("#1AAD17") }
  else if y < 11 { rgb("#5CBD1C") }
  else if y < 13.5 { rgb("#A8D020") }
  else if y < 16 { rgb("#DCE022") }
  else if y < 17.5 { rgb("#E6D418") }
  else if y < 18.5 { rgb("#ECB177") }
  else if y < 20 { rgb("#EEB48E") }
  else if y < 20.5 { rgb("#EBD9D0") }
  else { rgb("#F4F4F4") }
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 热图单元格
  for r in range(0, 7) {
    for c in range(0, 4) {
      let (y0, y1) = rowy.at(r)
      let (x0, x1) = colx.at(c)
      rect(u, x0, y0, x1, y1, fill: rgb(cellcols.at(r).at(c)), color: none)
    }
  }
  // 红色散点
  for (a, b) in dots { circ(u, X6(a), X11(b), 4.0, fill: rgb("#E4341E"), color: none) }
  // 面板边框
  rect(u, 132, 39, 1041, 518, fill: none, color: ink, thick: 1.2pt)

  // 坐标轴刻度
  for (v, x) in ((3, 130), (4, 357.5), (5, 586), (6, 815), (7, 1041)) {
    seg(u, x, 518, x, 527, color: ink, thick: 1.1pt)
    lbl(u, x, 548, v, size: 10pt)
  }
  for (v, y) in ((7, 41), (6, 118), (5, 198), (4, 278), (3, 358), (2, 438), (1, 515)) {
    seg(u, 132, y, 123, y, color: ink, thick: 1.1pt)
    lbl(u, 105, y + 1, v, size: 10pt)
  }
  lbl(u, 68, 290, [x11], size: 11pt, rot: -90deg)
  lbl(u, 590, 600, [x6], size: 11pt)

  // 色标
  for k in range(0, 42) {
    let y0 = 39 + k * (479 / 42)
    let y1 = 39 + (k + 1) * (479 / 42)
    let v = k / 42 * 21
    rect(u, 1068, y0, 1142, y1, fill: ramp(v), color: none)
  }
  for k in range(0, 21) {
    let yy = 39 + k * (479 / 20)
    seg(u, 1068, yy, 1142, yy, color: ink, thick: 0.9pt)
  }
  rect(u, 1068, 39, 1142, 518, fill: none, color: ink, thick: 1.2pt)
  lbl(u, 1105, 16, [y], size: 11pt)
  for (v, yy) in ((20, 62), (15, 182), (10, 302), (5, 422)) {
    seg(u, 1142, yy, 1152, yy, color: ink, thick: 1.1pt)
    lbl(u, 1161, yy + 1, v, size: 10pt, anchor: "west")
  }
})
