// 图 6.6：RNA 指导的 DNA 甲基化（RdDM）途径示意图
// 全 CeTZ 重绘（简化示意），保留全部蛋白/复合物名称与三个阶段的划分。
#set page(width: 13cm, height: (13 * 712 / 1401) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1401
#let H = 712
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let dark = rgb("#2f3b4a")
#let arrow-col = rgb("#3a4a5a")

// ===== 配色 =====
#let red-m = rgb("#d94b3a")
#let red-m-edge = rgb("#8a2a1e")
#let rna-red = rgb("#c0392b")
#let dna-blu = rgb("#3a5fa8")
#let orange = rgb("#e05a3a")
#let orange-l = rgb("#e8734a")
#let green-p = rgb("#9cc97a")
#let green-e = rgb("#4a7a3a")
#let teal = rgb("#7fc4b8")
#let teal-e = rgb("#3a8a7a")
#let yellow-p = rgb("#e8d67a")
#let yellow-e = rgb("#a89a4a")
#let cyto = rgb("#8fc4d8")
#let cyto-e = rgb("#3a6a85")
#let brown = rgb("#a8683a")
#let tuple-rmd = (fill: rgb("#f0b46a"), edge: rgb("#b87a3a"))

// ===== 通用图元 =====
// 甲基化标记：rna 圆形、dna 六边形、his 方形
#let mmark(x, y, kind, r: 11) = {
  let c = red-m
  let e = red-m-edge
  if kind == "rna" {
    draw.circle(P(x, y), radius: r * u, fill: c, stroke: 1.2pt + e)
  } else if kind == "dna" {
    let pts = ()
    for i in range(6) {
      let a = 60deg * i + 30deg
      pts.push(P(x + r * calc.cos(a), y + r * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: c, stroke: 1.2pt + e)
  } else {
    draw.rect(P(x - r * 0.9, y - r * 0.9), P(x + r * 0.9, y + r * 0.9), fill: c, stroke: 1.2pt + e, radius: 0.04)
  }
  draw.content(P(x, y), text(size: 8pt, fill: white, weight: "bold", "M"), anchor: "center")
}

// 椭圆
#let ell(x, y, rx, ry, fill, edge, lab: "", tsize: 8pt, tcol: ink, rot: 0deg) = {
  draw.circle(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: 1.5pt + edge)
  if lab != "" {
    draw.content(P(x, y), text(size: tsize, fill: tcol, weight: "bold", rotate(rot, reflow: true, lab)), anchor: "center")
  }
}

// 竖直柱状蛋白
#let cyl(x, ytop, ybot, w, fill, edge, lab: "", tsize: 7.6pt) = {
  draw.rect(P(x - w / 2, ytop), P(x + w / 2, ybot), fill: fill, stroke: 1.4pt + edge, radius: 0.08)
  draw.circle(P(x, ytop + 4), radius: ((w / 2 - 1) * u, 4.5 * u), fill: rgb("#d8eef8"), stroke: 1pt + edge)
  if lab != "" {
    draw.content(P(x, (ytop + ybot) / 2 + 2), text(size: tsize, fill: ink, weight: "bold", rotate(-90deg, reflow: true, lab)), anchor: "center")
  }
}

// 核小体圆柱
#let nuc-cyl(x, y, r) = {
  draw.circle(P(x, y), radius: r * u, fill: rgb("#b9c6d6"), stroke: 1.4pt + rgb("#6a7a8c"))
  draw.circle(P(x - r * 0.1, y - r * 0.1), radius: (r * 0.72 * u, r * 0.72 * u), fill: rgb("#d6dfe9"), stroke: 1pt + rgb("#8a99aa"))
  // DNA 缠绕带
  draw.bezier(P(x - r * 0.95, y - r * 0.25), P(x - r * 0.3, y - r * 0.95), P(x + r * 0.4, y + r * 0.95), P(x + r * 0.95, y + r * 0.2),
    stroke: 3pt + dna-blu)
}

