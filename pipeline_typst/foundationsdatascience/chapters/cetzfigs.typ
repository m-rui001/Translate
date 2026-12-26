// 关键示意图的 CeTZ 矢量重绘（中文标注，附与原图的视觉对照）
#import "@preview/cetz:0.5.3": canvas, draw

// 图 2.2　高维单位球：体积集中在距球面宽度 1/d 的薄环带内
#let cetz-2-2 = canvas({
  import draw: *
  // 外圆（半径 1）与内圆（半径 1 - 1/d）
  circle((0, 0), radius: 1.55, fill: rgb("#eef4f7"), stroke: (paint: rgb("#1f3a56"), thickness: 0.9pt))
  circle((0, 0), radius: 1.24, fill: white, stroke: (paint: rgb("#2c7f78"), thickness: 0.7pt, dash: "dashed"))
  line((0, 0), (1.55, 0), stroke: (paint: rgb("#1f3a56"), thickness: 0.6pt))
  line((0, 0), (1.24, 0), stroke: (paint: rgb("#2c7f78"), thickness: 0.6pt))
  // 原点与引线
  circle((0, 0), radius: 0.035, fill: rgb("#1f3a56"), stroke: none)
  content((0.1, -0.2), anchor: "west", text(size: 9.5pt, {[$O$]}))
  // 环带标注
  line((1.06, 0.58), (1.78, 0.95), stroke: (paint: rgb("#b06a1f"), thickness: 0.55pt))
  content((1.82, 0.95), anchor: "west", text(size: 9pt, fill: rgb("#7a4812"), {[宽度 $1/d$ 的环带]}))
  // 半径标注
  content((0.63, 0.2), anchor: "south", text(size: 9.5pt, {[$1$]}))
  content((0.45, -0.16), anchor: "north", text(size: 8.4pt, fill: rgb("#2c7f78"), {[$1 - 1/d$]}))
})

// 图 3.2　矩阵的奇异值分解 $A = U Sigma V^T$ 的尺寸关系
#let cetz-3-2 = canvas({
  import draw: *
  let mbox(x, y, w, h, label, fill: rgb("#f3f7fa")) = {
    rect((x, y), (x + w, y + h), fill: fill, stroke: (paint: rgb("#1f3a56"), thickness: 0.75pt))
    content((x + w / 2, y + h / 2), text(size: 10pt, {label}))
  }
  mbox(0, -0.75, 1.45, 1.9, [$A$])
  content((0.72, 0.75), text(size: 8.4pt, fill: rgb("#5a6b7a"), {[$n times d$]}))
  content((1.75, 0.15), text(size: 11pt, {[$=$]}))
  mbox(2.05, -0.75, 0.85, 1.9, [$U$], fill: rgb("#eaf4f2"))
  content((2.47, 0.75), text(size: 8.4pt, fill: rgb("#345e5a"), {[$n times r$]}))
  mbox(3.35, -0.3, 0.85, 1.1, [$Sigma$], fill: rgb("#fbf4e8"))
  content((3.77, 0.55), text(size: 8.4pt, fill: rgb("#7a5a26"), {[$r times r$]}))
  mbox(4.65, -0.75, 0.95, 1.9, [$V^T$], fill: rgb("#eaf4f2"))
  content((5.12, 0.75), text(size: 8.4pt, fill: rgb("#345e5a"), {[$r times d$]}))
  // 中文说明
  content((1.35, -1.3), text(size: 8.6pt, fill: rgb("#5a6b7a"), {[原矩阵]}))
  content((2.47, -1.3), text(size: 8.6pt, fill: rgb("#345e5a"), {[左奇异向量矩阵]}))
  content((3.77, -1.3), text(size: 8.6pt, fill: rgb("#7a5a26"), {[奇异值对角矩阵]}))
  content((5.12, -1.3), text(size: 8.6pt, fill: rgb("#345e5a"), {[右奇异向量矩阵]}))
})

