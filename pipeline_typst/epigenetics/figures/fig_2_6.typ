// 图 2.6：染色体不同区域的新组蛋白沉积与相关组蛋白伴侣
#set page(width: 13cm, height: (13 * 658 / 1510) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 658
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let grey-d = rgb("#7a7a7a")
#let blu = rgb("#3f9fe0")
#let lgrey = rgb("#c8c8c8")
#let org = rgb("#f08a24")
#let red = rgb("#e02020")
#let teal = rgb("#2aa79a")
#let grn = rgb("#2f9a44")
#let pur = rgb("#8a6fa8")
#let pnk = rgb("#d878a8")
#let gold = rgb("#e8b830")

// 小圆（核小体/组蛋白）
#let bead(x, y, col, r: 10) = {
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: 1pt + grey-d)
  draw.circle(P(x - r * 0.3, y - r * 0.3), radius: r * 0.45 * u, fill: white.transparentize(45%), stroke: none)
}

// 椭圆小体（红/橙）
#let oval(x, y, col, rx: 24, ry: 14) = {
  draw.circle(P(x, y), radius: (rx * u, ry * u), fill: col, stroke: 1pt + grey-d)
}

// 弯月形（游离组蛋白二聚体）
#let crescent(x, y, col) = {
  draw.circle(P(x, y), radius: (8 * u, 16 * u), fill: col, stroke: 0.8pt + grey-d)
}

// 双斜线（区域分界）
#let slash(x, y) = {
  draw.line(P(x - 6, y + 18), P(x + 6, y - 18), stroke: 1.4pt + ink)
  draw.line(P(x + 4, y + 18), P(x + 16, y - 18), stroke: 1.4pt + ink)
}

// 一排小珠
#let beads(x1, x2, y, col, step: 16) = {
  let n = int((x2 - x1) / step)
  for i in range(n + 1) {
    bead(x1 + i * step, y, col)
  }
}

