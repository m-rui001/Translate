// =====================================================================
// 图 9.2 —— 上图：铀/锕/钍衰变链（同图 9.1）；下图：环境中的天然放射性核素
// 原图：fig_9.2.png（1242×1490 px）
// 纯 CeTZ 手绘：复用 9.1 的核素节点与衰变箭头；下方为手绘景观
// （房屋、山体、河流、土壤、树木）与各类天然放射性核素标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1242
#let H = 1490
#let wcm = 17
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, fill: black, anchor: "center", weight: "regular", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight, ..a)[#s], anchor: anchor)
}

#let cU = rgb("#4e2a5e")
#let cRn = rgb("#6fc4e0")
#let cPo = rgb("#8e3a7a")
#let cPb = rgb("#1f4f8f")
#let navy = rgb("#26356e")
#let grayline = rgb("#c8c8c8")

// ---------- 核素节点与衰变箭头（同图 9.1） ----------
#let node(x, y, mass, elem, half, col, r: 20) = {
  draw.circle(P(x, y), radius: (r + 3.5) * u, fill: rgb("#e9e9f0"), stroke: (paint: rgb("#bcbcc8"), thickness: 1pt))
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: (paint: rgb("#f4f4fa"), thickness: 1.6pt))
  let content = text(size: 8pt, fill: white)[
    #text(size: 10pt, weight: "bold")[#super[#mass]#elem] \
    #text(size: 6.2pt, weight: "bold")[#half]
  ]
  draw.content(P(x, y), content, anchor: "center")
}

#let decay(a, b, r1: 20, r2: 20, lab: "a", ldx: 0, ldy: 0) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let sx = a.at(0) + ux * (r1 + 4)
  let sy = a.at(1) + uy * (r1 + 4)
  let ex = b.at(0) - ux * (r2 + 5)
  let ey = b.at(1) - uy * (r2 + 5)
  draw.line(P(sx, sy), P(ex, ey), stroke: (paint: rgb("#5a5a5a"), thickness: 1.4pt))
  draw.line(P(ex, ey), P(ex - ux * 9 - uy * 4, ey - uy * 9 + ux * 4), stroke: (paint: rgb("#5a5a5a"), thickness: 1.4pt))
  draw.line(P(ex, ey), P(ex - ux * 9 + uy * 4, ey - uy * 9 - ux * 4), stroke: (paint: rgb("#5a5a5a"), thickness: 1.4pt))
  draw.content(P((sx + ex) / 2 + ldx, (sy + ey) / 2 + ldy), text(size: 9pt, fill: black)[#lab], anchor: "center")
}

// ---------- 景观元素 ----------
// 松树（多层三角形）
#let pine(cx, base, h, col: rgb("#3f7a48")) = {
  draw.rect(P(cx - 4, base - 20), P(cx + 4, base), fill: rgb("#6a4a2a"), stroke: none)
  for k in range(3) {
    let top = base - 20 - h + k * h * 0.32
    let bot = base - 20 - (h * 0.38 - k * h * 0.28)
    let ww = h * (0.20 + k * 0.07)
    let pts = (P(cx, top), P(cx - ww, bot), P(cx + ww, bot))
    draw.line(pts.at(0), pts.at(1), pts.at(2), close: true, fill: col, stroke: (paint: col.darken(20%), thickness: 1pt))
  }
}

// 圆冠树
#let broad(cx, base, h, col: rgb("#6fa85a")) = {
  draw.rect(P(cx - 5, base - 34), P(cx + 5, base), fill: rgb("#7a5a3a"), stroke: none)
  draw.line(P(cx, base - 30), P(cx - 18, base - h + 10), stroke: (paint: rgb("#7a5a3a"), thickness: 5pt))
  draw.line(P(cx, base - 30), P(cx + 20, base - h + 12), stroke: (paint: rgb("#7a5a3a"), thickness: 5pt))
  draw.circle(P(cx - 16, base - h + 8), radius: h * 0.24 * u, fill: col, stroke: none)
  draw.circle(P(cx + 18, base - h + 10), radius: h * 0.22 * u, fill: col, stroke: none)
  draw.circle(P(cx, base - h - 2), radius: h * 0.28 * u, fill: col.lighten(8%), stroke: none)
}

