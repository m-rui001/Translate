// 图 10.16：四层前馈网络（a 无 dropout；b 带 dropout）
#import "../fig_common.typ": *
#let W = 1381
#let H = 1960
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cols = (3, 4, 5, 4, 1)
  let x0 = 130
  let dx = 270
  let y0 = 330
  let dy = 95
  // ===== (a) 无 dropout =====
  rect(P, 20, 10, 1360, 940, fill: white, stroke: black, w: 1.4pt)
  draw-net(P, u, x0, y0, cols, dx: dx, dy: dy, r: 22, w: 0.8pt)
  draw.content(P(690, 990), text(font: sans-font, size: 20pt, "(a)"), anchor: "center", padding: 0pt)
  draw.content(P(690, 50), text(font: sans-font, size: 22pt, weight: "bold", "输入层"), anchor: "center", padding: 0pt)
  draw.content(P(690, 90), text(font: sans-font, size: 18pt, "3 个神经元"), anchor: "center", padding: 0pt)
  // ===== (b) 带 dropout =====
  rect(P, 20, 1030, 1360, 1950, fill: white, stroke: black, w: 1.4pt)
  let hide = ((0, 0), (1, 0), (1, 2), (1, 3), (2, 1), (2, 2), (2, 4), (3, 0), (3, 2), (3, 3))
  draw-net(P, u, x0, y0 + 1020, cols, dx: dx, dy: dy, r: 22, w: 0.8pt, hide: hide)
  // 被丢弃节点用灰色细线圆圈标出
  for (li, k) in hide {
    let n = cols.at(li)
    let px = x0 + li * dx
    let py = y0 + 1020 + (k - (n - 1) / 2) * dy
    draw.circle(P(px, py), radius: 22 * u, fill: rgb("#eeeeee"), stroke: rgb("#aaaaaa"), w: 0.8pt)
  }
  draw.content(P(690, 2010), text(font: sans-font, size: 20pt, "(b)"), anchor: "center", padding: 0pt)
})
