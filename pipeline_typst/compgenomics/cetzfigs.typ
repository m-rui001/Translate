// CeTZ 重绘的简明概念图（中文标注，参照原图 centDogma.png）
#import "@preview/cetz:0.5.3": canvas, draw

#let cetz-central-dogma() = align(center, canvas(length: 1.3cm, {
  import draw: *
  // 辅助函数：波浪线
  let wave(x0, x1, y, amp, cycles, stroke) = {
    let n = 48
    let pts = range(n + 1).map(i => {
      let t = i / n
      (x0 + (x1 - x0) * t, y + amp * calc.sin(2 * calc.pi * cycles * t))
    })
    line(..pts, stroke: stroke)
  }
  // 左侧对象名
  content((-2.8, 0.0), text(size: 9pt)[DNA])
  content((-2.8, -2.0), text(size: 9pt)[RNA])
  content((-2.8, -4.0), text(size: 9pt)[蛋白质])

  // DNA 双螺旋（两条交错波浪线）
  wave(-1.8, 1.8, 0.0, 0.18, 3.5, (paint: rgb("#1e88c9"), thickness: 2.2pt))
  wave(-1.8, 1.8, 0.0, -0.18, 3.5, (paint: rgb("#0b4f8a"), thickness: 2.2pt))

  // 复制弧线箭头
  bezier((-0.25, 0.25), (0.0, 1.05), (1.35, 1.05), (1.0, 0.25),
    stroke: rgb("#7a66b5"), thickness: 1.4pt, mark: (end: "stealth"))
  content((0.55, 1.22), text(size: 8.5pt, fill: rgb("#5a4a8a"))[复制])

  // DNA → RNA
  line((0.0, -0.45), (0.0, -1.42), stroke: rgb("#8a8a8a"), thickness: 3.0pt, mark: (end: "stealth"))
  content((0.78, -0.98), text(size: 8.5pt, fill: rgb("#555555"))[转录])

  // RNA 单链
  wave(-1.6, 1.6, -2.0, 0.13, 2.5, (paint: rgb("#1a3fa0"), thickness: 2.2pt))

  // RNA → 蛋白质
  line((0.0, -2.45), (0.0, -3.42), stroke: rgb("#8a8a8a"), thickness: 3.0pt, mark: (end: "stealth"))
  content((0.78, -2.98), text(size: 8.5pt, fill: rgb("#555555"))[翻译])

  // 蛋白质团簇
  let blobs = ((0.0, -4.05, 0.62), (-0.52, -3.88, 0.52), (0.52, -3.86, 0.5),
               (-0.25, -4.42, 0.5), (0.28, -4.4, 0.52), (0.0, -4.7, 0.46))
  for (x, y, r) in blobs {
    circle((x, y), radius: r, fill: rgb("#a8c7ea"), stroke: rgb("#7ea5d2"), thickness: 0.7pt)
  }
}))

// CeTZ 重绘的 Jaccard 相似度示意图（中文标注，参照原图 Jaccard.png）
#let cetz-jaccard() = align(center, canvas(length: 1.15cm, {
  import draw: *
  content((0, 4.35), text(size: 10pt, weight: "bold")[Jaccard 相似度])
  // 上：交集
  content((0, 3.55), text(size: 9pt)[X 与 Y 的交集])
  circle((-0.55, 2.35), radius: 0.95, fill: rgb("#c9c9c9").transparentize(20%), stroke: rgb("#9a9a9a"), thickness: 0.8pt)
  circle((0.55, 2.35), radius: 0.95, fill: rgb("#8f8f8f").transparentize(30%), stroke: rgb("#7d7d7d"), thickness: 0.8pt)
  content((-1.15, 1.25), text(size: 8.5pt)[X])
  content((1.15, 1.25), text(size: 8.5pt)[Y])
  line((-1.55, 0.55), (1.55, 0.55), stroke: 1.4pt + rgb("#111111"))
  // 下：并集
  content((0, -0.55), text(size: 9pt)[X 与 Y 的并集])
  circle((-0.55, -1.7), radius: 0.95, fill: rgb("#9e2b25").transparentize(15%), stroke: rgb("#7c201b"), thickness: 0.8pt)
  circle((0.55, -1.7), radius: 0.95, fill: rgb("#dc7670").transparentize(30%), stroke: rgb("#b85a55"), thickness: 0.8pt)
  content((-1.15, -2.8), text(size: 8.5pt)[X])
  content((1.15, -2.8), text(size: 8.5pt)[Y])
}))
