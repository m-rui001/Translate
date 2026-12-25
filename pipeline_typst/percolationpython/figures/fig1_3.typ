// 图 1.3：p = 0.45 的 10×10 系统的索引数组（左）与团簇着色图（右）
// 手写 CeTZ；左图逐格给出团簇索引，右图按团簇着色。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 6.61cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 1408
#let H = 642
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

// 索引数组（从上到下为 y = 10 … 1，从左到右为 x = 1 … 10）
#let idxgrid = (
  (0,0,0,0,5,5,5,5,5,0),
  (2,2,2,2,0,0,0,5,0,8),
  (2,0,0,2,0,3,0,0,0,0),
  (2,2,0,0,3,3,3,3,3,3),
  (2,0,3,3,3,0,0,3,0,3),
  (2,0,3,3,0,0,3,3,3,0),
  (0,1,0,3,0,0,3,3,0,0),
  (1,1,1,0,0,0,0,3,3,0),
  (1,1,0,0,0,0,6,0,0,0),
  (1,1,0,0,4,0,0,7,7,0),
)
// 索引 → 灰度（左图）与团簇颜色（右图）
#let gray = (255, 222, 190, 157, 125, 94, 59, 27, 5)
#let colors = (
  black,
  rgb(128, 23, 17),
  rgb(66, 115, 182),
  rgb(224, 48, 35),
  rgb(144, 223, 142),
  rgb(146, 223, 217),
  rgb(243, 126, 33),
  rgb(236, 226, 50),
  rgb(47, 68, 161),
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左图：灰度索引数组 ----
  let lx0 = 57
  let lw = 575
  let ly0 = 16
  let lh = 577
  let s = lw / 10
  let sy = lh / 10
  for j in range(10) {
    for i in range(10) {
      let lab = idxgrid.at(j).at(i)
      draw.rect(P(lx0 + i * s, ly0 + j * sy), P(lx0 + (i + 1) * s, ly0 + (j + 1) * sy),
        fill: luma(gray.at(lab)), stroke: none)
      let tcol = if lab >= 5 { white } else { black }
      draw.content(P(lx0 + (i + 0.5) * s, ly0 + (j + 0.5) * sy),
        text(size: 7.2pt, fill: tcol)[#lab])
    }
  }
  draw.rect(P(lx0, ly0), P(lx0 + lw, ly0 + lh), fill: none, stroke: (thickness: 0.7pt, paint: black))
  // 左图坐标标签
  for k in range(10) {
    draw.content(P(lx0 + (k + 0.5) * s, ly0 + lh + 20), text(size: 7pt)[#(k + 1)])
    draw.line(P(lx0 + (k + 0.5) * s, ly0 + lh), P(lx0 + (k + 0.5) * s, ly0 + lh + 4), stroke: 0.5pt)
    draw.content(P(lx0 - 20, ly0 + (9 - k + 0.5) * sy), text(size: 7pt)[#(k + 1)])
    draw.line(P(lx0, ly0 + (9 - k + 0.5) * sy), P(lx0 - 4, ly0 + (9 - k + 0.5) * sy), stroke: 0.5pt)
  }

  // ---- 右图：团簇着色 ----
  let rx0 = 817
  let rw = 575
  let ry0 = 16
  let rh = 577
  let s2 = rw / 10
  let sy2 = rh / 10
  // 黑色背景代表未被占据的格点
  draw.rect(P(rx0, ry0), P(rx0 + rw, ry0 + rh), fill: black, stroke: none)
  for j in range(10) {
    for i in range(10) {
      let lab = idxgrid.at(j).at(i)
      if lab != 0 {
        draw.rect(P(rx0 + i * s2, ry0 + j * sy2), P(rx0 + (i + 1) * s2, ry0 + (j + 1) * sy2),
          fill: colors.at(lab), stroke: none)
      }
    }
  }
  // 右图坐标标签
  for k in range(10) {
    draw.content(P(rx0 + (k + 0.5) * s2, ry0 + rh + 20), text(size: 7pt)[#(k + 1)])
    draw.line(P(rx0 + (k + 0.5) * s2, ry0 + rh), P(rx0 + (k + 0.5) * s2, ry0 + rh + 4), stroke: 0.5pt)
    draw.content(P(rx0 - 20, ry0 + (9 - k + 0.5) * sy2), text(size: 7pt)[#(k + 1)])
    draw.line(P(rx0, ry0 + (9 - k + 0.5) * sy2), P(rx0 - 4, ry0 + (9 - k + 0.5) * sy2), stroke: 0.5pt)
  }
})