// DNA 双螺旋（贯穿全图的蓝色双线）
#let helix(x0, x1, y, amp: 6, wl: 22, lw: 1.7pt) = {
  let a = ()
  let b = ()
  let n = int((x1 - x0) / 2)
  for i in range(n + 1) {
    let x = x0 + (x1 - x0) * i / n
    let ph = (x - x0) / wl * 360deg
    a.push(P(x, y - amp * calc.sin(ph)))
    b.push(P(x, y + amp * calc.sin(ph)))
  }
  draw.line(..a, stroke: lw + dna-blu)
  draw.line(..b, stroke: lw + dna-blu)
}

// 短双链 RNA（红色梯状）
#let dsrna(x0, y, len: 44, amp: 3, wl: 12, lw: 2pt, rung: true) = {
  let a = ()
  let b = ()
  let n = int(len / 2)
  for i in range(n + 1) {
    let x = x0 + len * i / n
    let ph = (x - x0) / wl * 360deg
    a.push(P(x, y - amp * calc.sin(ph)))
    b.push(P(x, y + amp * calc.sin(ph)))
  }
  draw.line(..a, stroke: lw + rna-red)
  draw.line(..b, stroke: lw + rna-red)
  if rung {
    for i in range(1, int(len / 6)) {
      let x = x0 + len * i / int(len / 6)
      draw.line(P(x, y - amp), P(x, y + amp), stroke: 1pt + rna-red)
    }
  }
}

// 曲线箭头
#let carrow(pts, col: arrow-col, lw: 2.4pt, scale: 0.75) = {
  draw.bezier(..pts, stroke: lw + col, mark: (end: "stealth", scale: scale, fill: col))
}

