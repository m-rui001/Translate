// 图 1.7：二维 L = 2 格点渗流的 16 种构型及其按类别 k 的分组
// 每个小方块为 2×2 格点；黑色表示被占据。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 11.49cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let W = 1061
#let H = 1016
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)

// 16 种构型的占据格点（行序：上、下；列序：左、右）
#let confs = (
  ((0,0),(0,0)), // c=1
  ((1,0),(0,0)), // c=2
  ((0,1),(0,0)), // c=3
  ((0,0),(0,1)), // c=4
  ((0,0),(1,0)), // c=5
  ((1,1),(0,0)), // c=6
  ((0,1),(0,1)), // c=7
  ((0,0),(1,1)), // c=8
  ((1,0),(1,0)), // c=9
  ((1,0),(0,1)), // c=10
  ((0,1),(1,0)), // c=11
  ((0,1),(1,1)), // c=12
  ((1,0),(1,1)), // c=13
  ((1,1),(1,0)), // c=14
  ((1,1),(0,1)), // c=15
  ((1,1),(1,1)), // c=16
)
// 按类别 k = 1…6 分组的构型
#let groups = (
  (1,),
  (2, 4, 5, 3),
  (6, 8, 7, 9),
  (10, 11),
  (12, 14, 15, 13),
  (16,),
)

// 绘制一个 2×2 小格阵：左上角 (x, y)，边长 size
#let cellblock(x, y, size, pat) = {
  for j in range(2) {
    for i in range(2) {
      let fill = if pat.at(j).at(i) == 1 { black } else { white }
      draw.rect(P(x + i * size / 2, y + j * size / 2),
        P(x + (i + 1) * size / 2, y + (j + 1) * size / 2),
        fill: fill, stroke: (paint: black, thickness: 0.7pt))
    }
  }
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 上排两行：c = 1 … 16 ----
  let topx = (12, 147, 282, 417, 552, 688, 823, 958)
  let topy = (13, 218)
  let bs = 91
  for n in range(16) {
    let r = calc.floor(n / 8)
    let c = calc.rem(n, 8)
    let x = topx.at(c)
    let y = topy.at(r)
    cellblock(x, y, bs, confs.at(n))
    draw.content(P(x + bs / 2, y + bs + 46), text(size: 12pt)[$c = #(n + 1)$])
  }

  // 分隔横线
  draw.line(P(13, 418), P(1047, 418), stroke: (thickness: 0.7pt, paint: black))

  // ---- 下排：按类别 k 分组 ----
  let kx = (12, 201, 391, 580, 769, 958)
  let ky = 575
  let gs = (1, 4, 4, 2, 4, 1)
  for k in range(6) {
    let x = kx.at(k)
    draw.content(P(x + bs / 2, 520), text(size: 12pt)[$k = #(k + 1)$])
    draw.content(P(x + bs / 2, 557), text(size: 12pt)[$g_(#(k + 1)) = #(gs.at(k))$])
    let items = groups.at(k)
    for (idx, cidx) in items.enumerate() {
      cellblock(x, ky + idx * 113, bs, confs.at(cidx - 1))
    }
  }
})
