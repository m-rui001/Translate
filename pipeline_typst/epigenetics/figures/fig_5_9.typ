// 图 5.9：胚乳中基因组印记调控的不同模型（母源表达 / 父源表达）
// 纯矢量重绘：中央细胞（母源）与精子（父源）中配子印记的建立。
#set page(width: 13cm, height: (13 * 1110 / 1510) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 1110
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let cyan = rgb("#5bbcd6")
#let purple = rgb("#b04a9a")
#let c-dme = rgb("#f0cb14")
#let c-met1 = rgb("#509998")
#let c-rddm = rgb("#8a4a2a")
#let c-fis = rgb("#622767")
#let c-suvh = rgb("#2f8d44")
#let c-cmt3 = rgb("#8da8a3")
#let c-tf = rgb("#c2c6b6")

// 竖排中文标签
#let vtext(chars, size: 8.6pt, weight: "bold", fill: ink) = {
  chars.map(c => text(size: size, weight: weight, fill: fill, c)).join(linebreak())
}

// 面板边框
#let panel(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.1pt + ink)

// 基因：白色调控区 + 黑色编码区
#let gene(x0, x1, x2, yc) = {
  draw.rect(P(x0, yc - 10), P(x1, yc + 10), fill: white, stroke: 1.1pt + ink)
  draw.rect(P(x1, yc - 12), P(x2, yc + 12), fill: rgb("#141414"), stroke: 1.1pt + ink)
}

// 表观遗传修饰“针”
#let pin(x, ybar, heady, col, slant: 0) = {
  draw.line(P(x, ybar - 10), P(x + slant, heady + 7), stroke: 1.1pt + ink)
  draw.circle(P(x + slant, heady), radius: 8.5 * u, fill: col, stroke: 1.1pt + ink)
}

// 椭圆蛋白标签
#let oval(cx, cy, w, h, fill, label, tcol: white, size: 8pt) = {
  draw.circle(P(cx, cy), radius: (w * u / 2, h * u / 2), fill: fill, stroke: 1pt + ink)
  draw.content(P(cx, cy), text(size: size, weight: "bold", fill: tcol, label), anchor: "center")
}

// 抑制性染色质：T 形阻断
#let tstop(x, ybar, h: 24) = {
  draw.line(P(x, ybar - 12), P(x, ybar - 12 - h), stroke: 1.8pt + ink)
  draw.line(P(x - 14, ybar - 12 - h), P(x + 14, ybar - 12 - h), stroke: 1.8pt + ink)
}

//  aktiv transcription arrow
#let texpr(x, ybar, dx: 40) = {
  let pts = (P(x, ybar - 12), P(x, ybar - 34), P(x + dx, ybar - 34))
  draw.line(..pts, stroke: 1.8pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
}

// 弯曲/倾斜箭头
#let arr(x1, y1, x2, y2, col: ink, thick: 1.5pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: thick + col, mark: (end: "stealth", fill: col, scale: 0.75))
}

