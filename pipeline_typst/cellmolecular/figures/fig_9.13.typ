// =====================================================================
// 图 9.13 -- 染色体末端复制问题(Problem at the End of a Chromosome)
// 原图:figures/fig_9.13.png(1325×784)
// 三个时间步骤:末端 RNA 引物去除后无法补齐最后一段,
// 说明线性染色体复制不完整 -> 端粒酶存在的必要。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1325
#let H = 784
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let purp = rgb("#5a2a9a")
#let dpurp = rgb("#3a1a6a")
#let bluec = rgb("#2233cc")

// 画一条水平模板链(黑色)
#let strand(y, w: 2.2pt) = draw.line(P(210, y), P(1290, y), stroke: (paint: black, thickness: w))
// 画紫色新生链(实线)或冈崎片段(虚线)
#let newstrand(y, x0: 215, x1: 1285, dash: none, col: purp, w: 3pt) = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: col, thickness: w, dash: dash))
}

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 顶部标题
  draw.content(P(15, 40), anchor: "west", text(size: 48pt, weight: "bold")[染色体末端的问题])

  // 左侧黑色矩形遮挡块(原图保留)
  draw.rect(P(2, 95), (196 * U, -660 * U), fill: black, stroke: none)
  // 三个小圆(原图左缘的小标记)
  for y in (135, 370, 645) {
    draw.circle(P(206, y), radius: 5pt, stroke: (paint: black, thickness: 1pt), fill: white)
  }

  // ============ 第一步(顶部):显示引物问题 ============
  // 上链:模板 + 连续复制的新链
  strand(120)
  newstrand(140, dash: none)
  strand(270)
  newstrand(235, x0: 215, x1: 700, dash: "dashed")
  // 引物(蓝色点线)
  draw.line(P(700, 235), P(845, 235), stroke: (paint: bluec, thickness: 3pt, dash: "dotted"))
  draw.line(P(1170, 235), P(1285, 235), stroke: (paint: bluec, thickness: 3pt, dash: "dotted"))
  // 标注
  draw.content(P(212, 182), anchor: "west", text(size: 21pt, weight: "bold", fill: purp)[持续复制的DNA])
  draw.content(P(212, 212), anchor: "west", text(size: 21pt, weight: "bold", fill: purp)[冈崎片段])
  draw.content(P(755, 215), anchor: "west", text(size: 20pt, weight: "bold", fill: bluec)[引物])
  draw.content(P(1175, 215), anchor: "west", text(size: 20pt, weight: "bold", fill: bluec)[引物])
  // 端点
  for (y, s) in ((118, "5'"), (143, "3'"), (232, "5'"), (272, "3'")) {
    draw.content(P(1295, y), anchor: "west", text(size: 19pt, weight: "bold")[#s])
  }

  // 向下箭头 1
  draw.line(P(755, 300), P(755, 355), stroke: (paint: black, thickness: 10pt))
  draw.line(P(755, 355), P(735, 335), stroke: (paint: black, thickness: 8pt))
  draw.line(P(755, 355), P(775, 335), stroke: (paint: black, thickness: 8pt))

  // ============ 第二步(中部):DNA 聚合酶 I 延伸并去除引物 ============
  strand(400)
  newstrand(420, dash: none)
  strand(545)
  newstrand(515, x0: 215, x1: 700, dash: "dashed")
  newstrand(515, x0: 845, x1: 990, dash: none)
  // 残留引物点
  draw.line(P(700, 515), P(845, 515), stroke: (paint: bluec, thickness: 3pt, dash: "dotted"))
  draw.line(P(1170, 515), P(1285, 515), stroke: (paint: bluec, thickness: 3pt, dash: "dotted"))
  // 蓝色小点(被水解的 NMP)
  for i in range(4) {
    draw.circle(P(640 + i * 18, 480 - (if calc.even(i) { 0 } else { 10 })), radius: 3pt, fill: bluec, stroke: none)
  }
  draw.content(P(700, 465), anchor: "west", text(size: 21pt, weight: "bold")[DNA聚合酶I最后延长])
  draw.content(P(700, 492), anchor: "west", text(size: 21pt, weight: "bold", style: "italic")[冈崎片段；去除引物？])
  draw.line(P(690, 500), P(640, 490), stroke: (paint: black, thickness: 2pt), mark: (end: "stealth", scale: 0.7))
  for (y, s) in ((395, "5'"), (423, "3'"), (512, "5'"), (543, "3'")) {
    draw.content(P(1295, y), anchor: "west", text(size: 19pt, weight: "bold")[#s])
  }

  // 向下箭头 2
  draw.line(P(755, 575), P(755, 630), stroke: (paint: black, thickness: 10pt))
  draw.line(P(755, 630), P(735, 610), stroke: (paint: black, thickness: 8pt))
  draw.line(P(755, 630), P(775, 610), stroke: (paint: black, thickness: 8pt))

  // ============ 第三步(底部):连接后染色体末端仍留缺口 ============
  strand(680)
  newstrand(700, dash: none)
  strand(745)
  newstrand(730, x0: 215, x1: 700, dash: "dashed")
  newstrand(730, x0: 700, x1: 1080, dash: none)
  draw.content(P(520, 692), anchor: "west", text(size: 21pt, weight: "bold")[DNA 连接酶])
  draw.line(P(700, 700), P(700, 725), stroke: (paint: black, thickness: 2pt), mark: (end: "stealth", scale: 0.6))
  draw.content(P(880, 680), anchor: "west", text(size: 21pt, weight: "bold")[在……时会发生什么])
  draw.content(P(880, 707), anchor: "west", text(size: 21pt, weight: "bold")[染色体末端？])
  for (y, s) in ((676, "5'"), (703, "3'"), (727, "5'"), (748, "3'")) {
    draw.content(P(1295, y), anchor: "west", text(size: 19pt, weight: "bold")[#s])
  }
})
