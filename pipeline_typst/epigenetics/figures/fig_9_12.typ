// 图 9.12：突变 IDH1/2 产生 2-羟基戊二酸（2HG）抑制 TET 与 KDM，导致 DNA/组蛋白高甲基化
#set page(width: 13cm, height: (13 * 1044 / 1403) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.0pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1403
#let H = 1044
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let red = rgb("#d82020")
#let orange = rgb("#e87820")
#let grey = rgb("#b0b0b0")

// 文字
#let t(x, y, s, size: 5.5pt, col: ink, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: col, weight: weight, s), anchor: anchor)
}
// 键线
#let bond(x1, y1, x2, y2, lw: 3pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: lw + ink)
}
// 文本化学简式（带上下标）
#let chem(x, y, main, sub: none) = {
  draw.content(P(x, y), text(size: 7.0pt, main), anchor: "center")
  if sub != none {
    draw.content(P(x + 20, y + 12), text(size: 4.5pt, sub), anchor: "center")
  }
}

// 核小体
#let nuc(x, y, r: 48) = {
  for (a, b, c) in (((x - r * 0.65, y - r * 0.6), (x - r * 1.5, y - r * 0.9), (x - r * 0.95, y - r * 0.6)),
                    ((x - r * 0.5, y + r * 0.7), (x - r * 1.0, y + r * 1.5), (x - r * 0.72, y + r * 1.1)),
                    ((x + r * 0.5, y + r * 0.72), (x + r * 1.4, y + r * 1.15), (x + r * 0.95, y + r * 1.05))) {
    draw.bezier(P(..a), P(..b), P(x + 6, y), P(..c), stroke: (paint: grey, thickness: 4pt))
  }
  draw.circle(P(x, y), radius: r * u, fill: rgb("#d0d0d0"), stroke: 1.6pt + rgb("#888888"))
  draw.circle(P(x - 8, y - 5), radius: (r - 7) * u, fill: rgb("#e0e0e0"), stroke: none)
  draw.bezier(P(x - r * 0.55, y + r * 0.5), P(x + r * 0.1, y - r * 0.65), P(x - r * 0.75, y - r * 0.15), P(x + r * 0.3, y - r * 0.55), stroke: 4pt + ink)
  draw.bezier(P(x + r * 0.08, y + r * 0.62), P(x + r * 0.62, y - r * 0.45), P(x - r * 0.2, y + r * 0.72), P(x + r * 0.72, y + r * 0.1), stroke: 4pt + ink)
}

// 棒棒糖
#let lolli(x, y, filled, r: 11) = {
  draw.line(P(x, y), P(x, y - 40), stroke: 3.4pt + ink)
  draw.circle(P(x, y - 52), radius: r * u, fill: if filled { ink } else { white }, stroke: 3.4pt + ink)
}

// 标签（α-KG / 2HG）
#let tag(x, y, s, dark: false) = {
  draw.rect(P(x - 27, y - 15), P(x + 27, y + 15), radius: 7 * u, fill: if dark { rgb("#2a2a2a") } else { rgb("#f0f0f0") }, stroke: 1.2pt + rgb("#555555"))
  t(x, y - 4, s, size: 4.8pt, col: if dark { white } else { ink })
}