// 三个针的图例
#let pin-trio(yhead, ystem, col) = {
  for x in (1085, 1117, 1149) {
    draw.line(P(x, ystem), P(x, yhead + 7), stroke: 1.1pt + ink)
    draw.circle(P(x, yhead), radius: 8.5 * u, fill: col, stroke: 1.1pt + ink)
  }
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左侧竖排分组标签 =====
  draw.content(P(140, 200), vtext(("母", "源", "表", "达"), size: 11pt), anchor: "center")
  draw.content(P(140, 600), vtext(("父", "源", "表", "达"), size: 11pt), anchor: "center")
  for (cy, s) in ((105, ("中", "央", "细", "胞")), (300, ("精", "子", "细", "胞")), (500, ("中", "央", "细", "胞")), (700, ("精", "子", "细", "胞"))) {
    draw.content(P(193, cy), vtext(s, size: 8.6pt), anchor: "center")
  }

  // ================= 母源表达：2 个模型 =================
  // 面板 1：中央细胞，DME 去甲基化 → 表达
  panel(225, 11, 631, 195)
  oval(275, 118, 74, 38, c-dme, "DME", tcol: ink, size: 8.6pt)
  gene(290, 500, 610, 178)
  for x in (360, 395, 430, 465) { pin(x, 178, 126, cyan, slant: -12) }
  arr(314, 128, 378, 142)
  tstop(520, 178)

  // 面板 2：中央细胞（干净等位基因）→ 表达
  panel(648, 11, 1048, 195)
  gene(710, 905, 1015, 178)
  texpr(920, 178, dx: 40)

  // 面板 3（母源）：精子细胞，MET1 甲基化 → 沉默
  panel(225, 215, 631, 388)
  oval(275, 286, 86, 38, c-met1, "MET1", size: 8.4pt)
  gene(290, 500, 610, 348)
  for x in (360, 395, 430, 465) { pin(x, 348, 292, cyan) }
  arr(314, 296, 352, 302)
  tstop(520, 348)

  // 面板 4（母源）：精子细胞，RdDM 甲基化 → 沉默
  panel(648, 215, 1048, 388)
  oval(698, 286, 78, 40, c-rddm, "RdDM", size: 8.4pt)
  draw.content(P(760, 262), text(size: 10pt, weight: "bold", fill: ink)[？], anchor: "center")
  gene(710, 905, 1015, 348)
  for x in (760, 795, 830, 865) { pin(x, 348, 292, cyan) }
  tstop(920, 348)

  // ================= 父源表达：3 个模型 =================
  // 面板 5（父源）：中央细胞，DME + SUVH/CMT3 → 沉默
  panel(225, 412, 631, 590)
  oval(275, 522, 74, 38, c-dme, "DME", tcol: ink, size: 8.6pt)
  oval(445, 462, 88, 78, c-fis, [FIS\ PRC2], size: 6pt)
  oval(535, 462, 90, 38, c-suvh, "SUVH", size: 6.8pt)
  oval(584, 505, 90, 36, rgb("#9db5b0"), "CMT3", tcol: ink, size: 6.8pt)
  gene(290, 500, 610, 580)
  for x in (348, 380, 412, 438) { pin(x, 580, 528, cyan, slant: -10) }
  for x in (462, 495) { pin(x, 580, 552, purple) }
  arr(314, 532, 360, 548)
  arr(514, 484, 490, 548)
  tstop(520, 580)

  // 面板 6（父源）：中央细胞，TF 招募 FIS-PRC2 → 沉默
  panel(648, 412, 1058, 590)
  oval(694, 462, 88, 78, c-fis, [FIS\ PRC2], size: 6pt)
  draw.circle(P(763, 480), radius: 20 * u, fill: c-tf, stroke: 1pt + ink)
  draw.content(P(763, 480), text(size: 8pt, weight: "bold", fill: ink)[TF], anchor: "center")
  gene(710, 905, 1015, 580)
  for x in (745, 775, 805, 835, 865) { pin(x, 580, 538, purple) }
  arr(768, 500, 792, 528)
  tstop(920, 580)

  // 面板 7（父源）：中央细胞，FIS-PRC2 维持 → 沉默
  panel(1078, 412, 1488, 590)
  oval(1124, 462, 88, 78, c-fis, [FIS\ PRC2], size: 6pt)
  draw.content(P(1270, 452), text(size: 8.6pt, weight: "bold", fill: ink)[维持], anchor: "center")
  gene(1135, 1325, 1440, 580)
  for x in (1176, 1204, 1232, 1260, 1288) { pin(x, 580, 538, purple) }
  arr(1142, 492, 1172, 528)
  tstop(1340, 580)

  // 面板 8（父源）：精子细胞，MET1 甲基化 → 表达
  panel(225, 614, 630, 782)
  oval(275, 690, 86, 38, c-met1, "MET1", size: 8.4pt)
  gene(290, 500, 610, 752)
  for x in (360, 395, 430, 465) { pin(x, 752, 700, cyan) }
  arr(314, 700, 352, 706)
  texpr(520, 752, dx: 38)

  // 面板 9（父源）：精子细胞，无甲基化 → 表达
  panel(648, 614, 1058, 782)
  gene(710, 905, 1015, 752)
  texpr(920, 752, dx: 38)

  // 面板 10（父源）：精子细胞，去除抑制性修饰 → 表达
  panel(1078, 614, 1488, 782)
  draw.content(P(1122, 700), text(size: 8.6pt, weight: "bold", fill: ink)[去除], anchor: "center")
  arr(1148, 732, 1200, 728)
  for (x, hy) in ((1230, 692), (1260, 684), (1290, 696), (1318, 706)) { pin(x, 752, hy, purple, slant: -14) }
  gene(1135, 1325, 1440, 752)
  texpr(1340, 752, dx: 38)

  // ================= 右上图例 =================
  draw.circle(P(1110, 100), radius: 20 * u, fill: c-tf, stroke: 1pt + ink)
  draw.content(P(1110, 100), text(size: 8pt, weight: "bold", fill: ink)[TF], anchor: "center")
  draw.content(P(1150, 84), text(size: 8.2pt, fill: ink)[转录因子], anchor: "west")
  draw.content(P(1150, 116), text(size: 8.2pt, fill: ink)[FIS-PRC2 招募因子], anchor: "west")
  pin-trio(180, 220, cyan)
  draw.content(P(1220, 190), text(size: 8.2pt, fill: ink)[DNA 甲基化], anchor: "west")
  pin-trio(258, 300, purple)
  draw.content(P(1160, 252), text(size: 6.8pt, fill: ink)[H3K27me3 /], anchor: "west")
  draw.content(P(1160, 284), text(size: 6.8pt, fill: ink)[H3K27me3 + H3K9me2], anchor: "west")
  draw.content(P(1160, 316), text(size: 6.8pt, fill: ink)[+ CHG DNA 甲基化], anchor: "west")

  // ================= 底部图例 =================
  oval(270, 846, 78, 38, c-dme, "DME", tcol: ink, size: 8.2pt)
  draw.content(P(350, 846), text(size: 8.6pt, fill: ink)[DEMETER], anchor: "west")
  oval(270, 925, 102, 38, c-met1, "MET1", size: 8pt)
  draw.content(P(350, 925), text(size: 8.6pt, fill: ink)[DNA 甲基转移酶 1（MET1）], anchor: "west")
  oval(270, 1008, 90, 40, c-rddm, "RdDM", size: 8pt)
  draw.content(P(350, 994), text(size: 8.4pt, fill: ink)[RNA 指导的 DNA 甲基化], anchor: "west")
  draw.content(P(350, 1024), text(size: 8.4pt, fill: ink)[途径（RdDM）], anchor: "west")

  oval(880, 846, 102, 38, c-suvh, "SUVH", size: 8pt)
  draw.content(P(960, 846), text(size: 8.6pt, fill: ink)[SU(VAR)3-9 同源蛋白], anchor: "west")
  oval(880, 925, 100, 36, rgb("#9db5b0"), "CMT3", tcol: ink, size: 8pt)
  draw.content(P(960, 925), text(size: 8.6pt, fill: ink)[染色质甲基化酶 3（CMT3）], anchor: "west")
  oval(880, 1008, 104, 88, c-fis, [FIS\ PRC2], size: 6.8pt)
  draw.content(P(950, 990), text(size: 8.2pt, fill: ink)[受精非依赖种子], anchor: "west")
  draw.content(P(950, 1022), text(size: 7.4pt, fill: ink)[Polycomb 抑制复合物 2（FIS-PRC2）], anchor: "west")
})
