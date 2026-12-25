// 专栏图 1.3：染色质构象捕获（Hi-C）流程与染色质三维组织（CeTZ 重绘 + 热图栅格保留）
// 原图 1511×873 px，坐标沿用原图像素（左上原点、y 向下）；中间 Hi-C 热图为原始实验数据渲染，直接保留。
#set page(width: 14cm, height: (14 * 873 / 1511) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1511
#let H = 873
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let fnt = ("Arial", "Noto Sans SC")
#let pt2px = 1 / (u * 28.3465)
#let ink = rgb("#1a1a1a")
#let blue = rgb("#1f4e9c")
#let org = rgb("#f08a24")
#let green = rgb("#8cc63f")
#let green-d = rgb("#3c7a1e")
#let grey = rgb("#a9a9a9")
#let grey-d = rgb("#6e6e6e")
#let purp = rgb("#a34c9c")
#let red = rgb("#e02020")
#let ltblue = rgb("#9fc5e8")

#let lbl(x, y, lines, size: 8.5pt, fill: ink, weight: "regular", anchor: "center") = {
  let ls = if type(lines) == array { lines } else { (lines,) }
  let n = ls.len()
  let lh = size / 1pt * 1.16 * pt2px
  for (i, l) in ls.enumerate() {
    draw.content(P(x, y + (i - (n - 1) / 2) * lh),
      text(font: fnt, size: size, fill: fill, weight: weight, l), anchor: anchor)
  }
}
#let rlbl(x, y, ang, body, size: 9pt, fill: ink, weight: "regular") = {
  draw.content(P(x, y), text(font: fnt, size: size, fill: fill, weight: weight, rotate(ang * 1deg, reflow: true, [#body])), anchor: "center")
}

// 蛋白复合物（核小体/交联蛋白）
#let prot(cx, cy) = {
  // 灰色亚基
  draw.circle(P(cx + 32, cy), radius: (40 * u, 27 * u), fill: grey, stroke: 1.2pt + grey-d)
  // 绿色亚基
  draw.circle(P(cx - 12, cy + 4), radius: (48 * u, 29 * u), fill: green, stroke: 1.4pt + green-d)
}

// 第一步/第二步：交叉的两条染色质纤维（蓝色与橙色）
#let strands(dx: 0, cuts: false, biotin: false) = {
  // 蓝色纤维：左上 → 绕过蛋白 → 左下
  draw.bezier(P(250 + dx, 128), P(252 + dx, 205), P(345 + dx, 205), P(360 + dx, 250), stroke: 7.5pt + blue)
  draw.bezier(P(360 + dx, 250), P(372 + dx, 300), P(340 + dx, 335), P(305 + dx, 350), stroke: 7.5pt + blue)
  // 橙色纤维：右上 → 绕过蛋白 → 右下
  draw.bezier(P(412 + dx, 128), P(408 + dx, 205), P(352 + dx, 222), P(344 + dx, 262), stroke: 7.5pt + org)
  draw.bezier(P(344 + dx, 262), P(338 + dx, 310), P(366 + dx, 330), P(384 + dx, 350), stroke: 7.5pt + org)
  if cuts {
    // 限制酶切点（两条斜切线 + 切口处紫色生物素）
    draw.line(P(262 + dx, 190), P(286 + dx, 214), stroke: 1.4pt + ink)
    draw.line(P(274 + dx, 184), P(298 + dx, 208), stroke: 1.4pt + ink)
    draw.line(P(350 + dx, 296), P(374 + dx, 320), stroke: 1.4pt + ink)
    draw.line(P(338 + dx, 302), P(362 + dx, 326), stroke: 1.4pt + ink)
    draw.circle(P(284 + dx, 212), radius: 5.5 * u, fill: purp, stroke: none)
    draw.circle(P(368 + dx, 320), radius: 5.5 * u, fill: purp, stroke: none)
  }
  if biotin {
    // 全部末端带上生物素
    draw.circle(P(250 + dx, 128), radius: 5.5 * u, fill: purp, stroke: none)
    draw.circle(P(412 + dx, 128), radius: 5.5 * u, fill: purp, stroke: none)
    draw.circle(P(305 + dx, 350), radius: 5.5 * u, fill: purp, stroke: none)
    draw.circle(P(384 + dx, 350), radius: 5.5 * u, fill: purp, stroke: none)
  }
}

// 小棒（DNA 片段）
#let bar(x0, x1, y, col) = {
  draw.line(P(x0, y), P(x1, y), stroke: 10pt + col)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框浅蓝底
  draw.rect(P(128, 8), P(1480, 862), fill: rgb("#e8f1fb"), stroke: none)
  draw.rect(P(122, 8), P(165, 862), fill: rgb("#6fa8dc"), stroke: none)
  draw.rect(P(185, 118), P(1440, 362), fill: white, stroke: none)
  draw.rect(P(185, 385), P(1440, 852), fill: white, stroke: none)

  // ================= 面板 a：Hi-C 实验流程 =================
  lbl(196, 40, "a", size: 11pt, weight: "bold")

  // 顶部步骤标题
  lbl(328, 70, "交联 DNA", size: 8.5pt, weight: "bold")
  lbl(552, 68, ("限制酶", "消化"), size: 8pt, weight: "bold")
  lbl(733, 68, ("末端补平", "并加生物素"), size: 7pt, weight: "bold")
  lbl(878, 70, "连接", size: 8.5pt, weight: "bold")
  lbl(1052, 68, ("纯化并打断 DNA", "生物素富集"), size: 6.8pt, weight: "bold")
  lbl(1310, 68, ("文库构建", "与测序"), size: 8pt, weight: "bold")
  // 步骤间箭头
  for (x0, x1) in ((412, 480), (637, 676), (804, 842), (925, 963), (1142, 1180)) {
    draw.line(P(x0, 70), P(x1, 70), stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.75, fill: ink))
  }

  // 步骤 1
  strands(dx: 0)
  prot(316, 246)
  // 步骤 2
  strands(dx: 248, cuts: true)
  prot(564, 246)
  // 步骤 3
  strands(dx: 425, biotin: true)
  prot(741, 246)
  // 步骤 4：连接成环
  draw.bezier(P(900, 160), P(942, 120), P(982, 190), P(977, 250), stroke: 7.5pt + org)
  draw.bezier(P(977, 250), P(972, 310), P(932, 350), P(897, 330), stroke: 7.5pt + org)
  draw.bezier(P(897, 330), P(852, 330), P(847, 250), P(867, 200), stroke: 7.5pt + blue)
  draw.bezier(P(867, 200), P(877, 175), P(887, 160), P(900, 160), stroke: 7.5pt + blue)
  prot(922, 246)
  draw.circle(P(900, 160), radius: 5.5 * u, fill: purp, stroke: none)
  draw.circle(P(897, 330), radius: 5.5 * u, fill: purp, stroke: none)

  // 步骤 5：打断后的片段与链霉亲和素磁珠
  draw.bezier(P(1000, 150), P(1012, 138), P(1028, 152), P(1036, 168), stroke: 8pt + org)
  draw.bezier(P(1050, 148), P(1062, 142), P(1072, 152), P(1076, 168), stroke: 8pt + blue)
  draw.bezier(P(1092, 152), P(1108, 146), P(1122, 158), P(1124, 172), stroke: 8pt + org)
  bar(990, 1058, 258, blue); bar(1068, 1128, 258, org)
  bar(1015, 1085, 230, blue); bar(1110, 1168, 230, org)
  draw.circle(P(1150, 230), radius: 5.5 * u, fill: purp, stroke: none)
  draw.circle(P(1010, 258), radius: 5.5 * u, fill: purp, stroke: none)
  draw.circle(P(1128, 258), radius: 5.5 * u, fill: purp, stroke: none)
  // 磁珠（链霉亲和素）
  draw.line(P(1010, 260), P(1010, 282), stroke: 1.2pt + grey-d)
  draw.circle(P(1010, 291), radius: 11 * u, fill: grey, stroke: 1pt + grey-d)
  draw.line(P(1128, 260), P(1128, 280), stroke: 1.2pt + grey-d)
  draw.circle(P(1128, 289), radius: 11 * u, fill: grey, stroke: 1pt + grey-d)
  lbl(1085, 325, "嵌合 DNA", size: 8.5pt, weight: "bold")

  // 步骤 6：测序文库
  for yy in (180, 228) {
    draw.line(P(1235, yy), P(1315, yy), stroke: 9pt + blue)
    draw.line(P(1315, yy), P(1380, yy), stroke: 9pt + org)
    draw.line(P(1225, yy), P(1235, yy), stroke: 9pt + grey)
    draw.circle(P(1325, yy + 12), radius: 5 * u, fill: purp, stroke: none)
  }

  // ================= 面板 b：染色质三维组织 =================
  lbl(196, 415, "b", size: 11pt, weight: "bold")

  // ---- 左：区室 ----
  lbl(290, 442, "区室", size: 9.5pt, weight: "bold")
  // 区室 A（蓝色，虚线边界）
  for (cx, cy, rx, ry) in ((240, 700, 46, 52), (330, 722, 46, 48)) {
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: rgb("#b8d3f0"), stroke: (paint: blue, thickness: 1.6pt, dash: "dashed"))
  }
  // 区室 B（红色，实线边界）
  for (cx, cy, rx, ry) in ((342, 520, 42, 56), (352, 612, 46, 58)) {
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: rgb("#f4c2b8"), stroke: (paint: red, thickness: 1.6pt))
  }
  // 黑色染色质纤维在区室间穿行
  draw.bezier(P(400, 580), P(360, 575), P(325, 560), P(305, 568), stroke: 5.5pt + ink)
  draw.bezier(P(310, 568), P(295, 605), P(360, 615), P(372, 648), stroke: 5.5pt + ink)
  draw.bezier(P(372, 648), P(385, 690), P(310, 680), P(285, 715), stroke: 5.5pt + ink)
  draw.bezier(P(285, 715), P(315, 750), P(362, 700), P(372, 742), stroke: 5.5pt + ink)
  lbl(410, 570, "B", size: 12pt, fill: red, weight: "bold")
  lbl(268, 802, "A", size: 12pt, fill: blue, weight: "bold")

  // ---- 中：Hi-C 热图（保留原始数据栅格）----
  draw.content(P(684, 614), image("fig_box_box1_3_heatmap.png", width: 332 * u * 1cm, height: 380 * u * 1cm), anchor: "center")
  // 特征向量标签与 A/B 标注
  rlbl(476, 478, -90, "特征向量", size: 7pt)
  lbl(510, 416, "A", size: 7.5pt, fill: blue, weight: "bold")
  lbl(510, 824, "A", size: 7.5pt, fill: blue, weight: "bold")
  lbl(530, 416, "B", size: 7.5pt, fill: red, weight: "bold")
  lbl(530, 824, "B", size: 7.5pt, fill: red, weight: "bold")
  // 右侧绿色染色体条
  draw.rect(P(858, 446), P(874, 802), fill: rgb("#b7d7b0"), stroke: none)
  rlbl(866, 630, -90, "1 号染色体", size: 7.5pt)
  lbl(680, 834, "1 号染色体", size: 8pt, weight: "bold")

  // 热图上的虚线框
  draw.rect(P(545, 565), P(590, 625), fill: none, stroke: (paint: ink, thickness: 1.4pt, dash: "dashed"))
  draw.rect(P(730, 695), P(775, 735), fill: none, stroke: (paint: ink, thickness: 1.4pt, dash: "dashed"))
  // 引线箭头
  draw.line(P(545, 598), P(444, 588), stroke: (paint: ink, thickness: 1.5pt), mark: (end: "stealth", scale: 0.75, fill: ink))
  draw.line(P(775, 715), P(876, 706), stroke: (paint: ink, thickness: 1.5pt), mark: (end: "stealth", scale: 0.75, fill: ink))

  // ---- 右：拓扑关联结构域（TAD）----
  lbl(1118, 442, "拓扑关联结构域（TAD）", size: 9.5pt, weight: "bold")
  draw.rect(P(905, 467), P(1230, 707), fill: none, stroke: (paint: ink, thickness: 1.8pt, dash: "dashed"), radius: 12pt)

  // 环挤压复合物（CTCF + 黏连蛋白环）
  // DNA 环
  draw.bezier(P(970, 482), P(1040, 500), P(1080, 520), P(1110, 540), stroke: 7pt + red)
  draw.bezier(P(960, 565), P(1000, 600), P(980, 620), P(1005, 660), stroke: 5pt + red)
  draw.bezier(P(1005, 660), P(1030, 690), P(1000, 640), P(1040, 640), stroke: 5pt + red)
  draw.bezier(P(1040, 640), P(1070, 640), P(1060, 680), P(1100, 665), stroke: 5pt + red)
  draw.bezier(P(1100, 665), P(1140, 640), P(1120, 600), P(1150, 600), stroke: 5pt + red)
  draw.bezier(P(1150, 600), P(1190, 600), P(1180, 650), P(1220, 640), stroke: 5pt + red)
  draw.bezier(P(1080, 520), P(1090, 565), P(1070, 580), P(1080, 590), stroke: 6pt + red)
  // 黏连蛋白环（蓝/青色 SMC 环）
  draw.circle(P(1035, 545), radius: (30 * u, 26 * u), fill: rgb("#8ab4e8"), stroke: 1.2pt + blue)
  draw.circle(P(1068, 540), radius: (28 * u, 26 * u), fill: rgb("#8ab4e8"), stroke: 1.2pt + blue)
  // DNA 双螺旋穿过环（灰/绿交替短段）
  for i in range(9) {
    let t = i / 8
    let xx = 975 + 130 * t
    let yy = 560 - 30 * t + 8 * calc.sin(t * 5 * 2 * calc.pi)
    draw.line(P(xx, yy), P(xx + 8, yy + 12), stroke: 4pt + (if calc.rem(i, 2) == 0 { rgb("#5a8f3a") } else { rgb("#7f9fc4") }))
  }
  // 环上紫色 CTFC/黏连蛋白亚基
  draw.circle(P(1118, 495), radius: 14 * u, fill: purp, stroke: 1pt + ink)
  draw.circle(P(1128, 540), radius: 15 * u, fill: rgb("#c58bc0"), stroke: 1pt + ink)
  draw.circle(P(1138, 515), radius: 12 * u, fill: rgb("#6a2d68"), stroke: 1pt + ink)
  // 箭头与标签
  draw.bezier(P(975, 555), P(985, 535), P(1000, 535), P(1015, 542), stroke: (paint: ink, thickness: 1.3pt), mark: (end: "stealth", scale: 0.65, fill: ink))
  lbl(940, 552, "CTCF", size: 8pt, weight: "bold")
  draw.bezier(P(1210, 500), P(1190, 478), P(1160, 480), P(1142, 498), stroke: (paint: ink, thickness: 1.3pt), mark: (end: "stealth", scale: 0.65, fill: ink))
  lbl(1190, 536, "黏连蛋白", size: 8pt, weight: "bold")

  // 环（Loop）虚线框
  draw.rect(P(1247, 600), P(1308, 658), fill: none, stroke: (paint: ink, thickness: 1.8pt, dash: "dashed"), radius: 6pt)
  draw.circle(P(1278, 640), radius: 11 * u, fill: rgb("#e8604a"), stroke: none)
  draw.bezier(P(1300, 592), P(1280, 570), P(1240, 575), P(1212, 600), stroke: (paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  lbl(1310, 585, "环", size: 8.5pt, weight: "bold")

  // 两个 TAD 三角形
  draw.line(P(930, 806), P(1015, 700), P(1115, 806), close: true, fill: rgb("#fde3dc"), stroke: 1.6pt + red)
  draw.line(P(1125, 806), P(1278, 640), P(1432, 806), close: true, fill: rgb("#fde3dc"), stroke: 1.6pt + red)
  draw.circle(P(1015, 700), radius: 10 * u, fill: rgb("#e8604a"), stroke: none)
  // 环（Loop）框置于三角形之上，保证虚线可见
  draw.rect(P(1247, 600), P(1308, 658), fill: none, stroke: (paint: ink, thickness: 1.8pt, dash: "dashed"), radius: 6pt)
  draw.circle(P(1278, 640), radius: 11 * u, fill: rgb("#e8604a"), stroke: none)
  // 虚线与环框相接
  draw.line(P(1278, 658), P(1278, 806), stroke: (paint: rgb("#e8604a"), thickness: 1.2pt, dash: "dashed"))

  // 基因结构线
  draw.line(P(905, 808), P(1455, 808), stroke: 4pt + ink)
  for x in (905, 1435) {
    draw.circle(P(x, 820), radius: 11 * u, fill: rgb("#3aa0e8"), stroke: 1.2pt + ink)
  }
  draw.circle(P(1120, 820), radius: 11 * u, fill: rgb("#3aa0e8"), stroke: 1.2pt + ink)
  // 非靶基因启动子（绿色旗标）
  draw.line(P(1068, 808), P(1068, 782), P(1090, 790), P(1068, 798), stroke: (paint: rgb("#3c7a1e"), thickness: 2pt))
  lbl(1055, 826, "非靶基因", size: 8pt, fill: rgb("#3c7a1e"), weight: "bold")
  // 增强子（紫色方块）
  draw.rect(P(1172, 795), P(1212, 810), fill: rgb("#6a2d68"), stroke: none)
  lbl(1192, 828, "增强子", size: 8.5pt, weight: "bold")
  // 靶基因启动子（蓝色旗标）
  draw.line(P(1328, 808), P(1328, 780), P(1352, 790), P(1328, 798), stroke: (paint: blue, thickness: 2pt))
  lbl(1358, 828, "靶基因", size: 8.5pt, fill: blue, weight: "bold")
  // 增强子—启动子互作弧线
  draw.bezier(P(1175, 795), P(1150, 745), P(1095, 745), P(1060, 782), stroke: (paint: ink, thickness: 1.8pt), mark: (end: "stealth", scale: 0.75, fill: ink))
  draw.bezier(P(1210, 795), P(1240, 745), P(1300, 745), P(1325, 780), stroke: (paint: ink, thickness: 1.8pt), mark: (end: "stealth", scale: 0.75, fill: ink))
})
