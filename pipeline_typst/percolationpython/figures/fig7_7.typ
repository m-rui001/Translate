// 图 7.7：2×2 格点渗流系统的可能构型及其按 7 个类别的分组
// 上排 16 种 2×2 构型 c = 1…16，中排为类别 k 与重数 g(k)，下排为重整化后的单个格点。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 3.89cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let W = 1371
#let H = 368
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

// 16 种构型的占据格点（按画面行序：上、下；列序：左、右）
#let confs = (
  ((1,1),(1,1)), ((1,1),(1,0)), ((1,0),(1,1)), ((0,1),(1,1)),
  ((1,1),(0,1)), ((1,1),(0,0)), ((0,0),(1,1)), ((1,0),(1,0)),
  ((0,1),(0,1)), ((1,0),(0,1)), ((0,1),(1,0)), ((0,0),(0,1)),
  ((0,1),(0,0)), ((1,0),(0,0)), ((0,0),(1,0)), ((0,0),(0,0)),
)
// 每个类别的括号区间 (x0, x1)（像素）
#let brackets = ((13, 86), (97, 421), (435, 591), (605, 760), (774, 930), (944, 1270), (1284, 1356),)
// 类别 k 与重数 g(k) 的文字中心横坐标
#let kx = (49, 253, 520, 689, 853, 1116, 1325,)
#let gx = (47, 251, 521, 688, 851, 1114, 1322,)
#let gval = (1, 4, 4, 2, 2, 4, 1,)
// 下排输出格点是否占据（黑）/空（白）
#let outfill = (true, true, true, false, false, false, false,)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let y0 = 12
  let bs = 73
  // ---- 上排：16 个 2×2 构型 ----
  for n in range(16) {
    let x0 = 12 + 84.8 * n
    let pat = confs.at(n)
    for j in range(2) {
      for i in range(2) {
        let fill = if pat.at(j).at(i) == 1 { black } else { white }
        draw.rect(P(x0 + i * bs / 2, y0 + j * bs / 2),
          P(x0 + (i + 1) * bs / 2, y0 + (j + 1) * bs / 2),
          fill: fill, stroke: (paint: black, thickness: 0.7pt))
      }
    }
    draw.content(P(x0 + bs / 2, 128), text(size: 9pt, style: "italic")[c=#(n + 1)])
  }

  // ---- 类别括号 ----
  for (bx0, bx1) in brackets {
    draw.line(P(bx0, 146), P(bx1, 146), stroke: (thickness: 0.7pt, paint: black))
    draw.line(P(bx0, 146), P(bx0, 136), stroke: (thickness: 0.7pt, paint: black))
    draw.line(P(bx1, 146), P(bx1, 136), stroke: (thickness: 0.7pt, paint: black))
  }
  // ---- 类别文字 k、g(k)、箭头与输出格点 ----
  for k in range(7) {
    draw.content(P(kx.at(k), 172), text(size: 9pt, style: "italic")[k=#(k + 1)])
    draw.content(P(gx.at(k), 205), text(size: 9pt, style: "italic")[g(#(k + 1))=#gval.at(k)])
    let ax = (brackets.at(k).at(0) + brackets.at(k).at(1)) / 2
    draw.line(P(ax, 228), P(ax, 268), stroke: (thickness: 0.7pt, paint: black), mark: (end: "stealth"))
    let fill = if outfill.at(k) { black } else { white }
    draw.rect(P(ax - 36, 284), P(ax + 36, 356), fill: fill, stroke: (paint: black, thickness: 0.7pt))
  }
})
