// =====================================================================
// 图 4.2 —— M. leprae 中的假基因
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.2.png（1036×720）
// 上：M. leprae 基因组片段（青色为假基因）；下：M. tuberculosis 对应片段。
// 红色带表示两基因组间的同源匹配（Artemis Comparison Tool）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1036
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 同源匹配带：(上轨起点, 上轨终点, 下轨起点, 下轨终点)
#let bands = (
  (118, 150, 440, 470),
  (170, 190, 480, 500),
  (232, 252, 520, 545),
  (305, 330, 545, 575),
  (322, 360, 575, 620),
  (382, 395, 600, 630),
  (355, 360, 635, 655),
  (468, 510, 660, 712),
  (545, 570, 712, 742),
  (500, 520, 748, 774),
  (590, 630, 774, 812),
  (672, 700, 812, 845),
  (745, 760, 845, 862),
  (790, 835, 862, 913),
  (845, 860, 913, 932),
  (890, 935, 932, 982),
)

#context canvas({
  draw.rect(P(0, 0), P(1036, 720), fill: white, stroke: none)

  // ---- 顶部轨道：M. leprae ----
  draw.content(P(18, 38), text(size: 14pt, style: "italic", weight: "bold")[M. leprae], anchor: "north-west")
  draw.rect(P(118, 18), P(982, 34), fill: rgb("#d9d9d9"), stroke: none)
  // 刻度
  let ticks-top = (850, 13000, 19500, 26000, 32500, 39000, 45500, 52000, 58500, 65000, 71500, 78000, 84500, 91000)
  for i in range(ticks-top.len()) {
    let x = 118 + (i + 0.35) * 61.5
    draw.content(P(x, 50), text(size: 7.5pt)[#(ticks-top.at(i))], anchor: "center")
  }
  // 假基因（青色小块）及标签
  for (x, lab, ly) in ((255, "16", 4), (365, "11", 26), (353, "1", 44), (778, "8", 26), (808, "1", 44), (955, "9", 4)) {
    let col = rgb("#41c7c7")
    draw.rect(P(x, 18), P(x + 13, 34), fill: col, stroke: 0.5pt)
    draw.content(P(x + 6, ly), text(size: 5pt)[#lab], anchor: "center")
  }
  // 蓝色细线（局部 GC 曲线）
  draw.line(P(838, 38), P(982, 36), stroke: 0.6pt + rgb("#1f3fb5"))

  // ---- 同源匹配带（红色半透明梯形） ----
  for b in bands {
    draw.line(
      P(b.at(0), 36), P(b.at(1), 36), P(b.at(3), 684), P(b.at(2), 684),
      close: true, fill: rgb(237, 28, 36, 88%), stroke: rgb("#a01818"),
    )
  }

  // ---- 底部轨道：M. tuberculosis ----
  draw.content(P(278, 690), text(size: 14pt, style: "italic", weight: "bold")[M. tuberculosis], anchor: "north-west")
  draw.rect(P(438, 678), P(982, 694), fill: rgb("#d9d9d9"), stroke: none)
  let ticks-bot = (5500, 13000, 19500, 26000, 32500, 39000, 45500, 52000, 58500)
  for i in range(ticks-bot.len()) {
    let x = 440 + (i + 0.1) * 55.5
    draw.content(P(x, 710), text(size: 7.5pt)[#(ticks-bot.at(i))], anchor: "center")
  }
  // 蓝色细线
  draw.line(P(950, 676), P(982, 676), stroke: 0.6pt + rgb("#1f3fb5"))
})