// 图 4.1　有向图与强连通分量示意
#let cetz-4-1 = canvas({
  import draw: *
  let node(p, lab, fill: white) = {
    circle(p, radius: 0.17, fill: fill, stroke: (paint: rgb("#1f3a56"), thickness: 0.75pt))
    content(p, text(size: 8pt, {lab}))
  }
  let edge(a, b, bend: 0) = {
    if bend == 0 {
      line(a, b, mark: (end: "stealth", fill: rgb("#1f3a56"), scale: 0.55), stroke: (paint: rgb("#1f3a56"), thickness: 0.65pt))
    } else {
      curve(a, b, relative: true, ..(if bend > 0 { ((0.0, 0.0), (0.15, bend * 0.55), (b.at(0) - a.at(0) - 0.1, b.at(1) - a.at(1) + bend * 0.55)) } else { ((0.0, 0.0), (0.15, bend * 0.55), (b.at(0) - a.at(0) - 0.1, b.at(1) - a.at(1) + bend * 0.55)) }),
        mark: (end: "stealth", fill: rgb("#1f3a56"), scale: 0.55), stroke: (paint: rgb("#1f3a56"), thickness: 0.65pt))
    }
  }
  // (a) 左侧含无出边顶点，右侧为无入边的强连通分量 A
  let p1 = (0.1, 0.55); let p2 = (1.25, 1.05); let p3 = (1.25, 0.05)
  node(p1, [$s$]); node(p2, [$a$]); node(p3, [$b$])
  edge(p1, p2); edge(p1, p3); edge(p2, p3); edge(p3, p2)
  content((1.25, -0.38), text(size: 8.3pt, fill: rgb("#2c7f78"), {[分量 $A$]}))
  content((0.1, 2.0), text(size: 9pt, fill: rgb("#5a6b7a"), {[(a)]}))
  // (b) 三个强连通分量 B、C（链状连接）
  let q1 = (0.15, -1.75); let q2 = (1.15, -1.55); let q3 = (1.15, -2.25)
  let q4 = (2.35, -1.4); let q5 = (2.35, -2.35)
  let q6 = (3.55, -1.65); let q7 = (3.55, -2.25)
  for (p, l) in ((q1, [$u$]), (q2, [$v$]), (q3, [$w$]), (q4, [$x$]), (q5, [$y$]), (q6, [$z$]), (q7, [$t$])) { node(p, l) }
  edge(q1, q2); edge(q2, q3); edge(q3, q2); edge(q3, q4); edge(q4, q5); edge(q5, q4); edge(q5, q6); edge(q6, q7); edge(q7, q6)
  content((1.15, -2.75), text(size: 8.3pt, fill: rgb("#2c7f78"), {[分量 $B$]}))
  content((2.35, -2.82), text(size: 8.3pt, fill: rgb("#2c7f78"), {[分量 $C$]}))
  content((0.15, -4.1), text(size: 9pt, fill: rgb("#5a6b7a"), {[(b)]}))
})

// 图 10.2　压缩感知中的矩阵—向量乘法 $A x = b$
#let cetz-10-2 = canvas({
  import draw: *
  // 矩阵 A：n 行 d 列，且 n < d，因此画成宽矩阵
  rect((0, 0), (2.0, 1.25), fill: rgb("#eef4f7"), stroke: (paint: rgb("#1f3a56"), thickness: 0.8pt))
  content((1.0, 0.55), text(size: 12pt, {[$A$]}))
  content((1.0, 0.98), text(size: 8.4pt, fill: rgb("#5a6b7a"), {[$n$ 行]}))
  content((1.0, -0.32), text(size: 8.4pt, fill: rgb("#5a6b7a"), {[$d$ 列]}))
  content((2.38, 0.62), text(size: 11pt, {[$times$]}))
  // 稀疏向量 x（d 维）
  rect((2.72, 0), (3.27, 2.05), fill: rgb("#eaf4f2"), stroke: (paint: rgb("#2c7f78"), thickness: 0.75pt))
  content((2.995, 1.02), text(size: 10pt, {[$x$]}))
  content((2.995, 2.32), text(size: 8.4pt, fill: rgb("#345e5a"), {[$d$ 维]}))
  content((3.67, 0.62), text(size: 11pt, {[$=$]}))
  // 观测向量 b（n 维）
  rect((4.02, 0), (4.57, 1.35), fill: rgb("#fbf4e8"), stroke: (paint: rgb("#b06a1f"), thickness: 0.75pt))
  content((4.295, 0.675), text(size: 10pt, {[$b$]}))
  content((4.295, 1.62), text(size: 8.4pt, fill: rgb("#7a4812"), {[$n$ 维]}))
  // 中文说明
  content((1.0, -0.95), text(size: 7.6pt, fill: rgb("#5a6b7a"), {[观测矩阵]}))
  content((2.995, -0.95), text(size: 7.6pt, fill: rgb("#345e5a"), {[稀疏信号]}))
  content((4.295, -0.95), text(size: 7.6pt, fill: rgb("#7a4812"), {[观测值]}))
})