// 粗箭头
#let barr(x1, y1, x2, y2, lw: 8pt, sc: 2.2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: sc, fill: ink))
}
// 弯箭头
#let carr(p0, p3, p1, p2, lw: 4pt, sc: 1.6) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2), stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: sc, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部三个代谢物 =================
  // Isocitrate
  chem(210, 42, "COO", sub: "−")
  bond(192, 60, 192, 82)
  chem(198, 120, "CHOH")
  bond(192, 140, 192, 162)
  chem(198, 190, "CH")
  draw.content(P(226, 198), text(size: 4.5pt, "2"), anchor: "center")
  bond(160, 190, 110, 190)
  chem(55, 185, "−OOC")
  bond(192, 210, 192, 238)
  chem(198, 270, "CH")
  draw.content(P(226, 278), text(size: 4.5pt, "2"), anchor: "center")
  bond(192, 290, 192, 305)
  chem(198, 325, "COO", sub: "−")
  t(175, 385, "异柠檬酸", size: 7.5pt, weight: "bold")

  // IDH 转化（双向）
  barr(315, 174, 525, 174, lw: 3.5pt, sc: 0.65)
  barr(525, 208, 315, 208, lw: 3.5pt, sc: 0.65)
  t(420, 134, "IDH1/2", size: 7.0pt, weight: "bold")
  carr((345, 150), (505, 110), (375, 95), (455, 88), lw: 4pt, sc: 1.1)
  t(350, 90, "NADP", size: 6.5pt)
  t(520, 45, "NADPH", size: 6.5pt)
  t(525, 88, [#sym.plus CO#sub[2]], size: 6.5pt)
  t(420, 250, "IDH3", size: 7.0pt, weight: "bold")
  carr((340, 260), (480, 295), (380, 300), (445, 300), lw: 4pt, sc: 1.2)
  t(350, 305, "NAD", size: 6.5pt)
  t(515, 305, "NADH", size: 6.5pt)

  // α-ketoglutarate
  chem(705, 42, "COO", sub: "−")
  bond(688, 60, 688, 82)
  chem(690, 120, "C=O")
  draw.content(P(740, 120), text(size: 7.0pt, fill: red, "O"), anchor: "center")
  bond(660, 190, 610, 190)
  chem(592, 185, "−OOC")
  bond(688, 140, 688, 162)
  chem(698, 190, "CH")
  draw.content(P(726, 198), text(size: 4.5pt, "2"), anchor: "center")
  bond(688, 210, 688, 238)
  chem(698, 270, "CH")
  draw.content(P(726, 278), text(size: 4.5pt, "2"), anchor: "center")
  bond(688, 290, 688, 305)
  chem(705, 325, "COO", sub: "−")
  t(760, 368, "α-酮戊二酸", size: 7.5pt, weight: "bold")

  // 突变 IDH → 2HG
  barr(800, 190, 1020, 190, lw: 6pt, sc: 1.0)
  t(970, 92, "突变型", size: 7.5pt, col: orange, weight: "bold")
  t(950, 136, "IDH1 和 IDH2", size: 7.5pt, col: orange, weight: "bold")
  carr((870, 240), (1025, 272), (910, 295), (1000, 300), lw: 4pt, sc: 1.2)
  t(840, 305, "NADPH", size: 6.5pt)
  t(1090, 305, [NADP#super[+]], size: 6.5pt)

  // 2-hydroxyglutarate
  chem(1175, 42, "COO", sub: "−")
  bond(1158, 60, 1158, 82)
  chem(1160, 120, "O−H")
  bond(1130, 190, 1085, 190)
  chem(1070, 185, "−OOC")
  bond(1158, 140, 1158, 162)
  chem(1168, 190, "CH")
  draw.content(P(1196, 198), text(size: 4.5pt, "2"), anchor: "center")
  bond(1158, 210, 1158, 238)
  chem(1168, 270, "CH")
  draw.content(P(1196, 278), text(size: 4.5pt, "2"), anchor: "center")
  bond(1158, 290, 1158, 305)
  chem(1175, 325, "COO", sub: "−")
  t(1255, 368, "2-羟基戊二酸（2HG）", size: 7.5pt, col: orange, weight: "bold")

  // 向下大箭头
  barr(635, 410, 635, 495, lw: 7pt, sc: 1.3)
  barr(1125, 410, 1125, 495, lw: 7pt, sc: 1.3)

  // ================= 左下：图例 =================
  lolli(28, 600, true, r: 10)
  t(62, 555, "5-甲基胞嘧啶", size: 6.5pt, anchor: "west")
  lolli(28, 660, false, r: 10)
  t(62, 615, "未甲基化胞嘧啶", size: 6.5pt, anchor: "west")
  draw.line(P(12, 680), P(44, 680), P(28, 652), close: true, fill: rgb("#4a90c8"), stroke: none)
  t(62, 680, "组蛋白赖氨酸", size: 6.5pt, anchor: "west")
  t(62, 712, "甲基化", size: 6.5pt, anchor: "west")

  // ================= 中间：αKG 存在（正常去甲基化） =================
  draw.circle(P(555, 575), radius: (64 * u, 32 * u), fill: red, stroke: 1.2pt + rgb("#7a1810"))
  t(555, 578, "TET", size: 6.0pt, col: white)
  tag(650, 565, "α-KG")
  draw.circle(P(795, 515), radius: (64 * u, 32 * u), fill: orange, stroke: 1.2pt + rgb("#a04a10"))
  t(795, 518, "KDM", size: 6.0pt)
  tag(890, 500, "α-KG")
  // 染色质
  draw.line(P(520, 660), P(900, 660), stroke: 7pt + ink)
  draw.line(P(520, 825), P(900, 825), stroke: 7pt + ink)
  lolli(560, 660, true)
  nuc(760, 660, r: 48)
  nuc(760, 825, r: 48)
  // 去甲基化箭头
  draw.line(P(560, 665), P(560, 760), stroke: (paint: ink, thickness: 5pt), mark: (end: "stealth", scale: 1.6, fill: ink))
  draw.line(P(560, 700), P(480, 700), stroke: (paint: ink, thickness: 5pt), mark: (end: "stealth", scale: 1.6, fill: ink))
  lolli(465, 700, true)
  draw.circle(P(560, 790), radius: 13 * u, fill: white, stroke: 3pt + ink)
  draw.line(P(560, 803), P(560, 825), stroke: 3pt + ink)
  // 组蛋白去甲基化（右支）
  draw.line(P(815, 665), P(815, 770), stroke: (paint: ink, thickness: 5pt), mark: (end: "stealth", scale: 1.6, fill: ink))
  draw.line(P(815, 690), P(890, 690), stroke: (paint: ink, thickness: 5pt), mark: (end: "stealth", scale: 1.6, fill: ink))
  draw.line(P(895, 676), P(921, 676), P(908, 652), close: true, fill: rgb("#4a90c8"), stroke: none)
  draw.line(P(801, 545), P(829, 545), P(815, 520), close: true, fill: rgb("#4a90c8"), stroke: none)

  // ================= 右侧：2HG 存在（去甲基化受阻） =================
  draw.circle(P(1090, 575), radius: (64 * u, 32 * u), fill: red, stroke: 1.2pt + rgb("#7a1810"))
  t(1090, 578, "TET", size: 6.0pt, col: white)
  tag(1180, 565, "2HG", dark: true)
  draw.circle(P(1250, 515), radius: (64 * u, 32 * u), fill: orange, stroke: 1.2pt + rgb("#a04a10"))
  t(1250, 518, "KDM", size: 6.0pt)
  tag(1345, 500, "2HG", dark: true)
  draw.line(P(1030, 660), P(1400, 660), stroke: 7pt + ink)
  draw.line(P(1030, 825), P(1400, 825), stroke: 7pt + ink)
  lolli(1065, 660, true)
  lolli(1065, 825, true)
  nuc(1240, 660, r: 48)
  nuc(1240, 825, r: 48)
  // 箭头被红叉阻断
  draw.line(P(1065, 665), P(1065, 780), stroke: (paint: ink, thickness: 5pt), mark: (end: "stealth", scale: 1.6, fill: ink))
  draw.line(P(1330, 665), P(1330, 780), stroke: (paint: ink, thickness: 5pt), mark: (end: "stealth", scale: 1.6, fill: ink))
  draw.line(P(1316, 540), P(1344, 540), P(1330, 515), close: true, fill: rgb("#4a90c8"), stroke: none)
  for (x, y) in ((1065, 720), (1330, 720)) {
    draw.line(P(x - 18, y - 18), P(x + 18, y + 18), stroke: 4pt + red)
    draw.line(P(x - 18, y + 18), P(x + 18, y - 18), stroke: 4pt + red)
  }
  // 底部说明
  t(1200, 960, "DNA 与组蛋白", size: 6.8pt)
  t(1200, 992, "高甲基化", size: 6.8pt)
})
