// 图 2.4：一维格点链上两格点 a、b 间距离 r 的示意图
// 灰色格点表示被占据，白色表示空；L 为系统总长度。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 2.37cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let W = 1405
#let H = 230
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

// 16 个格点的占据状态（1 = 灰/占据，0 = 白/空）
#let cells = (1,0,0,1,0,1,1,1,1,1,1,1,0,0,1,0)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 格点链：x = 12 … 1392，y = 72 … 159
  let x0 = 12
  let cw = 86.25
  let y0 = 72
  let ch = 87
  for i in range(16) {
    let fill = if cells.at(i) == 1 { luma(174) } else { white }
    draw.rect(P(x0 + i * cw, y0), P(x0 + (i + 1) * cw, y0 + ch),
      fill: fill, stroke: (paint: black, thickness: 0.8pt))
  }
  // 格点 a（第 6 格）与 b（第 12 格）标记
  draw.content(P(x0 + 5.5 * cw, y0 + ch / 2), text(size: 13pt)[$a$])
  draw.content(P(x0 + 11.5 * cw, y0 + ch / 2), text(size: 13pt)[$b$])

  // 上方距离 r 的双向箭头：从 a 所在格右边界到 b 所在格左边界
  let rl = 530
  let rr = 960
  let ry = 26
  draw.line(P(rl, ry), P(rr, ry), stroke: (thickness: 0.8pt, paint: black),
    mark: (start: "stealth", end: "stealth"))
  draw.content(P((rl + rr) / 2, ry - 2), text(size: 12pt)[$r$])

  // 下方系统长度 L 的双向箭头
  let ly = 201
  draw.line(P(15, ly), P(1390, ly), stroke: (thickness: 0.8pt, paint: black),
    mark: (start: "stealth", end: "stealth"))
  draw.content(P(707, ly - 2), text(size: 12pt)[$L$])
})
