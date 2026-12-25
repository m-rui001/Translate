// 图 2.2 —— 采样设计层级：5 个地点 × 每地点 3 个样点 × 每样点 3 个重复（中文重绘）
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let PW = 1080
#let PH = 565
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 8.6pt, lang: "zh", region: "cn")

#let ink = rgb("#233746")
#let slate = rgb("#6a8294")
#let blue = rgb("#2f6096")
#let blue-d = rgb("#1d456e")
#let pale = rgb("#e8f1f8")
#let pale-2 = rgb("#f5f9fc")
#let line-c = rgb("#c9d9e6")
#let green = rgb("#8ac07f")
#let green-d = rgb("#4f8747")

#let rbox(x1, y1, x2, y2, fill: pale, stroke: blue, th: 1.7pt, r: 0.16) = {
  draw.rect(P(x1, y1), P(x2, y2), radius: r, fill: fill, stroke: (paint: stroke, thickness: th))
}
#let label(x, y, s, size: 9pt, fill: ink, weight: "regular") = {
  draw.content(P(x, y), anchor: "center", text(size: size, weight: weight, fill: fill)[#s])
}
#let label-w(x, y, s, size: 9pt, fill: ink, weight: "regular") = {
  draw.content(P(x, y), anchor: "west", text(size: size, weight: weight, fill: fill)[#s])
}
#let arrow(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2), stroke: (paint: rgb("#3f82ba"), thickness: 1.8pt),
    mark: (end: "stealth", scale: 0.6, fill: rgb("#3f82ba")))
}
// 带 3 个重复绿点的蓝色方块
#let repeat-square(x, y, s: 36) = {
  rbox(x, y, x + s, y + s, fill: rgb("#1f6aa5"), stroke: blue-d, th: 1pt, r: 0.06)
  let cx = x + s / 2
  let cy = y + s / 2
  for (dx, dy) in ((-7.5, -6), (7.5, -6), (0, 7)) {
    draw.circle(P(cx + dx, cy + dy), radius: 3.3 * u * 1cm, fill: green, stroke: (paint: green-d, thickness: 0.8pt))
  }
}
#let sample-square(x, y, s: 36, n: none) = {
  rbox(x, y, x + s, y + s, fill: rgb("#1f6aa5"), stroke: blue-d, th: 1pt, r: 0.06)
  if n != none {
    label(x + s / 2, y + s / 2, n, size: 10pt, fill: white, weight: "bold")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 左侧：层级图例 =================
  rbox(22, 28, 262, 518, fill: rgb("#f5f8fb"), stroke: line-c, th: 1.2pt, r: 0.2)
  label(142, 62, [采样设计], size: 12.5pt, fill: blue-d, weight: "bold")
  label(142, 84, [三个层级], size: 8.6pt, fill: slate)
  draw.line(P(42, 100), P(242, 100), stroke: (paint: line-c, thickness: 1pt))

  // 层级 1
  rbox(44, 118, 80, 154, fill: pale, stroke: blue, th: 1.5pt, r: 0.12)
  label(98, 126, [5 个地点], size: 9.8pt, fill: ink, weight: "bold")
  label(98, 147, [每列代表 1 个地点], size: 8.2pt, fill: slate, weight: "regular")
  draw.line(P(42, 178), P(242, 178), stroke: (paint: line-c.transparentize(40%), thickness: 0.8pt))

  // 层级 2
  sample-square(46, 202, s: 34, n: "1")
  label(98, 210, [3 个样点], size: 9.8pt, fill: ink, weight: "bold")
  label(98, 231, [每个地点 3 个样点], size: 8.2pt, fill: slate, weight: "regular")
  draw.line(P(42, 258), P(242, 258), stroke: (paint: line-c.transparentize(40%), thickness: 0.8pt))

  // 层级 3
  draw.rect(P(46, 286), P(80, 320), radius: 0.06, fill: rgb("#1f6aa5"), stroke: (paint: blue-d, thickness: 1pt))
  for (dx, dy) in ((8, 8), (24, 8), (16, 21)) {
    draw.circle(P(46 + dx, 286 + dy), radius: 3.3 * u * 1cm, fill: green, stroke: (paint: green-d, thickness: 0.8pt))
  }
  label(98, 294, [3 个重复], size: 9.8pt, fill: ink, weight: "bold")
  label(98, 315, [每个样点 3 个重复], size: 8.2pt, fill: slate, weight: "regular")
  label(98, 336, [（水、沉积物、生物）], size: 8pt, fill: slate, weight: "regular")

  // 底部说明
  draw.line(P(42, 366), P(242, 366), stroke: (paint: line-c.transparentize(40%), thickness: 0.8pt))
  label(142, 396, [样点], size: 9.2pt, fill: ink)
  label(142, 417, [每个地点内设置的采样位置], size: 8.2pt, fill: slate, weight: "regular")
  label(142, 461, [重复], size: 9.2pt, fill: ink)
  label(142, 482, [同一样点内独立采集的多个样品], size: 8pt, fill: slate, weight: "regular")

  // ================= 右侧：5 列 × 3 层 =================
  let x0 = 282
  let cw = 140
  let gap = 19.6
  let centers = range(5).map(i => x0 + i * (cw + gap) + cw / 2)

  for i in range(5) {
    let xs = x0 + i * (cw + gap)
    let cx = xs + cw / 2

    // 地点框
    rbox(xs, 95, xs + cw, 175, fill: pale, stroke: blue, th: 1.8pt, r: 0.16)
    label(cx, 128, [地点 #(i + 1)], size: 11pt, fill: blue-d, weight: "bold")
    label(cx, 152, [采样地点], size: 8pt, fill: slate, weight: "regular")
    arrow(cx, 176, 204)

    // 样点组（3 个蓝色方块）
    rbox(xs, 205, xs + cw, 315, fill: pale-2, stroke: line-c, th: 1.2pt, r: 0.18)
    let s = 36
    let gap-s = (cw - 3 * s) / 4
    for j in range(3) {
      let sx = xs + gap-s + j * (s + gap-s)
      sample-square(sx, 242, s: s, n: str(j + 1))
      arrow(sx + s / 2, 280, 345)
    }

    // 重复组（每组 3 个蓝色方块，各含 3 个绿点）
    rbox(xs, 350, xs + cw, 485, fill: pale-2, stroke: line-c, th: 1.2pt, r: 0.18)
    for j in range(3) {
      let sx = xs + gap-s + j * (s + gap-s)
      repeat-square(sx, 400, s: s)
    }
  }

  // 底部说明
  label(685, 530, [每列为一个地点；每个地点 3 个样点；每个样点 3 个重复。], size: 9pt, fill: slate)
})
