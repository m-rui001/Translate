// =====================================================================
// 图 7.56 —— 沿不同参考坐标轴放置的 LS 零件表面粗糙度
// 原图：figures/fig7.56.jpg（778×294）
// 结构：左半为试样摆放照片（4 根白色试样棒，编号 1–4，绿框标出 3、4），
//       右半为 4 组 × 4 系列柱状图（试样 1–4）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 294
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cols = (rgb("#3a5f9a"), rgb("#c0392b"), rgb("#8fc24a"), rgb("#7a4a9a"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(170, 16, [零件摆放方向的影响。], size: 11pt, fill: black)

  // ---- 左半：桌面照片示意 ----
  rect(4, 28, 330, 286, fill: rgb("#3a3a3a"), stroke: none)
  // 两根斜放的白色试样
  pl(((36, 118), (74, 112), (126, 258), (92, 266)), close: true, fill: rgb("#e4e4e4"), stroke: 0.5pt + rgb("#999999"))
  pl(((214, 128), (250, 122), (296, 232), (262, 240)), close: true, fill: rgb("#e8e8e8"), stroke: 0.5pt + rgb("#999999"))
  // 竖立试样
  draw.rect(P(148, 32), P(184, 176), fill: rgb("#e0e0e0"), stroke: 0.5pt + rgb("#999999"))
  // 绿色框
  draw.rect(P(22, 100), P(118, 282), fill: none, stroke: 2.4pt + rgb("#39a83a"))
  draw.rect(P(122, 114), P(208, 280), fill: none, stroke: 2.4pt + rgb("#39a83a"))
  // 编号圆圈
  for (n, x, y) in ((3, 42, 186), (4, 66, 70), (2, 190, 132), (1, 196, 196)) {
    circle(x, y, 10, fill: rgb("#f0f0f0"), stroke: 1.2pt + rgb("#c0392b"))
    txt(x, y, str(n), size: 9pt, fill: rgb("#c0392b"), weight: "bold")
  }
  // 红色指引线
  ln((52, 186), (88, 190), stroke: st(rgb("#c0392b"), 1pt))
  ln((76, 78), (150, 70), stroke: st(rgb("#c0392b"), 1pt))
  ln((182, 132), (162, 150), stroke: st(rgb("#c0392b"), 1pt))
  ln((186, 196), (224, 200), stroke: st(rgb("#c0392b"), 1pt))

  // ---- 右半：柱状图 ----
  // 绘图区 x 414..654，y 42..250（0→250，140→42）
  let x0 = 414
  let x1 = 654
  let y0 = 250
  let yv(v) = y0 - v / 140 * (y0 - 42)
  for k in range(0, 8) {
    let v = k * 20
    ln((x0, yv(v)), (x1, yv(v)), stroke: st(rgb("#c8c8c8"), 0.8pt))
    txt(x0 - 8, yv(v), str(v), size: 8.5pt, anchor: "east")
  }
  ln((x0, y0), (x1, y0), stroke: st(rgb("#333333"), 1pt))
  ln((x0, 42), (x0, y0), stroke: st(rgb("#333333"), 1pt))
  let groups = (
    (vals: (5, 5, 3, 15)),
    (vals: (26, 28, 25, 55)),
    (vals: (9, 9, 6, 20)),
    (vals: (48, 60, 50, 115)),
  )
  let gw = (x1 - x0) / 4
  let bw = 11
  for (gi, g) in groups.enumerate() {
    let gx = x0 + gw * (gi + 0.5)
    for (si, v) in g.vals.enumerate() {
      let cx = gx - 2 * bw + si * bw
      rect(cx, yv(v), cx + bw - 1.5, y0, fill: cols.at(si), stroke: none)
    }
    txt(gx, y0 + 16, str(gi + 1), size: 9pt)
  }
  // 图例
  let labels = ([试样 1], [试样 2], [试样 3], [试样 4])
  for (si, lab) in labels.enumerate() {
    let y = 110 + si * 24
    draw.rect(P(690, y - 6), P(702, y + 6), fill: cols.at(si), stroke: none)
    txt(708, y, lab, size: 8.4pt, anchor: "west")
  }
})
