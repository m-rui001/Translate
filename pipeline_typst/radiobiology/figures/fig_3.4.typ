// =====================================================================
// 图 3.4 —— DNA 链内交联、链间交联与 DNA-蛋白交联（DPC）
// 原图：pipeline_typst/radiobiology/figures/fig_3.4.png（1248×456 px）
// 左：Intra Crosslink（同一条链上相邻 G 与 T 交联，橙色短棒，红箭头）；
// 中：Inter Crosslink（链间 G–T 交联，红色虚线椭圆标出，红箭头）；
// 右：DPC（蓝色蛋白团块结合于 DNA）。
// 每幅均可辨 5'/3' 方向、磷酸(P)、脱氧核糖、碱基字母与氢键(H-bond)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 456 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 磷酸基团
#let phosphate(x, y) = {
  draw.circle(P(x, y), radius: 10 * u, fill: rgb(110, 110, 110), stroke: black + 0.7pt)
  draw.content(P(x, y), text(size: 6.5pt, fill: white, weight: "bold")[P], anchor: "center")
  draw.circle(P(x - 11, y - 9), radius: 4 * u, fill: rgb(205, 205, 205), stroke: black + 0.4pt)
  draw.circle(P(x + 11, y + 9), radius: 4 * u, fill: rgb(205, 205, 205), stroke: black + 0.4pt)
}
// 脱氧核糖（灰色五边形）
#let sugar(x, y) = {
  draw.line(P(x - 11, y - 7), P(x + 3, y - 12), P(x + 12, y - 2), P(x + 7, y + 11), P(x - 8, y + 10),
    fill: rgb(165, 165, 165), stroke: black + 0.6pt, close: true)
}
// 碱基
#let base(x, y, ch, fill: rgb(175, 175, 175)) = {
  draw.line(P(x - 12, y - 11), P(x + 10, y - 13), P(x + 16, y + 1), P(x + 7, y + 13), P(x - 11, y + 11),
    P(x - 16, y - 1), fill: fill, stroke: black + 0.6pt, close: true)
  draw.content(P(x, y), text(size: 7pt)[#ch], anchor: "center")
}

// 单幅 DNA 示意图（xoff 左偏移；rows 为各碱基对；mode: intra/inter/dpc）
#let panel(xoff, rows, mode) = {
  // 两条竖向灰色骨架带
  draw.rect(P(xoff + 44, 12), P(xoff + 104, 345), fill: rgb(236, 236, 236), stroke: none)
  draw.rect(P(xoff + 240, 12), P(xoff + 300, 345), fill: rgb(236, 236, 236), stroke: none)
  for (i, (y, l, r)) in rows.enumerate() {
    let py = y + (if calc.rem(i, 2) == 0 { 6 } else { -8 })
    phosphate(xoff + 60, py)
    draw.line(P(xoff + 60, py), P(xoff + 100, y), stroke: 1.4pt + rgb(80, 80, 80))
    sugar(xoff + 100, y + 10)
    draw.line(P(xoff + 105, y + 10), P(xoff + 132, y + 2), stroke: 1.1pt + rgb(100, 100, 100))
    base(xoff + 150, y + 2, l)
    base(xoff + 210, y + 2, r)
    draw.line(P(xoff + 222, y + 2), P(xoff + 250, y + 10), stroke: 1.1pt + rgb(100, 100, 100))
    sugar(xoff + 258, y + 10)
    draw.line(P(xoff + 260, y + 10), P(xoff + 295, py), stroke: 1.4pt + rgb(80, 80, 80))
    phosphate(xoff + 305, py)
    // 氢键虚线
    draw.line(P(xoff + 164, y - 3), P(xoff + 197, y - 3), stroke: (paint: rgb(120, 120, 120), thickness: 0.7pt, dash: "dashed"))
    draw.line(P(xoff + 164, y + 10), P(xoff + 197, y + 10), stroke: (paint: rgb(120, 120, 120), thickness: 0.7pt, dash: "dashed"))
  }
  draw.content(P(xoff + 164, 372), text(size: 7pt)[氢键], anchor: "center")

  // 5' / 3' 与两端箭头
  draw.content(P(xoff + 24, 20), text(size: 7pt)[5'], anchor: "center")
  draw.content(P(xoff + 330, 20), text(size: 7pt)[3'], anchor: "center")
  draw.line(P(xoff + 14, 34), P(xoff + 14, 330), stroke: 1pt + black)
  draw.line(P(xoff + 14, 330), P(xoff + 18, 318), stroke: 1pt + black)
  draw.line(P(xoff + 14, 330), P(xoff + 10, 318), stroke: 1pt + black)
  draw.line(P(xoff + 352, 34), P(xoff + 352, 330), stroke: 1pt + black)
  draw.line(P(xoff + 352, 34), P(xoff + 356, 46), stroke: 1pt + black)
  draw.line(P(xoff + 352, 34), P(xoff + 348, 46), stroke: 1pt + black)
  draw.content(P(xoff + 24, 340), text(size: 7pt)[3'], anchor: "center")
  draw.content(P(xoff + 330, 340), text(size: 7pt)[5'], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 456), fill: white, stroke: none)

  // ================= 左：Intra Crosslink =================
  // 行：A-T, G-C, G-T(交联), G-C
  panel(10, ((38, [A], [T]), (118, [G], [C]), (198, [G], [T]), (278, [G], [C])), "intra")
  // 淡黄色光晕与链内交联（橙黄色短棒连接上方 G 与下方 T）
  draw.circle(P(10 + 150, 168), radius: (40 * u, 50 * u), fill: rgb(252, 240, 190), stroke: none)
  draw.rect(P(10 + 140, 148), P(10 + 148, 206), fill: rgb(235, 180, 40), stroke: none, radius: 2pt)
  draw.rect(P(10 + 155, 148), P(10 + 163, 206), fill: rgb(235, 180, 40), stroke: none, radius: 2pt)
  // 红色箭头
  draw.line(P(10 + 48, 188), P(10 + 118, 176), stroke: 2pt + rgb(220, 40, 40))
  draw.line(P(10 + 118, 176), P(10 + 106, 175), stroke: 2pt + rgb(220, 40, 40))
  draw.line(P(10 + 118, 176), P(10 + 108, 185), stroke: 2pt + rgb(220, 40, 40))
  draw.content(P(10 + 180, 430), text(size: 16pt)[链内交联], anchor: "center")

  // ================= 中：Inter Crosslink =================
  // 行：A-T, G-T(链间交联), T-A, G-C
  panel(426, ((38, [A], [T]), (118, [G], [T]), (198, [T], [A]), (278, [G], [C])), "inter")
  // 红色虚线椭圆标出交联区
  draw.circle(P(426 + 180, 118), radius: (56 * u, 38 * u), fill: none, stroke: (paint: rgb(215, 50, 50), thickness: 1.6pt, dash: "dashed"), angle: -12deg)
  // 交联短棒（橙黄）连接 G 与 T
  draw.rect(P(426 + 140, 96), P(426 + 147, 150), fill: rgb(235, 180, 40), stroke: none, radius: 2pt)
  draw.rect(P(426 + 215, 96), P(426 + 222, 150), fill: rgb(235, 180, 40), stroke: none, radius: 2pt)
  // 红色箭头
  draw.line(P(426 + 118, 96), P(426 + 148, 78), stroke: 2pt + rgb(220, 40, 40))
  draw.line(P(426 + 148, 78), P(426 + 136, 78), stroke: 2pt + rgb(220, 40, 40))
  draw.line(P(426 + 148, 78), P(426 + 140, 88), stroke: 2pt + rgb(220, 40, 40))
  draw.content(P(426 + 180, 430), text(size: 16pt)[链间交联], anchor: "center")

  // ================= 右：DPC（DNA-蛋白交联） =================
  panel(842, ((38, [A], [T]), (118, [C], [G]), (198, [T], [A]), (278, [G], [C])), "dpc")
  // 蓝色蛋白团块（覆盖在左侧骨架与碱基上）
  for (dx, dy, rx, ry) in ((150, 78, 38, 30), (140, 120, 44, 38), (160, 168, 42, 40), (140, 215, 46, 42), (155, 262, 42, 38), (130, 190, 30, 30)) {
    draw.circle(P(842 + dx, dy + 12), radius: (rx * u, ry * u), fill: rgb(125, 165, 205, 70%), stroke: rgb(90, 135, 180) + 0.8pt)
  }
  draw.content(P(842 + 180, 430), text(size: 16pt)[DPC], anchor: "center")
})
