// 图 8.5：胞嘧啶甲基化机制（a）、5-氮杂胞苷捕获 DNMT（b）及复制后结果（c）
// 说明：a/b 的嘧啶环用 typed-smiles 绘制，DNA 用波浪粗线示意；c 用核苷酸圆点双链示意。
#set page(width: 13cm, height: (13 * 1030 / 1366) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1366
#let H = 1030
#let u = 13 / W
#let L = 0.42
#let P(x, y) = (x * u / L, -y * u / L)
#let ink = rgb("#1a1a1a")
#let red = rgb("#d82020")
#let db = rgb("#5a5a8a")

// DNA 双链波浪线
#let dna(x0, y0, w: 115) = {
  draw.bezier(P(x0, y0 + 15), P(x0 + w, y0 + 15), P(x0 + w * 0.3, y0 - 8), P(x0 + w * 0.65, y0 + 38), stroke: 3pt + ink)
  draw.bezier(P(x0, y0 + 15), P(x0 + w, y0 + 15), P(x0 + w * 0.35, y0 + 36), P(x0 + w * 0.68, y0 - 8), stroke: 3pt + ink)
}

// 反应小箭头
#let arr(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.7, fill: ink))
}

// AdoMet 图标：文字与甲基
#let adomet(x, y) = {
  draw.content(P(x, y), text(size: 5.4pt, "AdoMet"), anchor: "center")
  draw.content(P(x, y + 12), text(size: 5pt)[CH#sub[3]], anchor: "center")
}

// 核苷酸圆（c 面板）
#let nt(x, y, ch, mark, up: true, fill: rgb("#e0e0e0"), tcol: ink) = {
  draw.circle(P(x, y), radius: 13 * u / L, fill: fill, stroke: 1pt + ink)
  let disp = if ch == "aza" { "氮" } else { ch }
  draw.content(P(x, y), text(size: if ch == "aza" { 5pt } else { 5.4pt }, fill: tcol, disp), anchor: "center")
  if mark {
    let dy = if up { -18 } else { 18 }
    draw.line(P(x, y + if up { 13 } else { -13 }), P(x, y + dy), stroke: 1.1pt + ink)
    draw.circle(P(x, y + dy + if up { -4 } else { 4 }), radius: 4 * u / L, fill: ink, stroke: none)
  }
}

// 双链（5 个核苷酸，间距 27 px）
#let duplex(x0, y, top, bot, tmark, bmark) = {
  for i in range(5) {
    let fill-t = if top.at(i) == "aza" { rgb("#c8c8c8") } else if top.at(i) == "A" { rgb("#f2d062") } else { rgb("#e8e8e8") }
    let fill-b = if bot.at(i) == "aza" { rgb("#c8c8c8") } else if bot.at(i) == "A" { rgb("#f2d062") } else { rgb("#e8e8e8") }
    nt(x0 + i * 27, y, top.at(i), tmark.at(i), up: true, fill: fill-t, tcol: if top.at(i) == "aza" { rgb("#333333") } else { ink })
    nt(x0 + i * 27, y + 44, bot.at(i), bmark.at(i), up: false, fill: fill-b, tcol: if bot.at(i) == "aza" { rgb("#333333") } else { ink })
  }
  // 两行基线（糖-磷酸骨架）
  draw.line(P(x0 - 16, y), P(x0 + 4 * 27 + 16, y), stroke: 1.6pt + db)
  draw.line(P(x0 - 16, y + 44), P(x0 + 4 * 27 + 16, y + 44), stroke: 1.6pt + db)
}

