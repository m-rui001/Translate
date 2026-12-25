// 图 8.1：正常细胞与癌细胞中 DNA 甲基化格局比较（CpG 岛/基因区/重复序列）
#set page(width: 13cm, height: (13 * 539 / 1400) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1400
#let H = 539
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let red = rgb("#d82020")

// 棒棒糖（甲基化标记）：filled=true 实心黑，否则空心
#let lolli(x, y, filled, r: 9) = {
  draw.line(P(x, y), P(x, y - 24), stroke: 2pt + ink)
  draw.circle(P(x, y - 24), radius: r * u, fill: if filled { ink } else { white }, stroke: 2pt + ink)
}

// 彩色注释框
#let tag(x1, x2, y1, y2, fill-col, label, tcol: ink, tsize: 8pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill-col, stroke: 1pt + rgb("#555555"))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: tsize, fill: tcol, label), anchor: "center")
}

// 红色 T 形（甲基化获得/丧失）
#let rT(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2), stroke: 4pt + red)
  draw.line(P(x - 16, y1), P(x + 16, y1), stroke: 4pt + red)
}

// 转录箭头（折线）
#let tarrow(x, y0, ytop, x2) = {
  draw.line(P(x, y0), P(x, ytop), P(x2, ytop), stroke: (paint: ink, thickness: 3pt), mark: (end: "stealth", scale: 1.1, fill: ink))
}

// 粗向下箭头
#let darr(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2), stroke: (paint: ink, thickness: 3.4pt), mark: (end: "stealth", scale: 1.1, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 正常细胞 =================
  draw.content(P(88, 62), text(size: 9.3pt, "正常细胞"), anchor: "center")
  draw.line(P(200, 88), P(1395, 88), stroke: 3pt + ink)
  // 启动子转录箭头
  tarrow(640, 88, 18, 700)

  // 棒棒糖（实心=甲基化，空心=未甲基化）
  let n_filled = (255, 270, 630, 648, 668, 750, 770, 792, 822, 880, 905, 1230, 1250, 1285, 1310)
  let n_open = (430, 448, 495, 512, 528, 545, 562, 580, 600, 620, 680, 700, 720, 740, 840, 860, 882, 900,
                1005, 1025, 1045, 1065, 1085, 1105, 1130, 1155, 1180, 1200, 1265, 1330, 1360)
  for x in n_filled { lolli(x, 88, true) }
  for x in n_open { lolli(x, 88, false) }
  // 红色 T 形（高甲基化位点）
  rT(300, 60, 88)
  rT(1010, 60, 88)
  rT(1220, 60, 88)
  rT(1315, 60, 88)

  // 注释框
  draw.rect(P(250, 98), P(360, 144), fill: rgb("#4a72b8"), stroke: 1pt + rgb("#555555"))
  draw.content(P(305, 111), text(size: 6.4pt, fill: white, "重复序列"), anchor: "center")
  draw.content(P(305, 131), text(size: 4.4pt, fill: white, "LINE-1"), anchor: "center")
  tag(420, 485, 136, 162, rgb("#d8d8d8"), "岸区", tsize: 7.6pt)
  tag(500, 610, 102, 134, rgb("#c8e0b8"), "启动子", tsize: 7.6pt)
  tag(498, 610, 138, 168, rgb("#c83232"), "CpG 岛", tcol: white, tsize: 7.2pt)
  tag(645, 735, 102, 134, rgb("#e0d0e8"), "基因区", tsize: 6.8pt)
  tag(740, 850, 102, 134, rgb("#c8d8e8"), "基因间区", tsize: 6.8pt)
  tag(742, 1035, 140, 168, rgb("#e8c8c8"), "CpG 贫乏区", tsize: 7.4pt)
  tag(850, 930, 102, 134, rgb("#e8c8a8"), "增强子", tsize: 6.8pt)
  tag(940, 1040, 102, 134, rgb("#c8e0b8"), "启动子", tsize: 7.6pt)
  tag(1085, 1170, 102, 134, rgb("#e0d0e8"), "基因区", tsize: 6.8pt)
  tag(1200, 1395, 102, 134, rgb("#3a3a3a"), "近着丝粒重复序列", tcol: white, tsize: 6.2pt)

  // ================= 癌细胞 =================
  draw.content(P(95, 285), text(size: 9.3pt, "癌细胞"), anchor: "center")
  draw.line(P(200, 290), P(1395, 290), stroke: 3pt + ink)
  // 转录箭头
  tarrow(290, 290, 210, 355)
  tarrow(1010, 290, 210, 1075)
  tarrow(1260, 290, 215, 1315)

  let c_filled = (495, 510, 525, 540, 560, 575, 590, 760, 780, 800, 1035, 1055, 1080, 1100, 1120, 1140)
  let c_open = (255, 275, 425, 448, 650, 670, 690, 830, 855, 880, 900, 915, 935, 955, 975, 1000, 1020,
                1175, 1195, 1215, 1255, 1280, 1310, 1330, 1350)
  for x in c_filled { lolli(x, 290, true) }
  for x in c_open { lolli(x, 290, false) }
  // 红色 T 形（去甲基化）
  rT(610, 215, 290)

  // 文字与下方结果
  draw.content(P(295, 326), text(size: 6.8pt, "转座元件"), anchor: "center")
  draw.content(P(295, 356), text(size: 6.8pt, "重新激活"), anchor: "center")
  draw.content(P(650, 326), text(size: 6.8pt, "异常基因沉默"), anchor: "center")
  draw.content(P(650, 356), text(size: 6.8pt, "（如抑癌基因）"), anchor: "center")
  draw.content(P(1035, 326), text(size: 6.8pt, "异常基因激活"), anchor: "center")
  draw.content(P(1035, 356), text(size: 6.8pt, "（如癌基因）"), anchor: "center")
  draw.content(P(1295, 326), text(size: 6.8pt, "异染色质"), anchor: "center")
  draw.content(P(1295, 356), text(size: 6.8pt, "丢失"), anchor: "center")

  darr(295, 392, 436)
  darr(760, 392, 436)
  darr(1025, 392, 436)
  darr(1290, 392, 436)

  draw.content(P(300, 462), text(size: 9.3pt, weight: "bold", "基因组"), anchor: "center")
  draw.content(P(300, 498), text(size: 9.3pt, weight: "bold", "不稳定性"), anchor: "center")
  draw.content(P(900, 478), text(size: 9.3pt, weight: "bold", "肿瘤进展"), anchor: "center")
  draw.content(P(1300, 462), text(size: 9.3pt, weight: "bold", "染色体"), anchor: "center")
  draw.content(P(1300, 498), text(size: 9.3pt, weight: "bold", "不稳定性"), anchor: "center")
})