// 细向下箭头
#let darrow(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2), stroke: (paint: grey-d, thickness: 1.4pt), mark: (end: "stealth", scale: 0.55, fill: grey-d))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部染色体 =================
  draw.rect(P(445, 68), P(1270, 113), radius: 22 * u, fill: rgb("#d6cfb8"), stroke: 1.2pt + rgb("#8a8470"))
  // 各区域色带
  draw.rect(P(445, 68), P(485, 113), radius: 0pt, fill: rgb("#a06f9e"))
  draw.rect(P(1230, 68), P(1270, 113), fill: rgb("#a06f9e"))
  draw.rect(P(600, 68), P(640, 113), fill: rgb("#f5a030"))
  draw.rect(P(732, 68), P(752, 113), fill: red)
  draw.rect(P(852, 68), P(876, 113), fill: rgb("#a06f9e"))
  draw.rect(P(876, 68), P(940, 113), fill: teal)
  draw.rect(P(940, 68), P(962, 113), fill: rgb("#a06f9e"))
  draw.rect(P(1065, 68), P(1090, 113), fill: rgb("#3a4f9a"))
  // 染色体斜纹（中部浅色纹理）
  for i in range(12) {
    draw.line(P(720 + i * 40, 72), P(740 + i * 40, 109), stroke: 0.5pt + rgb("#b8b09a"))
  }

  // 顶部标注
  draw.content(P(590, 38), text(size: 4.5pt, "复制位点"), anchor: "center")
  draw.line(P(640, 52), P(640, 68), stroke: 0.8pt + ink)
  draw.content(P(750, 20), text(size: 4.5pt, "DNA 损伤位点"), anchor: "center")
  draw.line(P(752, 36), P(752, 68), stroke: 0.8pt + ink)
  draw.content(P(960, 14), text(size: 4.5pt, "近着丝粒区"), anchor: "center")
  draw.line(P(950, 24), P(950, 68), stroke: 0.8pt + ink)
  draw.content(P(880, 40), text(size: 4.5pt, "着丝粒"), anchor: "center")
  draw.line(P(905, 52), P(905, 68), stroke: 0.8pt + ink)
  draw.content(P(1150, 20), text(size: 4.5pt, "端粒"), anchor: "center")
  draw.line(P(1245, 58), P(1245, 68), stroke: 0.8pt + ink)
  draw.line(P(1245, 58), P(1175, 28), stroke: 0.8pt + ink)
  draw.content(P(1140, 54), text(size: 4.5pt, "转录位点"), anchor: "center")
  draw.line(P(1078, 68), P(1078, 52), P(1098, 52), stroke: 0.8pt + ink)

  // 虚线投影到下方各面板
  let dash(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#999999"), thickness: 0.8pt, dash: "dashed"))
  dash(620, 116, 248, 212)
  dash(645, 116, 658, 212)
  dash(760, 116, 666, 212)
  dash(820, 116, 944, 212)
  dash(880, 116, 951, 212)
  dash(940, 116, 1084, 212)
  dash(1078, 116, 1092, 212)
  dash(1150, 116, 1278, 212)
  dash(1240, 116, 1286, 212)
  dash(1270, 116, 1460, 212)

  // ================= 五个面板底色 =================
  draw.rect(P(245, 212), P(660, 625), fill: rgb("#faf0e4"), stroke: none)
  draw.rect(P(665, 212), P(945, 625), fill: rgb("#fbeee6"), stroke: none)
  draw.rect(P(950, 212), P(1085, 625), fill: rgb("#e8f4f0"), stroke: none)
  draw.rect(P(1090, 212), P(1280, 625), fill: rgb("#ececf8"), stroke: none)
  draw.rect(P(1285, 212), P(1465, 625), fill: rgb("#f2eaf2"), stroke: none)

  // 面板标题
  for (x, s) in ((452, "DNA 复制"), (805, "DNA 损伤修复"), (1017, "着丝粒"), (1185, "转录")) {
    draw.content(P(x, 237), text(size: 5.0pt, weight: "bold", s), anchor: "center")
  }
  draw.content(P(1375, 237), text(size: 5.0pt, weight: "bold", "异染色质"), anchor: "center")
  draw.content(P(1375, 262), text(size: 4.3pt, "（端粒和"), anchor: "center")
  draw.content(P(1375, 285), text(size: 4.3pt, "近着丝粒区）"), anchor: "center")

  // ================= 面板 1：DNA replication =================
  let y0 = 322
  beads(258, 292, y0, lgrey)
  oval(306, y0, org)
  beads(330, 360, y0, lgrey)
  // 复制环上的组蛋白珠（蓝/灰交替）
  let cx = 445
  let cy = y0
  for i in range(20) {
    let a = (-90 + i * 18) * 1deg
    let bx = cx + 66 * calc.cos(a)
    let by = cy + 66 * calc.sin(a)
    bead(bx, by, if calc.rem(i, 2) == 0 { blu } else { lgrey })
  }
  beads(530, 568, y0, lgrey)
  oval(592, y0, org)
  beads(616, 640, y0, lgrey)
  // 游离二聚体（蓝弯月）
  crescent(648, 372, blu)
  crescent(652, 448, blu)
  // 回收标注与弧形小箭头
  draw.content(P(600, 265), text(size: 4.2pt, "组蛋白回收"), anchor: "center")
  draw.bezier(P(575, 300), P(650, 310), P(590, 280), P(630, 285), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.bezier(P(560, 342), P(640, 330), P(600, 360), P(625, 350), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.content(P(490, 455), text(size: 4.5pt, "H2A–H2B"), anchor: "center")
  draw.content(P(490, 479), text(size: 4.5pt, "H3.1/H3.2–H4"), anchor: "center")

  // ================= 面板 2：DNA damage repair =================
  beads(682, 734, 350, lgrey)
  oval(757, 350, red)
  beads(782, 936, 350, lgrey)
  // 闪电符号
  let bolt = ((748, 270), (762, 285), (752, 290), (768, 305), (762, 305), (755, 292), (764, 287))
  draw.line(..bolt.map(p => P(..p)), close: true, fill: gold, stroke: 1pt + rgb("#8a6a00"))
  // 上方两个小圆箭头
  draw.circle(P(736, 300), radius: 9 * u, stroke: 1.4pt + grey-d, fill: none)
  draw.circle(P(825, 300), radius: 9 * u, stroke: 1.4pt + grey-d, fill: none)
  draw.content(P(705, 266), text(size: 4.5pt, "组蛋白"), anchor: "center")
  draw.content(P(705, 288), text(size: 4.5pt, "驱逐"), anchor: "center")
  draw.content(P(880, 266), text(size: 4.5pt, "修复后"), anchor: "center")
  draw.content(P(880, 288), text(size: 4.5pt, "重新组装"), anchor: "center")
  darrow(755, 382, 412)
  crescent(757, 442, blu)
  draw.content(P(760, 465), text(size: 4.5pt, "H3.1/H3.2–H4"), anchor: "center")
  draw.content(P(760, 488), text(size: 4.5pt, "H3.3–H4"), anchor: "center")

  // ================= 面板 3：Centromeres =================
  beads(958, 978, 350, lgrey)
  slash(990, 350)
  for i in range(5) {
    bead(1004 + i * 15, 350, teal)
  }
  slash(1082, 350)
  darrow(1006, 372, 412)
  crescent(1008, 442, teal)
  draw.content(P(1020, 465), text(size: 4.5pt, "CENP-A–H4"), anchor: "center")

  // ================= 面板 4：Transcription =================
  slash(1096, 350)
  bead(1110, 350, lgrey)
  bead(1126, 350, lgrey)
  bead(1142, 350, pur)
  bead(1158, 350, pur)
  bead(1174, 350, gold)
  bead(1190, 350, pnk)
  bead(1207, 350, blu, r: 16)
  bead(1228, 350, lgrey)
  bead(1244, 350, lgrey)
  // 回收弯箭头
  draw.bezier(P(1185, 338), P(1235, 340), P(1195, 315), P(1225, 318), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.content(P(1225, 278), text(size: 4.2pt, "组蛋白回收"), anchor: "center")
  for x in (1122, 1140, 1156, 1174, 1190) {
    darrow(x, 372, 415)
  }
  crescent(1124, 442, pur)
  crescent(1142, 442, gold)
  crescent(1158, 442, pnk)
  crescent(1174, 442, pnk)
  crescent(1190, 442, blu)
  draw.content(P(1188, 466), text(size: 4.5pt, "H3.3–H4"), anchor: "center")
  draw.content(P(1188, 489), text(size: 4.5pt, "H2A.Z–H2B"), anchor: "center")

  // ================= 面板 5：Heterochromatin =================
  slash(1295, 350)
  beads(1310, 1360, 350, pur)
  for (i, x) in (1310, 1326).enumerate() { bead(x, 350, pnk) }
  beads(1342, 1400, 350, pur)
  darrow(1310, 372, 415)
  darrow(1342, 372, 415)
  crescent(1312, 442, pur)
  crescent(1344, 442, pur)
  draw.content(P(1345, 465), text(size: 4.5pt, "H3.3–H4"), anchor: "center")

  // ================= 底部：左侧行标题与伴侣文字 =================
  draw.content(P(155, 452), text(size: 5.0pt, weight: "bold", "新组蛋白"), anchor: "center")
  draw.content(P(155, 477), text(size: 5.0pt, weight: "bold", "沉积"), anchor: "center")
  draw.content(P(155, 522), text(size: 5.0pt, weight: "bold", "相关"), anchor: "center")
  draw.content(P(155, 547), text(size: 5.0pt, weight: "bold", "组蛋白"), anchor: "center")
  draw.content(P(155, 572), text(size: 5.0pt, weight: "bold", "伴侣"), anchor: "center")

  let ch1 = ("CAF1 复合物、Rtt106、", "FACT 复合物、ASF1、RBAP46–HAT1、", "sNASP、Hif1、Vps75、Nap1")
  for (i, s) in ch1.enumerate() { draw.content(P(255, 520 + i * 22), text(size: 4.3pt, s), anchor: "west") }
  let ch2 = ("HIRA 复合物、", "CAF1 复合物、ASF1")
  for (i, s) in ch2.enumerate() { draw.content(P(680, 520 + i * 24), text(size: 4.3pt, s), anchor: "west") }
  let ch3 = ("HJURP、Scm3、", "RBAP46 和", "RBAP48")
  for (i, s) in ch3.enumerate() { draw.content(P(955, 512 + i * 24), text(size: 4.2pt, s), anchor: "west") }
  let ch4 = ("HIRA 复合物、ASF1、", "FACT 复合物、Vps75、", "Chz1、Nap1、", "SWR-C")
  for (i, s) in ch4.enumerate() { draw.content(P(1098, 512 + i * 22), text(size: 4.2pt, s), anchor: "west") }
  draw.content(P(1295, 520), text(size: 4.3pt, "DAXX–ATRX"), anchor: "west")
})