// 阶段双向箭头
#let stage-arrow(x0, x1, y, lab, tsize: 8.6pt) = {
  draw.line(P(x0, y), P(x1, y), stroke: 2.4pt + dark,
    mark: (start: "stealth", end: "stealth", scale: 0.75, fill: dark))
  draw.content(P((x0 + x1) / 2, y + 22), text(size: tsize, fill: ink, lab), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 图例 =====================
  draw.rect(P(17, 20), P(253, 128), fill: none, stroke: 1.3pt + rgb("#555555"))
  mmark(40, 45, "rna", r: 10)
  draw.content(P(62, 45), text(size: 8.6pt, fill: ink, "RNA 甲基化"), anchor: "west")
  mmark(40, 72, "dna", r: 10)
  draw.content(P(62, 72), text(size: 8.6pt, fill: ink, "DNA 甲基化"), anchor: "west")
  mmark(40, 100, "his", r: 10)
  draw.content(P(62, 100), text(size: 8.6pt, fill: ink, "组蛋白甲基化"), anchor: "west")

  // ===================== DNA 双螺旋（全图基线 y=462） =====================
  helix(0, 1401, 462, amp: 6, wl: 24)

  // ===================== 阶段 1：Pol IV 依赖的 siRNA 生物发生 =====================
  // 左侧核小体与组蛋白甲基化
  nuc-cyl(140, 430, 34)
  draw.line(P(108, 372), P(130, 400), stroke: 2pt + rgb("#7a8a9a"))
  mmark(102, 362, "his", r: 10)

  // SHH1
  draw.rect(P(193, 492), P(280, 548), fill: orange-l, stroke: 1.5pt + rgb("#a84a2a"), radius: 0.08)
  draw.content(P(236, 520), text(size: 8.6pt, fill: ink, weight: "bold", "SHH1"), anchor: "center")
  // SHH1 指向核小体的弧形箭头
  carrow((P(198, 500), P(180, 494), P(168, 482), P(174, 470)), lw: 2.2pt, scale: 0.65)

  // Pol IV 复合物（橙色多亚基团块）
  ell(308, 425, 66, 33, orange, rgb("#a83a20"))
  for (cx, cy, rr) in ((242, 402, 19), (247, 448, 16), (282, 460, 18), (328, 464, 17), (362, 444, 18), (358, 404, 18)) {
    draw.circle(P(cx, cy), radius: rr * u, fill: orange, stroke: 1.4pt + rgb("#a83a20"))
  }
  draw.content(P(310, 427), text(size: 8.8pt, fill: ink, weight: "bold", "Pol IV"), anchor: "center")

  // CLSY1
  ell(315, 330, 42, 48, rgb("#ece2cc"), rgb("#b8a98a"), lab: "CLSY1", tsize: 8.6pt)
  // RDR2
  ell(422, 370, 34, 19, rgb("#e9b7c4"), rgb("#b06a82"), lab: "RDR2", tsize: 8.2pt)
  draw.line(P(352, 362), P(392, 366), stroke: 2pt + rgb("#b06a82"))
  draw.line(P(358, 400), P(392, 386), stroke: 2pt + rgb("#b06a82"))

  // Pol IV 转录本（红色波浪短链，5′ 端）
  let tr1 = ()
  for i in range(12) {
    let x = 372 + i * 6.2
    let y = 412 - i * 4.4 + 3.5 * calc.sin(i * 60deg)
    tr1.push(P(x, y))
  }
  draw.line(..tr1, stroke: 2.4pt + rna-red)
  draw.content(P(440, 305), text(size: 7.8pt, fill: ink, "Pol IV 转录本"), anchor: "west")
  draw.content(P(470, 345), text(size: 7.8pt, fill: ink, "5′"), anchor: "west")

  // 上方红色双链 RNA（dsRNA）
  dsrna(285, 222, len: 168, amp: 6, wl: 24, lw: 2.2pt)
  // RDR2/CLSY1 → dsRNA 的弧形箭头
  carrow((P(345, 292), P(350, 270), P(360, 250), P(372, 236)), lw: 2.4pt, scale: 0.75)

  // 阶段 1 转录方向
  draw.line(P(412, 566), P(228, 566), stroke: 2.4pt + rgb("#7a8aa5"), mark: (end: "stealth", scale: 0.7, fill: rgb("#7a8aa5")))
  draw.content(P(318, 588), text(size: 8.4pt, fill: ink, "转录方向"), anchor: "center")

  // ===================== 阶段 2：切割、甲基化、AGO4 装载 =====================
  // 切割箭头 + DCL3
  carrow((P(440, 180), P(480, 165), P(520, 148), P(560, 132)), lw: 2.6pt, scale: 0.8)
  draw.content(P(468, 100), text(size: 8.6pt, fill: ink, "切割"), anchor: "center")
  ell(522, 163, 38, 19, yellow-p, yellow-e, lab: "DCL3", tsize: 8.2pt)

  // 三条 siRNA 双链
  for i in range(3) {
    dsrna(585, 82 + i * 22, len: 42, amp: 2.6, wl: 11, lw: 1.9pt)
  }

  // 甲基化箭头 + HEN1
  carrow((P(640, 128), P(680, 118), P(720, 106), P(755, 95)), lw: 2.6pt, scale: 0.8)
  draw.content(P(668, 72), text(size: 8.6pt, fill: ink, "甲基化"), anchor: "center")
  ell(705, 128, 34, 19, yellow-p, yellow-e, lab: "HEN1", tsize: 8.2pt)

  // 三条甲基化的 siRNA（两端带 M）
  for i in range(3) {
    let y = 38 + i * 35
    dsrna(795, y, len: 46, amp: 2.6, wl: 11, lw: 1.9pt)
    mmark(786, y, "rna", r: 9.5)
    mmark(849, y, "rna", r: 9.5)
  }

  // 甲基化 siRNA → AGO4
  carrow((P(878, 78), P(910, 88), P(940, 100), P(968, 112)), lw: 2.6pt, scale: 0.8)
  // AGO4（上）
  ell(1024, 138, 50, 30, teal, teal-e)
  draw.content(P(1024, 150), text(size: 8.8pt, fill: ink, weight: "bold", "AGO4"), anchor: "center")
  dsrna(1000, 118, len: 38, amp: 2.2, wl: 10, lw: 1.8pt)
  mmark(1045, 118, "rna", r: 8.5)
  // AGO4 向下
  carrow((P(1024, 170), P(1024, 205), P(1004, 240), P(996, 280)), lw: 2.6pt, scale: 0.8)

  // ===================== Pol V 转录与从头甲基化 =====================
  // Pol V 复合物（绿色）
  ell(740, 448, 68, 36, green-p, green-e)
  for (cx, cy, rr) in ((668, 432, 20), (676, 470, 18), (712, 482, 19), (762, 482, 19), (796, 458, 20), (786, 420, 18)) {
    draw.circle(P(cx, cy), radius: rr * u, fill: green-p, stroke: 1.4pt + green-e)
  }
  draw.content(P(738, 450), text(size: 8.8pt, fill: ink, weight: "bold", "Pol V"), anchor: "center")

  // DRD1、DMS3（橙色竖椭圆）
  ell(560, 443, 21, 31, rgb("#e8a23a"), rgb("#a86a1a"), lab: "DRD1", tsize: 7.6pt, rot: -90deg)
  ell(600, 463, 20, 31, rgb("#e8a23a"), rgb("#a86a1a"), lab: "DMS3", tsize: 7.6pt, rot: -90deg)

  // RDM1（三个）
  ell(598, 386, 32, 17, tuple-rmd.fill, tuple-rmd.edge, lab: "RDM1", tsize: 8pt)
  ell(815, 336, 27, 15, tuple-rmd.fill, tuple-rmd.edge, lab: "RDM1", tsize: 8pt)
  ell(1002, 425, 30, 17, tuple-rmd.fill, tuple-rmd.edge, lab: "RDM1", tsize: 8pt)

  // MORC6
  draw.content(P(706, 530), text(size: 7.6pt, fill: ink, "MORC6"), anchor: "center")
  draw.line(P(660, 502), P(688, 520), stroke: 1.3pt + ink)

  // SUVH2/9 两个柱状蛋白
  cyl(642, 512, 618, 28, cyto, cyto-e, lab: "SUVH2/9")
  cyl(875, 512, 618, 28, cyto, cyto-e, lab: "SUVH2/9")
  mmark(642, 495, "dna", r: 10)
  mmark(875, 495, "dna", r: 10)

  // KTF1
  ell(838, 452, 25, 22, rgb("#cfd6dc"), rgb("#88949c"), lab: "KTF1", tsize: 8pt)

  // CTD（Pol V 的绿色尾巴）与 AGO4、DRM2
  draw.bezier(P(790, 420), P(812, 402), P(836, 392), P(858, 380), stroke: 3pt + rgb("#3a9a4a"))
  draw.bezier(P(838, 440), P(850, 425), P(856, 405), P(860, 388), stroke: 3pt + rgb("#3a9a4a"))
  draw.content(P(778, 384), text(size: 7.6pt, fill: ink, "CTD"), anchor: "center")

  // AGO4（下）
  ell(890, 378, 40, 27, teal, teal-e)
  draw.content(P(890, 388), text(size: 8.6pt, fill: ink, weight: "bold", "AGO4"), anchor: "center")
  dsrna(870, 360, len: 34, amp: 2.2, wl: 10, lw: 1.8pt)
  mmark(912, 354, "rna", r: 8.5)
  // DRM2
  ell(880, 285, 38, 38, brown, rgb("#6e3f1e"))
  draw.content(P(880, 285), text(size: 8.8pt, fill: white, weight: "bold", "DRM2"), anchor: "center")

  // 虚线弧形箭头（DRM2 与 AGO4 的反馈/甲基化偶联）
  draw.bezier(P(917, 278), P(960, 292), P(966, 318), P(944, 342),
    stroke: (paint: ink, thickness: 1.6pt, dash: "dashed"), mark: (end: "stealth", scale: 0.6, fill: ink))
  draw.bezier(P(890, 405), P(884, 432), P(878, 458), P(877, 482),
    stroke: (paint: ink, thickness: 1.6pt, dash: "dashed"), mark: (end: "stealth", scale: 0.6, fill: ink))

  // 阶段 2 转录方向
  draw.line(P(818, 548), P(668, 548), stroke: 2.4pt + rgb("#7a8aa5"), mark: (end: "stealth", scale: 0.7, fill: rgb("#7a8aa5")))
  draw.content(P(742, 570), text(size: 8.4pt, fill: ink, "转录方向"), anchor: "center")

  // Pol V 转录本（绿色长链）
  let tr2 = ()
  for i in range(60) {
    let x = 936 + i * 7.6
    let y = 381 - (x - 936) * 0.13 + 4 * calc.sin((x - 936) / 28 * 360deg)
    tr2.push(P(x, y))
  }
  draw.line(..tr2, stroke: 2.8pt + rgb("#3a9a4a"))
  draw.content(P(1388, 352), text(size: 7.8pt, fill: ink, "5′"), anchor: "center")
  draw.content(P(985, 316), text(size: 8.2pt, fill: ink, "Pol V 转录本"), anchor: "west")

  // ===================== 阶段 3：染色质改变 =====================
  // IDN2–IDP 复合物（三个蓝色小球）
  for (cx, cy) in ((1162, 338), (1184, 352), (1160, 368)) {
    draw.circle(P(cx, cy), radius: 19 * u, fill: rgb("#4a90c8"), stroke: 1.4pt + rgb("#2a5a85"))
  }
  draw.content(P(1125, 280), text(size: 8.2pt, fill: ink, "IDN2–IDP 复合物"), anchor: "west")
  draw.line(P(1182, 296), P(1172, 318), stroke: 1.4pt + ink)

  // SWI/SNF 复合物（紫红色六边形团簇）
  draw.content(P(1048, 394), text(size: 8pt, fill: ink, "SWI/SNF"), anchor: "west")
  draw.content(P(1048, 417), text(size: 8pt, fill: ink, "复合物"), anchor: "west")
  for (cx, cy) in ((1185, 400), (1210, 387), (1212, 415), (1235, 400), (1237, 428)) {
    let pts = ()
    for i in range(6) {
      let a = 60deg * i + 30deg
      pts.push(P(cx + 14 * calc.cos(a), cy + 14 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#a85a6a"), stroke: 1.2pt + rgb("#6a2f3e"))
  }

  // HDA6
  ell(1100, 514, 28, 28, rgb("#8a6ab5"), rgb("#4a2f6a"))
  draw.content(P(1100, 514), text(size: 8.2pt, fill: white, weight: "bold", "HDA6"), anchor: "center")

  // 右侧核小体
  nuc-cyl(1262, 442, 28)
  nuc-cyl(1306, 432, 28)
  nuc-cyl(1350, 450, 28)

  // 柱状染色质修饰蛋白
  cyl(1245, 472, 570, 28, rgb("#cfe6f4"), cyto-e)
  cyl(1328, 465, 563, 28, rgb("#cfe6f4"), cyto-e)
  cyl(1382, 445, 543, 26, rgb("#cfe6f4"), cyto-e)
  draw.content(P(1205, 590), text(size: 8pt, fill: ink, "SUVH4/5/6"), anchor: "center")
  draw.content(P(1352, 588), text(size: 8pt, fill: ink, "UBP26"), anchor: "center")
  draw.content(P(1398, 402), text(size: 8pt, fill: ink, "JMJ14"), anchor: "east")

  // 右侧甲基化标记：DNA 甲基化（六边形）与组蛋白甲基化（方形）
  mmark(1145, 505, "dna", r: 10)
  mmark(1180, 525, "dna", r: 10)
  mmark(1215, 505, "dna", r: 10)
  draw.line(P(1145, 493), P(1146, 474), stroke: 1.4pt + ink)
  draw.line(P(1180, 513), P(1178, 490), stroke: 1.4pt + ink)
  draw.line(P(1215, 493), P(1212, 474), stroke: 1.4pt + ink)
  mmark(1250, 400, "his", r: 10)
  mmark(1310, 392, "his", r: 10)
  mmark(1340, 422, "his", r: 10)
  mmark(1388, 470, "his", r: 10)
  draw.line(P(1250, 412), P(1256, 428), stroke: 1.4pt + ink)
  draw.line(P(1310, 404), P(1310, 422), stroke: 1.4pt + ink)
  draw.line(P(1340, 434), P(1334, 444), stroke: 1.4pt + ink)
  draw.line(P(1386, 482), P(1384, 497), stroke: 1.4pt + ink)

  // ===================== 底部阶段箭头 =====================
  stage-arrow(67, 510, 636, "Pol IV 依赖的 siRNA 生物发生")
  stage-arrow(545, 1050, 636, "Pol V 介导的从头甲基化")
  stage-arrow(1075, 1385, 636, "染色质改变")
})