// 黄色核素圆点
#let ydot(x, y) = {
  draw.circle(P(x, y), radius: 4.2 * u, fill: rgb("#f0dc50"), stroke: (paint: rgb("#c9b030"), thickness: 0.8pt))
}

// 橙色波浪辐射箭头（向下）
#let wavy(x, y1, y2, col: rgb("#e8b04a")) = {
  let pts = ()
  let n = 10
  for i in range(n + 1) {
    let t = i / n
    pts.push(P(x + 4 * calc.sin(t * 360deg), y1 + t * (y2 - y1)))
  }
  draw.line(..pts, stroke: (paint: col, thickness: 2pt))
  draw.line(P(x + 4 * calc.sin(360deg), y2), P(x - 5, y2 - 8), stroke: (paint: col, thickness: 2pt))
  draw.line(P(x, y2), P(x + 6, y2 - 8), stroke: (paint: col, thickness: 2pt))
}

// 火山烟
#let smoke(cx, cy, s) = {
  draw.circle(P(cx, cy), radius: 14 * s * u, fill: rgb("#b8b8b8"), stroke: none)
  draw.circle(P(cx + 14 * s, cy - 8 * s), radius: 18 * s * u, fill: rgb("#c8c8c8"), stroke: none)
  draw.circle(P(cx + 34 * s, cy - 10 * s), radius: 14 * s * u, fill: rgb("#d0d0d0"), stroke: none)
  draw.circle(P(cx + 48 * s, cy - 4 * s), radius: 10 * s * u, fill: rgb("#d8d8d8"), stroke: none)
}

