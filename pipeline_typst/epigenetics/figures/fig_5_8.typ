// 图 5.8：拟南芥 PHE1 与小鼠 Igf2/H19 的基因组印记机制比较
#set page(width: 13cm, height: (13 * 726 / 1400) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1400
#let H = 726
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let org1 = rgb("#f5c060")
#let org2 = rgb("#e8902a")
#let gra1 = rgb("#d0d0d0")
#let gra2 = rgb("#909090")
#let cy1 = rgb("#8ad8d8")
#let cy2 = rgb("#2a9a9a")

// 橙色基因盒
#let orange-box(x1, x2, y, label, tsize: 9pt) = {
  draw.rect(P(x1, y - 19), P(x2, y + 19), radius: 4 * u, fill: gradient.linear(org1, org2, angle: 0deg), stroke: 1.2pt + rgb("#a86a20"))
  draw.content(P((x1 + x2) / 2, y), text(size: tsize, weight: "bold", label), anchor: "center")
}

// 灰色调控盒
#let grey-box(x1, x2, y, label, tsize: 9.5pt) = {
  draw.rect(P(x1, y - 17), P(x2, y + 17), radius: 4 * u, fill: gradient.linear(gra1, gra2, angle: 90deg), stroke: 1.2pt + rgb("#666666"))
  draw.content(P((x1 + x2) / 2, y), text(size: tsize, weight: "bold", label), anchor: "center")
}

// 青色 CTCF 椭圆
#let ctcf(x, y) = {
  draw.circle(P(x, y), radius: (44 * u, 20 * u), fill: gradient.linear(cy1, cy2, angle: 90deg), stroke: 1.2pt + rgb("#1a7a7a"))
  draw.content(P(x, y), text(size: 8.6pt, weight: "bold", "CTCF"), anchor: "center")
}

// 红球（DNA 甲基化 / FIS / PRC2）
#let redball(x, y, r, label, tsize: 8pt) = {
  draw.circle(P(x, y), radius: r * u, fill: rgb("#d84030"), stroke: 1.2pt + rgb("#7a1a12"))
  draw.circle(P(x - r * 0.25, y - r * 0.25), radius: r * 0.45 * u, fill: rgb("#f08070"), stroke: none)
  if label != "" {
    draw.content(P(x, y), text(size: tsize, weight: "bold", fill: white, label), anchor: "center")
  }
}

// 启动子折线箭头
#let prom(x, y0, ytop, x2) = {
  draw.line(P(x, y0), P(x, ytop), P(x2, ytop), stroke: (paint: ink, thickness: 2pt), mark: (end: "stealth", scale: 0.8, fill: ink))
}

