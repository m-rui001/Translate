// 图 7.3：8×8 格点晶格上单步重整化（b = 2）的示意图
// 左图为原始格点及团簇；右图为重整化后的 4×4 格点。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 5.44cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let W = 989
#let H = 448
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)

// 调色板：白、蓝、红、绿、青、黄、紫、粉
#let pal = (
  white,
  rgb("#3045a0"),
  rgb("#df3224"),
  rgb("#60c64b"),
  rgb("#92dfd8"),
  rgb("#ebe132"),
  rgb("#aa1d9f"),
  rgb("#fca1a1"),
)
// 左图 8×8 格点颜色索引
#let left = (
  (1,1,1,1,0,2,2,2),
  (1,0,1,0,2,2,0,0),
  (0,0,0,0,0,2,2,0),
  (0,3,3,0,0,0,0,0),
  (3,3,0,4,4,0,0,0),
  (0,3,0,0,0,0,5,5),
  (0,0,6,0,5,5,5,0),
  (0,0,0,0,0,0,0,0),
)
// 右图 4×4 重定格点颜色索引
#let right = (
  (1,1,1,1),
  (0,0,0,0),
  (3,0,0,5),
  (0,0,7,0),
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左图 8×8 ----
  let lx0 = 78
  let ly0 = 12
  let lc = 53
  for j in range(8) {
    for i in range(8) {
      draw.rect(P(lx0 + i * lc, ly0 + j * lc), P(lx0 + (i + 1) * lc, ly0 + (j + 1) * lc),
        fill: pal.at(left.at(j).at(i)), stroke: (paint: black, thickness: 0.8pt))
    }
  }
  // 左侧重标度因子 b 的标注
  draw.content(P(22, 382), text(size: 13pt, weight: "bold")[b])
  draw.line(P(52, 332), P(52, 436), stroke: (thickness: 0.8pt, paint: black),
    mark: (start: "stealth", end: "stealth"))

  // ---- 右图 4×4 ----
  let rx0 = 555
  let ry0 = 12
  let rc = 106
  for j in range(4) {
    for i in range(4) {
      draw.rect(P(rx0 + i * rc, ry0 + j * rc), P(rx0 + (i + 1) * rc, ry0 + (j + 1) * rc),
        fill: pal.at(right.at(j).at(i)), stroke: (paint: black, thickness: 0.8pt))
    }
  }
})