// DNMT1 蓝色圆角方框
#let dnm-box(x1, y1, x2, y2) = {
  draw.rect(P(x1, y1), P(x2, y2), radius: 5 * u / L, fill: rgb("#3a6ab0"), stroke: 1pt + rgb("#224a7a"))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 6.4pt, fill: white, weight: "bold", "DNMT1"), anchor: "center")
}

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 a =================
  draw.content(P(18, 30), text(size: 11pt, weight: "bold", "a"), anchor: "west")
  // 胞苷
  smiles-cetz("Nc1ccn({})c(=O)n1", origin: P(105, 72), color: false, font-size: 5pt, bond-stroke: 0.85pt, rotation: -60deg)
  dna(48, 125, w: 115)
  draw.content(P(100, 185), text(size: 8pt, "胞苷"), anchor: "center")
  // 中间体 1（C6-S-Dnmt1 加合物）
  smiles-cetz("NC1=NC(=O)N({})C({S-Dnmt1})C1", origin: P(365, 72), color: false, font-size: 5pt, bond-stroke: 0.85pt, rotation: -60deg)
  dna(315, 125, w: 115)
  adomet(213, 42)
  draw.content(P(355, 185), text(size: 8pt, "S-DNMT1 加合物"), anchor: "center")
  // 中间体 2（质子化/碱 B: 抽氢）
  smiles-cetz("NC1=NC(=O)N({})C({S-Dnmt1})C1", origin: P(625, 72), color: false, font-size: 5pt, bond-stroke: 0.85pt, rotation: -60deg)
  dna(575, 125, w: 115)
  draw.content(P(665, 60), text(size: 7pt, "B:"), anchor: "center")
  draw.bezier(P(652, 70), P(648, 92), P(660, 62), P(655, 84), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  // 5-me_cytidine
  smiles-cetz("Cc1cn({})c(=O)nc1N", origin: P(875, 72), color: false, font-size: 5pt, bond-stroke: 0.85pt, rotation: -60deg)
  dna(818, 125, w: 115)
  draw.content(P(880, 185), text(size: 8pt, "5-甲基胞苷"), anchor: "center")
  // 反应箭头
  arr(190, 72, 275, 72)
  arr(455, 72, 540, 72)
  arr(715, 82, 790, 72)

  // ================= 面板 b =================
  draw.content(P(18, 330), text(size: 11pt, weight: "bold", "b"), anchor: "west")
  // 5-aza-cytidine
  smiles-cetz("Nc1ncn({})c(=O)n1", origin: P(105, 395), color: false, font-size: 5pt, bond-stroke: 0.85pt, rotation: -60deg)
  dna(48, 448, w: 115)
  draw.content(P(112, 512), text(size: 8pt, "5-氮杂胞苷"), anchor: "center")
  // 中间体（红色 * 表示 N5 处无法甲基化）
  smiles-cetz("NC1=NC(=O)N({})C({S-Dnmt1})N1", origin: P(365, 395), color: false, font-size: 5pt, bond-stroke: 0.85pt, rotation: -60deg)
  dna(315, 448, w: 115)
  adomet(213, 362)
  draw.content(P(372, 388), text(size: 9pt, fill: red, "✱"), anchor: "center")
  // 5-aza-cytidine-DNMT 共价复合物
  smiles-cetz("NC1=NC(=O)N({})C({S-Dnmt1})N1", origin: P(625, 395), color: false, font-size: 5pt, bond-stroke: 0.85pt, rotation: -60deg)
  dna(575, 448, w: 115)
  draw.content(P(625, 512), text(size: 8pt, "5-氮杂胞苷–DNMT 加合物"), anchor: "center")
  arr(190, 395, 275, 395)
  arr(455, 395, 540, 395)

  // ================= 面板 c =================
  draw.content(P(65, 612), text(size: 11pt, weight: "bold", "c"), anchor: "west")
  let T = ("C", "G", "A", "C", "G")
  let B = ("G", "C", "T", "G", "C")
  let mC = (true, false, false, true, false)
  let mG = (false, true, false, false, true)

  // 亲代双链（左侧）
  duplex(35, 745, T, B, mC, mG)
  // 复制分叉箭头
  arr(180, 750, 245, 700)
  arr(180, 790, 245, 850)
  // 两个子代双链（半甲基化）
  duplex(250, 655, T, B, mC, (false, false, false, false, false))
  duplex(250, 845, T, B, (false, false, false, false, false), mG)
  draw.content(P(288, 615), text(size: 7pt, "复制"), anchor: "center")
  // 复制箭头 → DNMT1 → 继承甲基化
  arr(398, 690, 452, 690)
  dnm-box(455, 670, 548, 712)
  arr(550, 690, 598, 690)
  duplex(605, 655, T, B, mC, mG)
  duplex(605, 845, T, B, mC, mG)
  draw.content(P(475, 608), text(size: 7pt, "DNA 甲基化的继承"), anchor: "center")
  // 下方第二个 DNMT1 框
  dnm-box(455, 870, 548, 912)
  // 再次复制（右侧）
  arr(742, 690, 790, 690)
  duplex(795, 690, T, B, mC, mG)
  draw.content(P(700, 615), text(size: 7pt, "复制"), anchor: "center")
  arr(922, 700, 980, 640)
  arr(922, 740, 980, 810)
  // 子链含 aza 的两个双链
  duplex(985, 595, T, B, mC, (false, false, false, false, false))
  // 将上双链底链第二个核苷酸替换为 aza（覆盖绘制）
  nt(1012, 639, "aza", false, up: false, fill: rgb("#c8c8c8"), tcol: rgb("#333333"))
  duplex(985, 790, T, B, mC, mG)
  nt(1012, 790, "aza", true, up: true, fill: rgb("#c8c8c8"), tcol: rgb("#333333"))
  // 箭头到最终结果
  arr(1145, 610, 1194, 610)
  arr(1145, 855, 1205, 855)
  // 最终双链：DNMT1 被捕获（上）/ 甲基化丢失（下）
  duplex(1210, 610, T, B, mC, (false, false, false, false, false))
  nt(1237, 654, "aza", false, up: false, fill: rgb("#c8c8c8"), tcol: rgb("#333333"))
  draw.circle(P(1275, 742), radius: (46 * u / L, 26 * u / L), fill: rgb("#3a6ab0"), stroke: 1pt + rgb("#224a7a"))
  draw.content(P(1275, 742), text(size: 6.4pt, fill: white, weight: "bold", "DNMT1"), anchor: "center")
  draw.line(P(1255, 724), P(1295, 760), stroke: 2.4pt + red)
  draw.line(P(1255, 760), P(1295, 724), stroke: 2.4pt + red)
  duplex(1210, 790, T, B, mC, mG)
  nt(1237, 790, "aza", true, up: true, fill: rgb("#c8c8c8"), tcol: rgb("#333333"))
  // 右上说明
  draw.content(P(1125, 538), text(size: 6.2pt)[• DNA 甲基化丢失], anchor: "west")
  draw.content(P(1125, 566), text(size: 6.2pt)[• DNMT 被捕获在 DNA 上], anchor: "west")

})