// 草丛
#let grass(x, y, s: 1) = {
  for k in (-1, 0, 1) {
    draw.line(P(x, y), P(x + k * 6 * s, y - 14 * s), stroke: (paint: rgb("#3f7a48"), thickness: 1.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============================================================
  // 上：图 9.1 三条衰变链
  // ============================================================
  draw.circle(P(72, 88), radius: 33 * u, fill: rgb("#e9e9f0"), stroke: (paint: rgb("#bcbcc8"), thickness: 1.2pt))
  draw.circle(P(72, 88), radius: 28 * u, fill: cU, stroke: (paint: rgb("#f4f4fa"), thickness: 2pt))
  draw.content(P(72, 88), text(size: 12pt, fill: white)[#super[238]#text(weight: "bold")[U]], anchor: "center")
  draw.line(P(112, 88), P(152, 88), stroke: (paint: grayline, thickness: 2pt))
  draw.content(P(164, 88), text(size: 18pt, fill: navy, weight: "bold")[铀衰变链], anchor: "west")
  draw.circle(P(500, 258), radius: 36 * u, fill: rgb("#e9e9f0"), stroke: (paint: rgb("#bcbcc8"), thickness: 1.2pt))
  draw.circle(P(500, 258), radius: 31 * u, fill: cU, stroke: (paint: rgb("#f4f4fa"), thickness: 2pt))
  draw.content(P(500, 258), text(size: 12pt, fill: white)[#super[235]#text(weight: "bold")[U]], anchor: "center")
  draw.line(P(540, 258), P(580, 258), stroke: (paint: grayline, thickness: 2pt))
  draw.content(P(593, 258), text(size: 18pt, fill: navy, weight: "bold")[锕衰变链], anchor: "west")
  draw.circle(P(912, 88), radius: 33 * u, fill: rgb("#e9e9f0"), stroke: (paint: rgb("#bcbcc8"), thickness: 1.2pt))
  draw.circle(P(912, 88), radius: 28 * u, fill: cU, stroke: (paint: rgb("#f4f4fa"), thickness: 2pt))
  draw.content(P(912, 88), text(size: 12pt, fill: white)[#super[232]#text(weight: "bold")[Th]], anchor: "center")
  draw.line(P(952, 88), P(992, 88), stroke: (paint: grayline, thickness: 2pt))
  draw.content(P(1004, 88), text(size: 18pt, fill: navy, weight: "bold")[钍衰变链], anchor: "west")

  // 铀系节点
  let U = (
    (238, "U", "45 亿年", 72, 215, cU), (234, "Th", "24.1 天", 68, 270, cU),
    (234, "Pa", "1.17 分钟", 121, 245, cU), (234, "U", "245,500\n年", 169, 216, cU),
    (230, "Th", "75,380\n年", 170, 269, cU), (226, "Ra", "1602\n年", 169, 323, cU),
    (222, "Rn", "3.8 天", 168, 375, cRn), (218, "Po", "3.1\n分钟", 168, 429, cPo),
    (214, "Pb", "26.8\n分钟", 168, 483, cPb), (214, "Bi", "19.9\n分钟", 223, 460, cPb),
    (214, "Po", "1.64 微秒", 274, 434, cPo), (210, "Pb", "22.3 年", 277, 486, cPb),
    (210, "Bi", "5.01 天", 323, 460, cPb), (210, "Po", "138 天", 368, 433, cPo),
    (206, "Pb", "稳定", 365, 485, cPb),
  )
  for (m, e, h, x, y, c) in U { node(x, y, m, e, h, c) }
  decay((72, 215), (68, 270), lab: "α", ldx: 14, ldy: 0)
  decay((68, 270), (121, 245), lab: "β", ldx: 2, ldy: -16)
  decay((121, 245), (169, 216), lab: "β", ldx: -4, ldy: 18)
  decay((169, 216), (170, 269), lab: "α", ldx: 14, ldy: 0)
  decay((170, 269), (169, 323), lab: "α", ldx: 14, ldy: 0)
  decay((169, 323), (168, 375), lab: "α", ldx: 14, ldy: 0)
  decay((168, 375), (168, 429), lab: "α", ldx: 14, ldy: 0)
  decay((168, 429), (168, 483), lab: "α", ldx: 14, ldy: 0)
  decay((168, 483), (223, 460), lab: "β", ldx: 0, ldy: 18)
  decay((223, 460), (274, 434), lab: "β", ldx: 0, ldy: 18)
  decay((274, 434), (277, 486), lab: "α", ldx: 14, ldy: 0)
  decay((277, 486), (323, 460), lab: "β", ldx: 0, ldy: 18)
  decay((323, 460), (368, 433), lab: "β", ldx: 0, ldy: 18)
  decay((368, 433), (365, 485), lab: "α", ldx: 14, ldy: 0)

  // 锕系节点
  let A = (
    (235, "U", "7.1×10⁸\n年", 547, 365, cU), (231, "Th", "25.52 h", 544, 413, cU),
    (231, "Pa", "32,760 年", 598, 393, cU), (227, "Ac", "21.772\n年", 642, 364, cU),
    (227, "Th", "18.68\n天", 643, 414, cU), (223, "Ra", "11.43\n天", 643, 466, cU),
    (223, "Rn", "3.96 秒", 643, 520, cRn), (215, "Po", "1.78×10⁻³\n秒", 644, 572, cPo),
    (211, "Pb", "36.1\n分钟", 644, 625, cPb), (211, "Bi", "2.14\n分钟", 691, 599, cPb),
    (207, "Tl", "4.8 分钟", 691, 652, cPb), (207, "Pb", "稳定", 742, 627, cPb),
  )
  for (m, e, h, x, y, c) in A { node(x, y, m, e, h, c, r: 15) }
  decay((547, 365), (544, 413), r1: 15, r2: 15, lab: "α", ldx: 14, ldy: 0)
  decay((544, 413), (598, 393), r1: 15, r2: 15, lab: "β", ldx: 0, ldy: -14)
  decay((598, 393), (642, 364), r1: 15, r2: 15, lab: "α", ldx: 0, ldy: -14)
  decay((642, 364), (643, 414), r1: 15, r2: 15, lab: "β", ldx: 14, ldy: 0)
  decay((643, 414), (643, 466), r1: 15, r2: 15, lab: "α", ldx: 14, ldy: 0)
  decay((643, 466), (643, 520), r1: 15, r2: 15, lab: "α", ldx: 14, ldy: 0)
  decay((643, 520), (644, 572), r1: 15, r2: 15, lab: "α", ldx: 14, ldy: 0)
  decay((644, 572), (644, 625), r1: 15, r2: 15, lab: "α", ldx: 14, ldy: 0)
  decay((644, 625), (691, 599), r1: 15, r2: 15, lab: "β", ldx: 0, ldy: 14)
  decay((691, 599), (691, 652), r1: 15, r2: 15, lab: "α", ldx: 14, ldy: 0)
  decay((691, 652), (742, 627), r1: 15, r2: 15, lab: "β", ldx: 0, ldy: 14)

  // 钍系节点
  let ThN = (
    (232, "Th", "1.43×10¹⁰\n年", 947, 192, cU), (228, "Ra", "5.7 年", 946, 248, cU),
    (228, "Ac", "6.1 分钟", 997, 220, cU), (228, "Th", "1.9 年", 1042, 195, cU),
    (224, "Ra", "3.6 天", 1042, 248, cU), (220, "Rn", "45 秒", 1042, 300, cRn),
    (216, "Po", "0.14 秒", 1042, 352, cPo), (212, "Pb", "10.6 分钟", 1043, 404, cPb),
    (212, "Bi", "61\n分钟", 1089, 384, cPb), (208, "Tl", "3.1\n分钟", 1089, 438, cPb),
    (212, "Po", "3×10⁻⁷ 秒", 1146, 351, cPo), (208, "Pb", "稳定", 1146, 406, cPb),
  )
  for (m, e, h, x, y, c) in ThN { node(x, y, m, e, h, c, r: 14) }
  decay((947, 192), (946, 248), r1: 14, r2: 14, lab: "α", ldx: 14, ldy: 0)
  decay((946, 248), (997, 220), r1: 14, r2: 14, lab: "β", ldx: 0, ldy: -14)
  decay((997, 220), (1042, 195), r1: 14, r2: 14, lab: "β", ldx: 0, ldy: -14)
  decay((1042, 195), (1042, 248), r1: 14, r2: 14, lab: "α", ldx: 14, ldy: 0)
  decay((1042, 248), (1042, 300), r1: 14, r2: 14, lab: "α", ldx: 14, ldy: 0)
  decay((1042, 300), (1042, 352), r1: 14, r2: 14, lab: "α", ldx: 14, ldy: 0)
  decay((1042, 352), (1043, 404), r1: 14, r2: 14, lab: "α", ldx: 14, ldy: 0)
  decay((1043, 404), (1089, 384), r1: 14, r2: 14, lab: "β", ldx: 0, ldy: 14)
  decay((1089, 384), (1089, 438), r1: 14, r2: 14, lab: "α", ldx: 14, ldy: 0)
  decay((1089, 384), (1146, 351), r1: 14, r2: 14, lab: "β", ldx: 0, ldy: -14)
  decay((1089, 438), (1146, 406), r1: 14, r2: 14, lab: "β", ldx: 0, ldy: 14)
  decay((1146, 351), (1146, 406), r1: 14, r2: 14, lab: "α", ldx: 14, ldy: 0)

  // 图题
  draw.content(P(10, 704), text(size: 15pt, weight: "bold")[图 9.1  铀（含铀 #super[238]U 与锕系 #super[235]U）及钍衰变链], anchor: "west")

  // ============================================================
  // 下：环境中的天然放射性核素（景观示意）
  // ============================================================
  // 标题横幅
  draw.rect(P(8, 782), P(1234, 838), fill: rgb("#7e2a7e"), stroke: none)
  draw.content(P(620, 810), text(size: 25pt, fill: white, weight: "bold")[环境中的天然放射性核素], anchor: "center")

  // 天空底色
  draw.rect(P(8, 838), P(1234, 1010), fill: rgb("#eaf6fb"), stroke: none)

  // 远山/地平线绿地
  draw.rect(P(8, 1008), P(1234, 1300), fill: rgb("#6faa55"), stroke: none)
  // 土壤层
  draw.rect(P(8, 1290), P(1234, 1484), fill: rgb("#6a4f3a"), stroke: none)
  draw.line(P(8, 1290), P(1234, 1290), stroke: (paint: rgb("#4a3526"), thickness: 2pt))

  // 山体（灰褐色火山锥）
  draw.line(P(570, 960), P(660, 890), P(700, 905), P(740, 890), P(808, 962), close: true, fill: rgb("#8a8a84"), stroke: (paint: rgb("#6a6a64"), thickness: 1.6pt))
  // 火山口与熔岩
  draw.line(P(692, 902), P(700, 920), P(712, 906), stroke: (paint: rgb("#e86a2a"), thickness: 5pt))
  smoke(708, 872, 0.9)
  smoke(770, 880, 0.7)

  // 蜿蜒河流（浅蓝带深色岸）
  let river = (
    P(360, 1008), P(450, 1008), P(455, 1014), P(430, 1026), P(465, 1040), P(500, 1056),
    P(540, 1068), P(585, 1084), P(590, 1096), P(560, 1112), P(530, 1130), P(535, 1150),
    P(575, 1168), P(615, 1190), P(618, 1214), P(575, 1240), P(520, 1272), P(480, 1290),
    P(480, 1340), P(520, 1370), P(610, 1400), P(650, 1440), P(620, 1484), P(330, 1484),
    P(300, 1430), P(240, 1390), P(200, 1350), P(200, 1318), P(260, 1290), P(330, 1268),
    P(395, 1240), P(430, 1210), P(432, 1180), P(390, 1150), P(350, 1120), P(360, 1095),
    P(420, 1075), P(450, 1056), P(430, 1040), P(390, 1024), P(360, 1016),
  )
  draw.line(..river, close: true, fill: rgb("#8fd0ec"), stroke: (paint: rgb("#5aa8cc"), thickness: 2pt))

  // ================= 树木 =================
  // 左上远树丛
  for i in range(7) {
    broad(18 + i * 22, 1010, 34 + calc.rem(i, 3) * 6, col: rgb("#5f9a4a"))
  }
  // 左侧针叶树
  pine(165, 1045, 130)
  pine(228, 1040, 128)
  pine(268, 1035, 90)
  // 中左圆冠树
  broad(540, 1045, 105, col: rgb("#7fb060"))
  // 河右针叶
  pine(735, 1090, 130)
  pine(820, 1085, 120)
  pine(862, 1050, 105)
  pine(930, 1045, 110)
  // 右上远树丛与针叶
  for i in range(8) {
    broad(970 + i * 20, 950, 30 + calc.rem(i, 2) * 8, col: rgb("#639a4c"))
  }
  pine(1085, 990, 100, col: rgb("#4f7a50"))
  pine(1150, 985, 95, col: rgb("#4f7a50"))
  pine(1210, 990, 105, col: rgb("#4f7a50"))
  // 右中圆冠树
  broad(1120, 1160, 150, col: rgb("#7fb060"))
  broad(1185, 1190, 130, col: rgb("#6fa85a"))
  // 草丛
  for (gx, gy) in ((430, 1052), (720, 1148), (790, 1160), (960, 1130), (1040, 1070), (1190, 1450), (880, 1180), (310, 1170)) {
    grass(gx, gy, s: 1.2)
  }

  // ================= 左：房屋 =================
  // 主体
  draw.rect(P(22, 1098), P(204, 1230), fill: rgb("#f2c84a"), stroke: (paint: rgb("#c9a02a"), thickness: 1.6pt))
  // 屋顶
  draw.line(P(8, 1098), P(112, 1030), P(218, 1098), close: true, fill: rgb("#d94a3a"), stroke: (paint: rgb("#a82a1a"), thickness: 1.6pt))
  // 烟囱
  draw.rect(P(60, 1038), P(84, 1072), fill: rgb("#b84a3a"), stroke: none)
  // 门
  draw.rect(P(104, 1152), P(148, 1230), fill: rgb("#a02a1a"), stroke: (paint: rgb("#7a1a0a"), thickness: 1.6pt))
  draw.circle(P(140, 1196), radius: 3.5 * u, fill: rgb("#f2d050"), stroke: none)
  // 窗
  for (wx, wy) in ((34, 1132), (164, 1132)) {
    draw.rect(P(wx, wy), P(wx + 36, wy + 34), fill: rgb("#f8f0d8"), stroke: (paint: rgb("#c95a2a"), thickness: 3pt))
    draw.line(P(wx + 18, wy), P(wx + 18, wy + 34), stroke: (paint: rgb("#c95a2a"), thickness: 2pt))
    draw.line(P(wx, wy + 17), P(wx + 36, wy + 17), stroke: (paint: rgb("#c95a2a"), thickness: 2pt))
  }
  // 屋顶上方氡标注
  ydot(98, 1072)
  ydot(140, 1072)
  T(96, 1052, [220Rn], size: 8pt, fill: rgb("#4a4a6a"))
  T(146, 1052, [222Rn], size: 8pt, fill: rgb("#4a4a6a"))
  T(104, 1088, [主要来源], size: 10pt, fill: rgb("#3a4a8a"), weight: "bold")
  // 建筑上方波浪箭头
  for wx in (34, 58, 82) { wavy(wx, 1012, 1052) }
  T(70, 992, [建筑材料], size: 10pt, fill: rgb("#3a4a8a"), anchor: "west")
  T(70, 1005, [释放的辐射], size: 10pt, fill: rgb("#3a4a8a"), anchor: "west")

  // 建筑右侧标注
  T(212, 1062, [建筑材料中的], size: 10pt, fill: rgb("#3a4a8a"), anchor: "west")
  T(212, 1076, [放射性核素], size: 10pt, fill: rgb("#3a4a8a"), anchor: "west")
  for (i, s) in (("238U 衰变链", 0), ("235U 衰变链", 1), ("232Th 衰变链", 2), ("40K", 3)).enumerate() {
    let yy = 1096 + i * 16
    ydot(214, yy)
    T(224, yy, s, size: 9pt, fill: rgb("#3a4a8a"), anchor: "west")
  }

  // ================= 左上：宇宙成因 =================
  T(120, 858, [宇宙成因], size: 10pt, fill: rgb("#3a4a8a"), anchor: "west")
  T(120, 872, [放射性核素], size: 10pt, fill: rgb("#3a4a8a"), anchor: "west")
  ydot(136, 892); T(146, 892, [7Be], size: 9pt, fill: rgb("#3a4a8a"), anchor: "west")
  ydot(164, 902); T(174, 902, [14C], size: 9pt, fill: rgb("#3a4a8a"), anchor: "west")
  ydot(190, 884); T(200, 884, [3H], size: 9pt, fill: rgb("#3a4a8a"), anchor: "west")
  T(360, 846, [宇宙成因辐射], size: 10pt, fill: rgb("#3a4a8a"))
  for wx in (300, 330, 360, 390) { wavy(wx, 866, 922) }

  // ================= 中上：陆地辐射 =================
  T(626, 848, [陆地辐射], size: 10pt, fill: rgb("#3a4a8a"))
  for wx in (660, 682, 704) { wavy(wx, 862, 922) }
  T(704, 910, [238U 衰变链], size: 9pt, fill: rgb("#3a4a8a"), anchor: "west")
  T(704, 927, [40K], size: 9pt, fill: rgb("#3a4a8a"), anchor: "west")
  T(704, 944, [235U 衰变链], size: 9pt, fill: rgb("#3a4a8a"), anchor: "west")
  T(704, 961, [232Th 衰变链], size: 9pt, fill: rgb("#3a4a8a"), anchor: "west")
  for yy in (906, 923, 940, 957) { ydot(694, yy) }
  T(660, 986, [陆地放射性核素（岩石）], size: 10pt, fill: rgb("#3a4a8a"))

  // ================= 右上：火山活动 =================
  T(900, 852, [与火山活动], size: 10pt, fill: rgb("#3a4a8a"), anchor: "west")
  T(900, 866, [相关的放射性核素], size: 10pt, fill: rgb("#3a4a8a"), anchor: "west")
  ydot(884, 884); T(892, 884, [222Rn], size: 9pt, fill: rgb("#3a4a8a"), anchor: "west")
  ydot(920, 897); T(928, 897, [210Pb], size: 9pt, fill: rgb("#3a4a8a"), anchor: "west")
  ydot(852, 914); T(860, 914, [212Pb], size: 9pt, fill: rgb("#3a4a8a"), anchor: "west")

  // ================= 右中：陆地辐射（土壤上方） =================
  T(944, 1222, [陆地辐射], size: 10pt, fill: rgb("#3a4a8a"))
  for wx in (930, 950, 970, 990) { wavy(wx, 1238, 1280) }

  // ================= 土中（右下） =================
  T(885, 1318, [40K], size: 9pt, fill: rgb("#f2f2f2"), anchor: "west")
  ydot(880, 1330)
  T(950, 1318, [238U 衰变链], size: 9pt, fill: rgb("#f2f2f2"), anchor: "west")
  ydot(942, 1330)
  T(950, 1338, [235U 衰变链], size: 9pt, fill: rgb("#f2f2f2"), anchor: "west")
  ydot(942, 1350)
  T(950, 1358, [232Th 衰变链], size: 9pt, fill: rgb("#f2f2f2"), anchor: "west")
  ydot(942, 1370)
  T(944, 1284, [陆地放射性核素（土壤）], size: 10pt, fill: rgb("#3a4a8a"))

  // ================= 水中（底部中央） =================
  T(510, 1318, [水体（地下水与地表水）中的放射性核素], size: 10pt, fill: rgb("#1a4a7a"))
  let wpts = (
    ("14C", 390, 1346), ("40K", 440, 1340), ("238U decay chain", 480, 1340),
    ("3H", 470, 1364), ("235U decay chain", 480, 1360),
    ("232Th decay chain", 480, 1380),
  )
  // 逐项绘制定位（避免重叠，按原图两列）
  ydot(392, 1350); T(398, 1350, [14C], size: 9pt, fill: rgb("#1a4a7a"), anchor: "west")
  ydot(446, 1344); T(454, 1344, [40K], size: 9pt, fill: rgb("#1a4a7a"), anchor: "west")
  ydot(478, 1350); T(486, 1350, [238U 衰变链], size: 9pt, fill: rgb("#1a4a7a"), anchor: "west")
  ydot(400, 1372); T(408, 1372, [3H], size: 9pt, fill: rgb("#1a4a7a"), anchor: "west")
  ydot(478, 1368); T(486, 1368, [235U 衰变链], size: 9pt, fill: rgb("#1a4a7a"), anchor: "west")
  ydot(478, 1386); T(486, 1386, [232Th 衰变链], size: 9pt, fill: rgb("#1a4a7a"), anchor: "west")

  // 右下角来源
  T(1226, 1474, [Created in BioRender.com], size: 7pt, fill: rgb("#f2f2f2"), anchor: "east")
})
