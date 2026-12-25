// ─────────────────────────────────────────────────────────────────────────────
// 图 22.2  温度对鱼类免疫活动的影响（改绘自 Dittmar et al. 2014）
//   纵轴：Natural temperature range（各鱼种自然温度范围 / 研究组）；横轴：Experimental temperature（°C，0–40）。
//   每条水平黑条表示一项实验研究的温度范围（两端及内部竖短线为测试温度）；
//   条上方的彩色箭头表示在该温度下观察到的免疫效应方向：
//     青绿＝先天免疫（上：增强，下：抑制）；深蓝＝获得性免疫（上：增强，下：抑制）；
//     红色＝免疫基因表达（上：上调，下：下调，左：无上调/下调）。
//   左侧为各研究对应的自然温度范围，右侧为鱼种名称。条形、刻度与箭头位置均按原图逐像素量取。
// ─────────────────────────────────────────────────────────────────────────────
#set page(width: 13.0cm, height: 11.50cm, margin: 0pt)
#set text(font: "Arial", size: 6.6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1477
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))

// 颜色（原图取色）
#let cT = rgb("#59c9c3")   // 青绿：先天免疫
#let cB = rgb("#464d79")   // 深蓝：获得性免疫
#let cR = rgb("#eb6e6c")   // 红色：免疫基因表达
#let cOf = (T: cT, B: cB, R: cR)