// 甲基化棒棒糖
#let lolli(x, ytop, ybot, col: rgb("#d84030")) = {
  draw.line(P(x, ytop), P(x, ybot), stroke: 2pt + ink)
  draw.circle(P(x, ytop), radius: 9 * u, fill: col, stroke: 1pt + rgb("#7a1a12"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  draw.content(P(150, 25), text(size: 11pt, weight: "bold", style: "italic", "拟南芥"), anchor: "center")
  draw.content(P(990, 25), text(size: 11pt, weight: "bold", "小鼠"), anchor: "center")

  // ================= 拟南芥（左） =================
  // 父源
  draw.line(P(8, 118), P(372, 118), stroke: 2.6pt + ink)
  orange-box(85, 240, 118, "PHE1")
  prom(95, 96, 60, 138)
  for x in (305, 330, 355) {
    lolli(x, 86, 118)
    draw.line(P(x - 9, 132), P(x + 12, 132), stroke: (paint: ink, thickness: 1.8pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  }
  draw.content(P(330, 160), text(size: 9pt)[串联重复序列], anchor: "center")

  // 母源
  draw.line(P(8, 300), P(372, 300), stroke: 2.6pt + ink)
  redball(35, 300, 22, "FIS", tsize: 8pt)
  orange-box(85, 240, 300, "PHE1")
  draw.circle(P(305, 300), radius: (44 * u, 11 * u), fill: gradient.linear(rgb("#8ab8e8"), rgb("#3a6ac0"), angle: 90deg), stroke: 1.2pt + ink)
  draw.content(P(305, 300), text(size: 9pt, "?"), anchor: "center")
  for x in (278, 302, 326) {
    draw.line(P(x - 9, 318), P(x + 10, 318), stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.55, fill: ink))
  }
  draw.content(P(305, 350), text(size: 9pt)[串联重复序列], anchor: "center")
  // 问号与向下箭头
  draw.line(P(215, 330), P(215, 360), stroke: (paint: ink, thickness: 2pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  draw.circle(P(215, 390), radius: 22 * u, fill: white, stroke: 2pt + ink)
  draw.content(P(215, 390), text(size: 11pt, "?"), anchor: "center")
  draw.line(P(215, 418), P(215, 458), stroke: (paint: ink, thickness: 2pt), mark: (end: "stealth", scale: 0.7, fill: ink))

  // 复合物（FIS–?–PHE1）
  for cx in (165, 330) {
    draw.bezier(P(cx - 120, 500), P(cx + 120, 480), P(cx - 70, 472), P(cx + 70, 512), stroke: 2.4pt + ink)
    // PHE1 蛋白（橙色弯月）
    draw.bezier(P(cx - 45, 575), P(cx + 40, 545), P(cx - 30, 630), P(cx + 55, 590), stroke: 22pt + org1)
    draw.bezier(P(cx - 45, 575), P(cx + 40, 545), P(cx - 30, 630), P(cx + 55, 590), stroke: 12pt + org2)
    redball(cx - 28, 512, 22, "FIS", tsize: 7.6pt)
    draw.circle(P(cx + 22, 512), radius: (34 * u, 12 * u), fill: gradient.linear(rgb("#8ab8e8"), rgb("#3a6ac0"), angle: 90deg), stroke: 1.2pt + ink)
    draw.content(P(cx + 22, 512), text(size: 8.6pt, "?"), anchor: "center")
  }
  draw.line(P(250, 588), P(200, 566), stroke: 1.4pt + ink)
  draw.content(P(268, 592), text(size: 9.5pt, style: "italic", "PHE1"), anchor: "center")

  // ================= 小鼠（右） =================
  // 父源
  draw.line(P(420, 118), P(1400, 118), stroke: 2.6pt + ink)
  grey-box(550, 640, 118, "DMR1", tsize: 7.2pt)
  orange-box(690, 785, 118, "IGF2")
  prom(700, 95, 58, 748)
  // 双斜线
  draw.line(P(1002, 132), P(1012, 104), stroke: 2pt + ink)
  draw.line(P(1012, 132), P(1022, 104), stroke: 2pt + ink)
  grey-box(1140, 1220, 118, "ICE", tsize: 9pt)
  orange-box(1228, 1284, 118, "H19", tsize: 9pt)
  // 甲基化棒棒糖
  for x in (1158, 1178, 1198, 1218) {
    draw.line(P(x, 136), P(x, 160), stroke: 2pt + ink)
    draw.circle(P(x, 162), radius: 9 * u, fill: rgb("#d84030"), stroke: 1pt + rgb("#7a1a12"))
  }
  ctcf(1110, 200)
  // 黑色叉号
  draw.line(P(1142, 155), P(1176, 192), stroke: 4pt + ink)
  draw.line(P(1142, 192), P(1176, 155), stroke: 4pt + ink)
  draw.content(P(500, 94), text(size: 9.5pt, "父源"), anchor: "center")

  // 母源
  draw.line(P(420, 300), P(1400, 300), stroke: 2.6pt + ink)
  grey-box(550, 640, 300, "DMR1", tsize: 7.2pt)
  orange-box(690, 785, 300, "IGF2")
  draw.line(P(1002, 314), P(1012, 286), stroke: 2pt + ink)
  draw.line(P(1012, 314), P(1022, 286), stroke: 2pt + ink)
  grey-box(1140, 1220, 300, "ICE", tsize: 9pt)
  orange-box(1228, 1284, 300, "H19", tsize: 9pt)
  prom(1240, 277, 240, 1288)
  ctcf(590, 350)
  ctcf(1195, 355)
  draw.content(P(500, 278), text(size: 9.5pt, "母源"), anchor: "center")

  // 向下箭头
  draw.line(P(940, 370), P(940, 442), stroke: (paint: ink, thickness: 3pt), mark: (end: "stealth", scale: 1.2, fill: ink))

  // ================= 下方染色质环 =================
  // 环状 DNA：上边 y=470，左边弧，下边 y=600
  draw.line(P(1180, 470), P(780, 470), stroke: 2.6pt + ink)
  draw.bezier(P(780, 470), P(770, 600), P(700, 470), P(700, 600), stroke: 2.6pt + ink)
  draw.line(P(780, 600), P(1180, 600), stroke: 2.6pt + ink)
  // 上边双斜线
  draw.line(P(895, 484), P(905, 456), stroke: 2pt + ink)
  draw.line(P(905, 484), P(915, 456), stroke: 2pt + ink)
  // 环上基因盒
  grey-box(1140, 1220, 470, "ICE", tsize: 9pt)
  orange-box(1228, 1284, 470, "H19", tsize: 9pt)
  prom(1240, 447, 410, 1288)
  grey-box(1125, 1210, 600, "DMR1", tsize: 7.2pt)
  orange-box(1022, 1112, 600, "IGF2", tsize: 9pt)
  // CTCF / PRC2
  ctcf(1195, 512)
  ctcf(1195, 562)
  redball(1112, 532, 32, "PRC2", tsize: 6.6pt)
  // 红色小叉
  draw.line(P(1026, 628), P(1048, 650), stroke: 3pt + rgb("#d84030"))
  draw.line(P(1026, 650), P(1048, 628), stroke: 3pt + rgb("#d84030"))
})
