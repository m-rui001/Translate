// 图 7.10：二维正方形晶格上键渗流重整化方案示意图
// (a) 细网格到粗网格的 2×2 分组；(b) 8 键到 2 键的映射；(c) 水平渗流下的 2 键到 1 键简化；
// (d) 13 类键构型（实线=存在，点线=不存在）。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 4.69cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let W = 1371
#let H = 444
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

// 细网格的竖线与横线（5×5 个格子）
#let fx = (56, 107, 158, 208, 259, 310)
#let fy = (19, 70, 120, 171, 222, 272)
// 粗网格（3 列 × 2 行）
#let cx = (385, 486, 587, 695)
#let cy = (19, 120, 221)
// 四个 2×2 虚线分组框
#let boxes = ((50, 12, 252, 114), (50, 114, 252, 215))

// (d) 中 13 类构型的线段状态：[上左, 上右, 下左, 下右, 竖线]，1=实线，0=点线
#let classes = (
  (1,1,1,1,1), // k=1
  (1,1,1,1,0), // k=2
  (1,1,1,0,1), // k=3
  (1,1,0,0,1), // k=4
  (1,0,0,1,1), // k=5
  (1,0,1,0,1), // k=6
  (1,1,1,0,0), // k=7
  (0,0,1,1,0), // k=8
  (1,0,0,0,1), // k=9
  (0,1,1,0,0), // k=10
  (1,0,1,0,0), // k=11
  (0,0,1,0,0), // k=12
  (0,0,0,0,0), // k=13
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let thin = (thickness: 0.65pt, paint: luma(60))
  let dotted = (thickness: 0.65pt, paint: luma(120), dash: (1.2pt, 2.2pt))

  // ============ (a) 细网格与粗网格 ============
  for x in fx {
    draw.line(P(x, 19), P(x, 297), stroke: thin)
  }
  for y in fy {
    // 下方三行只画左网格；前两行同时延伸到粗网格
    if y == 19 or y == 120 or y == 221 {
      draw.line(P(56, y), P(695, y), stroke: thin)
    } else {
      draw.line(P(56, y), P(334, y), stroke: thin)
    }
  }
  // 粗网格竖线（只画在 y=19..221）
  for x in (385, 486, 587, 695) {
    draw.line(P(x, 19), P(x, 297), stroke: thin)
  }
  // 细网格竖线补齐到 310
  draw.line(P(310, 19), P(310, 297), stroke: thin)
  // 虚线分组框
  for (x0, y0, x1, y1) in boxes {
    draw.rect(P(x0, y0), P(x1, y1), fill: none,
      stroke: (thickness: 0.65pt, paint: luma(90), dash: (4pt, 3pt)))
  }
  draw.content(P(30, 40), text(size: 10pt)[(a)])

  // ============ (b) 8 键 → 2 键 ============
  draw.line(P(13, 316), P(695, 316), stroke: thin)
  draw.line(P(360, 316), P(360, 443), stroke: thin)
  draw.line(P(694, 316), P(694, 443), stroke: thin)
  // 左侧两列三行网格
  draw.line(P(56, 329), P(157, 329), stroke: thin)
  draw.line(P(56, 379), P(157, 379), stroke: thin)
  draw.line(P(56, 329), P(56, 440), stroke: thin)
  draw.line(P(107, 329), P(107, 440), stroke: thin)
  // 箭头
  draw.line(P(165, 379), P(201, 379), stroke: thin, mark: (end: "stealth"))
  // 右侧单列
  draw.line(P(208, 329), P(309, 329), stroke: thin)
  draw.line(P(208, 329), P(208, 440), stroke: thin)
  draw.content(P(24, 372), text(size: 10pt)[(b)])

  // ============ (c) 2 键 → 1 键 ============
  draw.line(P(417, 329), P(518, 329), stroke: thin)
  draw.line(P(417, 379), P(518, 379), stroke: thin)
  draw.line(P(467, 329), P(467, 379), stroke: thin)
  draw.line(P(525, 354), P(562, 354), stroke: thin, mark: (end: "stealth"))
  draw.line(P(569, 329), P(669, 329), stroke: thin)
  draw.content(P(376, 372), text(size: 10pt)[(c)])

  // ============ (d) 13 类键构型 ============
  draw.content(P(710, 58), text(size: 10pt)[(d)])
  let rowy = ((24, 74), (150, 201), (277, 327))
  let colx = (801, 927, 1053, 1180, 1306)
  for k in range(13) {
    let r = calc.floor(k / 5)
    let c = calc.rem(k, 5)
    let bx = colx.at(c)
    let (yt, yb) = rowy.at(r)
    let (tl, tr, bl, br, vv) = classes.at(k)
    // 水平左半段 / 右半段
    let segs = (
      ((bx - 50, yt), (bx, yt), tl),
      ((bx, yt), (bx + 50, yt), tr),
      ((bx - 50, yb), (bx, yb), bl),
      ((bx, yb), (bx + 50, yb), br),
      ((bx, yt), (bx, yb), vv),
    )
    for (p1, p2, st) in segs {
      draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)),
        stroke: if st == 1 { thin } else { dotted })
    }
    draw.content(P(bx, yb + 25), text(size: 11pt, style: "italic")[k=#(k + 1)])
  }
})