// 实心块箭头：中心 (cx,cy)，总长 29px，头宽 24px，杆宽 9.5px，头长 13.5px
#let arrowIcon(cx, cy, dir, col) = {
  let L = 14.5
  let hl = 13.5
  let hw = 12.0
  let sw = 4.8
  let pts = if dir == "up" {
    ((cx, cy - L), (cx - hw, cy - L + hl), (cx - sw, cy - L + hl), (cx - sw, cy + L), (cx + sw, cy + L), (cx + sw, cy - L + hl), (cx + hw, cy - L + hl))
  } else if dir == "down" {
    ((cx, cy + L), (cx - hw, cy + L - hl), (cx - sw, cy + L - hl), (cx - sw, cy - L), (cx + sw, cy - L), (cx + sw, cy + L - hl), (cx + hw, cy + L - hl))
  } else if dir == "left" {
    ((cx - L, cy), (cx - L + hl, cy - hw), (cx - L + hl, cy - sw), (cx + L, cy - sw), (cx + L, cy + sw), (cx - L + hl, cy + sw), (cx - L + hl, cy + hw))
  } else {
    ((cx + L, cy), (cx + L - hl, cy - hw), (cx + L - hl, cy - sw), (cx - L, cy - sw), (cx - L, cy + sw), (cx + L - hl, cy + sw), (cx + L - hl, cy + hw))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: col, stroke: none)
}

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -11.50cm), fill: white, stroke: none)

  // ── 顶部图例 ──
  // 三条竖分隔线
  draw.line(P(717, 42), P(717, 143), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(1107, 42), P(1107, 143), stroke: (paint: black, thickness: 1.6pt))
  // 左列：先天免疫（每项两行）
  arrowIcon(447, 51, "up", cT)
  arrowIcon(448, 114, "down", cT)
  draw.content(P(478, 37), text(size: 5.4pt, [先天免疫活性]), anchor: "west")
  draw.content(P(478, 63), text(size: 5.4pt, [增强]), anchor: "west")
  draw.content(P(478, 100), text(size: 5.4pt, [先天免疫活性]), anchor: "west")
  draw.content(P(478, 126), text(size: 5.4pt, [受抑]), anchor: "west")
  // 中列：获得性免疫
  arrowIcon(790, 53, "up", cB)
  arrowIcon(790, 114, "down", cB)
  draw.content(P(822, 37), text(size: 5.4pt, [获得性免疫活性]), anchor: "west")
  draw.content(P(822, 63), text(size: 5.4pt, [增强]), anchor: "west")
  draw.content(P(822, 100), text(size: 5.4pt, [获得性免疫活性]), anchor: "west")
  draw.content(P(822, 126), text(size: 5.4pt, [受抑]), anchor: "west")
  // 右列：免疫基因表达
  arrowIcon(1176, 20, "up", cR)
  arrowIcon(1176, 81, "down", cR)
  arrowIcon(1176, 148, "left", cR)
  draw.content(P(1208, 14), text(size: 5.4pt, [免疫基因表达]), anchor: "west")
  draw.content(P(1208, 34), text(size: 5.4pt, [上调]), anchor: "west")
  draw.content(P(1208, 69), text(size: 5.4pt, [免疫基因表达]), anchor: "west")
  draw.content(P(1208, 91), text(size: 5.4pt, [下调]), anchor: "west")
  draw.content(P(1208, 139), text(size: 5.4pt, [免疫基因表达]), anchor: "west")
  draw.content(P(1208, 161), text(size: 5.4pt, [无上调/下调]), anchor: "west")

  // ── 坐标轴 ──
  draw.line(P(180, 323), P(180, 1369), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(178, 1353.5), P(1505, 1353.5), stroke: (paint: black, thickness: 1.6pt))
  // y 轴刻度与自然温度范围标签（右对齐到 x=155）
  for ty in (324.5, 453.5, 518.5, 600, 740.5, 813.5, 1087.5, 1155.5, 1223, 1291) {
    draw.line(P(163, ty), P(180, ty), stroke: (paint: black, thickness: 1.6pt))
  }
  let ylab(y, s) = draw.content(P(155, y), text(size: 5.4pt, s), anchor: "east")
  ylab(374, [3°–35°C])
  ylab(488.5, [10°–35°C])
  ylab(563.5, [10°–32°C])
  ylab(664.5, [10°–28°C])
  ylab(775, [8°–24°C])
  ylab(934.5, [10°–24°C])
  ylab(1128, [4°–20°C])
  ylab(1190.5, [0°–25°C])
  ylab(1262, [0°–15°C])
  // x 轴刻度（每 2°C，0°C 在 x=180，33.0px/°C）与每 4°C 的标签
  for k in range(0, 21) {
    let tx = 180 + 33.0 * 2 * k
    draw.line(P(tx, 1355), P(tx, 1376), stroke: (paint: black, thickness: 1.6pt))
    if calc.even(k) { draw.content(P(tx, 1391), text(size: 5.6pt, str(2 * k)), anchor: "center") }
  }
  draw.content(P(840, 1447), text(size: 6.8pt, [实验温度 (°C)]), anchor: "center")
  draw.content(P(21, 846), text(size: 6.8pt, rotate(-90deg, reflow: true, [自然温度范围])), anchor: "center")

  // ── 实验温度条（黑粗线 + 两端/内部竖短线）──
  for b in (
    (330.5, 1037, 1372, (1038, 1198, 1270, 1371,), "鲤 (Cyprinus carpio)"),
    (395.5, 576, 1103, (577, 842, 1102,), "鲤 (Cyprinus carpio)"),
    (464.5, 509, 1008, (510, 1006,), "鲤 (Cyprinus carpio)"),
    (532.5, 677, 1007, (678, 1006,), "斜带石斑鱼 (Epinephelus coioides)"),
    (601.5, 506, 974, (508, 543, 940, 972,), "斑点叉尾鮰 (Ictalurus punctatus)"),
    (676.5, 746, 943, (748, 942,), "欧洲鲈 (Dicentrarchus labrax)"),
    (737, 578, 1174, (579, 776, 974, 1172,), "欧洲鲈 (Dicentrarchus labrax)"),
    (808.5, 472, 1039, (473, 678, 880, 1038,), "牙鲆 (Paralichthys olivaceus)"),
    (881, 350, 1004, (352, 678, 1003,), "虹鳟 (Oncorhynchus mykiss)"),
    (951.5, 346, 844, (348, 576, 842,), "虹鳟 (Oncorhynchus mykiss)"),
    (1020, 244, 1175, (246, 312, 678, 842, 1174,), "虹鳟 (Oncorhynchus mykiss)"),
    (1154.5, 608, 1108, (609, 778, 976, 1106,), "三刺鱼 (Gasterosteus aculeatus)"),
    (1221.5, 440, 578, (442, 576,), "红鲑 (Oncorhynchus nerka)"),
    (1290, 212, 642, (214, 410, 640,), "大西洋鳕 (Gadus morhua)"),
  ) {
    let (by, bx0, bx1, ticks, name) = b
    draw.line(P(bx0, by), P(bx1, by), stroke: (paint: black, thickness: 1.5pt, cap: "round"))
    for tx in ticks { draw.line(P(tx, by - 11), P(tx, by + 11), stroke: (paint: black, thickness: 1.5pt, cap: "round")) }
    draw.content(P(bx1 + 30, by), text(size: 4.9pt, name), anchor: "west")
  }

  // ── 各条上方的免疫效应箭头 ──
  for a in (
    (1024, 303, "up"),
    (1180, 302, "down"),
    (1256, 302, "down"),
    (1358, 302, "down"),
    (564, 362, "up"),
    (1104, 365, "down"),
    (494, 436, "up"),
    (986, 436, "down"),
    (246, 988, "down"),
    (312, 988, "down"),
    (678, 988, "up"),
    (842, 988, "up"),
    (1174, 988, "down"),
    (596, 1124, "down"),
    (1078, 1124, "up"),
    (428, 1192, "up"),
    (564, 1192, "down"),
  ) { arrowIcon(a.at(0), a.at(1), a.at(2), cT) }
  for a in (
    (584, 367, "down"),
    (516, 439, "down"),
    (1018, 436, "up"),
    (508, 573, "down"),
    (542, 573, "down"),
    (972, 573, "up"),
    (938, 573, "up"),
    (748, 644, "down"),
    (942, 644, "up"),
    (579, 703, "down"),
    (774, 706, "down"),
    (1172, 703, "up"),
    (972, 707, "up"),
    (880, 775, "up"),
    (473, 776, "down"),
    (678, 776, "down"),
    (1038, 776, "down"),
    (348, 920, "down"),
    (576, 920, "up"),
    (843, 920, "up"),
    (622, 1124, "up"),
    (1106, 1124, "up"),
    (454, 1191, "down"),
    (590, 1192, "up"),
    (212, 1258, "down"),
    (410, 1258, "up"),
    (640, 1258, "up"),
  ) { arrowIcon(a.at(0), a.at(1), a.at(2), cB) }
  for a in (
    (1056, 302, "left"),
    (1211, 302, "left"),
    (1287, 302, "left"),
    (1386, 302, "up"),
    (680, 501, "up"),
    (1003, 501, "up"),
    (348, 852, "left"),
    (678, 852, "up"),
    (1003, 852, "up"),
    (246, 1061, "down"),
    (348, 1061, "left"),
    (771, 1122, "left"),
    (972, 1122, "left"),
    (1135, 1124, "up"),
  ) { arrowIcon(a.at(0), a.at(1), a.at(2), cR) }
})
