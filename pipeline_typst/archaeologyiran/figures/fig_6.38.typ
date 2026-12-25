// =====================================================================
// 图 6.38 —— 遗址东区（东南延伸区）中苏萨期建筑与烧毁建筑平面图
// 原图：figures/fig_6.38.jpg（602×692）
// 说明：黑色实心为烧毁建筑墙体（Burnt Building），双线为土坯墙轮廓，
//       圆圈为灰坑（Pit）与窑（Kiln），X 为高程点；横竖线为探方 R17–R19 /
//       S17–S19 的网格界线；右下角为图名与 0–5 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 602
#let H = 692
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.7pt)
#let thin = (paint: ink, thickness: 0.45pt)
#let grid = (paint: rgb("#444444"), thickness: 0.6pt)
#let bw = (paint: ink, thickness: 7pt)
#let bw2 = (paint: ink, thickness: 4pt)
#let wline = (paint: ink, thickness: 1.2pt)

// 实心黑墙
#let bwall(pts, th: 7pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: th))
// 圆形灰坑
#let pit(cx, cy, r, label: none, dx: 0, dy: -12) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: ln)
  if label != none {
    draw.content(P(cx + dx, cy + dy), text(size: 6.6pt)[#label], anchor: "center")
  }
}
// 散乱石块/砖块点群
#let rubble(x, y, w, h, n) = {
  for k in range(0, n) {
    let px = x + calc.rem(k * 37, w)
    let py = y + calc.rem(k * 53, h)
    let s = 2 + calc.rem(k * 7, 3)
    draw.rect(P(px, py), P(px + s, py + s * 0.7), fill: white, stroke: (paint: rgb("#555555"), thickness: 0.4pt))
  }
}
// 高程点 x + 数值
#let elev(x, y, s, dy: -9) = {
  draw.line(P(x - 3, y - 3), P(x + 3, y + 3), stroke: thin)
  draw.line(P(x + 3, y - 3), P(x - 3, y + 3), stroke: thin)
  draw.content(P(x, y + dy), text(size: 6.2pt)[#s], anchor: "center")
}
// 房间标签
#let lab(x, y, s, sz: 7.4pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(4, 4), P(598, 688), stroke: (paint: ink, thickness: 0.8pt))

  // ---------------- 网格线 ----------------
  draw.line(P(4, 90), P(598, 90), stroke: grid)
  draw.line(P(4, 398), P(598, 398), stroke: grid)
  draw.line(P(4, 418), P(598, 418), stroke: grid)
  draw.line(P(300, 4), P(300, 418), stroke: grid)
  draw.line(P(300, 418), P(300, 688), stroke: grid)
  for (x, y, s) in ((10, 78, "R17"), (575, 78, "S17"), (10, 388, "R18"), (575, 388, "S18"),
                    (10, 408, "R19"), (575, 408, "S19")) {
    lab(x, y, s, sz: 8.5pt)
  }
  // 指北针
  draw.line(P(38, 82), P(38, 28), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(38, 28), P(32, 40), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(38, 28), P(44, 40), stroke: (paint: ink, thickness: 1.4pt))
  lab(38, 16, "N", sz: 8pt)

  // ---------------- 上部：烧毁建筑（Burnt Building） ----------------
  // 外轮廓（土坯墙，阶梯状折线）
  let outl = ((200, 72), (238, 62), (250, 76), (268, 68), (276, 82), (292, 76),
    (300, 90), (316, 84), (322, 98), (344, 94), (350, 106), (388, 100), (400, 112),
    (422, 106), (428, 126), (412, 142), (416, 196), (436, 230), (420, 244),
    (432, 296), (410, 296), (398, 282), (398, 300), (380, 292), (378, 320),
    (350, 314), (340, 330), (306, 322), (300, 340), (254, 330), (250, 346),
    (196, 334), (190, 316), (160, 308), (154, 290), (168, 150), (190, 80))
  draw.line(..outl.map(p => P(p.at(0), p.at(1))), close: true, stroke: wline)
  // 内部土坯隔墙（双线细线）
  let inner = (
    ((204, 80), (236, 96), (290, 92), (310, 130), (260, 150), (210, 140)),
    ((214, 120), (252, 132), (252, 190), (224, 184)),
    ((236, 200), (260, 214), (260, 270), (236, 262)),
    ((276, 120), (318, 132), (322, 200), (286, 204)),
    ((286, 210), (322, 206)),
    ((198, 170), (232, 176), (236, 260), (204, 270)),
    ((300, 140), (360, 146), (360, 180), (312, 176)),
    ((320, 190), (372, 186), (380, 206)),
  )
  for s in inner {
    draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 0.9pt))
  }
  // 房间标注（上层）
  for (x, y, s) in ((286, 114, "913"), (366, 112, "914"), (332, 130, "912"), (360, 142, "909"),
                    (386, 156, "911"), (386, 190, "905"), (300, 176, "905W"), (362, 220, "903"),
                    (474, 196, "901N"), (268, 226, "901"), (324, 230, "904"), (446, 250, "906"),
                    (416, 300, "901"), (342, 310, "902")) {
    lab(x, y, s, sz: 7.2pt)
  }
  // 实心黑墙（烧毁建筑墙体）
  bwall(((310, 178), (316, 210), (336, 238), (350, 270)))
  bwall(((326, 200), (350, 222), (372, 216), (392, 186), (412, 180)))
  bwall(((350, 224), (346, 260), (364, 296)))
  bwall(((372, 216), (376, 250), (360, 300)))
  bwall(((400, 196), (398, 240), (410, 280)))
  bwall(((360, 214), (392, 206)))
  bwall(((316, 208), (304, 250), (322, 270)))
  bwall(((336, 262), (352, 252), (366, 288)))
  bwall(((276, 212), (288, 238), (274, 260)))
  bwall(((252, 252), (274, 262), (278, 296)))
  bwall(((286, 270), (312, 290), (346, 302)))
  // 下部黑色厚墙
  bwall(((310, 300), (370, 318), (414, 330)))
  bwall(((398, 286), (420, 306), (432, 318)))
  bwall(((378, 320), (414, 330)))
  // 905W 下散落砖块群
  rubble(316, 178, 46, 22, 28)
  // 901 小石块群
  rubble(214, 236, 26, 18, 14)
  rubble(360, 262, 18, 16, 10)
  // 左侧斜墙（含 925/915 区）细线
  draw.line(P(160, 290), P(196, 334), P(196, 300), stroke: wline)
  draw.line(P(176, 200), P(200, 214), P(200, 270), P(180, 280), close: true, stroke: ln)
  // 房间 915/916/921
  for (x, y, s) in ((196, 214, "915"), (176, 256, "916"), (216, 258, "921")) {
    lab(x, y, s, sz: 7pt)
  }
  // 高程
  elev(276, 242, "80.57")
  elev(340, 242, "81.83")
  elev(198, 236, "81.24")
  elev(204, 286, "80.36")
  elev(330, 310, "80.52")
  // 灰坑与窑（上部）
  pit(232, 322, 15, label: "坑", dx: 0, dy: 24)
  pit(264, 344, 18, label: "坑", dx: 0, dy: 24)
  draw.content(P(264, 372), text(size: 6.4pt)[79.78], anchor: "center")
  draw.content(P(264, 390), text(size: 6.4pt)[907], anchor: "center")
  // 下部标注
  for (x, y, s) in ((206, 354, "913"), (246, 366, "909"), (322, 352, "915"),
                    (388, 352, "918"), (412, 332, "S18: 919")) {
    lab(x, y, s, sz: 7pt)
  }
  pit(414, 354, 13, label: none)
  draw.content(P(412, 376), text(size: 6.4pt)[80.75], anchor: "center")

  // ================= 下部 R19：中苏萨期建筑 =================
  // ---- 901N / 901 建筑（黑色 T 形墙） ----
  lab(152, 434, "901N", sz: 7pt)
  bwall(((150, 456), (172, 458), (204, 480), (224, 492)), th: 7pt)
  bwall(((160, 458), (162, 476)))
  bwall(((176, 462), (170, 486)))
  bwall(((204, 480), (200, 510)))
  bwall(((222, 490), (232, 478), (236, 500), (224, 512)))
  lab(190, 506, "901", sz: 7pt)
  // 灰坑群（901N 北）
  pit(216, 438, 13, label: "Full 的 BRBs", dx: -30, dy: -10)
  pit(206, 452, 11, label: "坑", dx: 0, dy: -14)
  pit(228, 452, 14, label: "坑", dx: 0, dy: 26)
  draw.content(P(226, 468), text(size: 6.2pt)[78.93], anchor: "center")
  draw.content(P(226, 480), text(size: 6.2pt)[79.58], anchor: "center")
  lab(232, 412, "905", sz: 7pt)
  // 两小 Pit
  pit(160, 520, 11, label: "坑", dx: 0, dy: 22)
  pit(190, 520, 11, label: "坑", dx: 0, dy: 22)
  lab(160, 548, "901S", sz: 6.4pt)
  // 窑
  draw.line(P(226, 532), P(230, 548), P(236, 554), P(244, 548), P(246, 532), stroke: ln)
  draw.line(P(228, 536), P(232, 548), P(238, 552), stroke: ln)
  lab(216, 558, "窑", sz: 6.4pt)
  draw.content(P(226, 566), text(size: 6pt)[80.75], anchor: "center")
  lab(216, 546, "906", sz: 6.4pt)

  // ---- 918N / 918S 建筑（黑色折墙） ----
  bwall(((302, 462), (332, 458), (336, 480)), th: 7pt)
  bwall(((332, 458), (334, 500)))
  bwall(((334, 500), (344, 520), (342, 560)))
  bwall(((342, 560), (318, 556), (300, 550)))
  bwall(((334, 500), (302, 548)))
  bwall(((300, 548), (304, 566)))
  lab(330, 490, "918N", sz: 7pt)
  lab(322, 580, "918S", sz: 7pt)
  // 918 附近灰坑
  pit(312, 440, 12, label: "坑", dx: -26, dy: -4)
  pit(316, 470, 12, label: "坑", dx: 0, dy: 22)
  pit(308, 520, 13, label: "坑", dx: -28, dy: 4)
  pit(294, 560, 13, label: "坑", dx: 0, dy: 24)
  // 915/916 标注
  lab(334, 424, "915", sz: 7pt)
  lab(284, 446, "916", sz: 7pt)
  // 高程
  elev(278, 488, "80.30", dy: 6)
  elev(214, 506, "80.20", dy: 6)

  // ---- 右侧孤立墙 901 与 Archaic Walls ----
  bwall(((396, 468), (408, 470), (410, 492)), th: 7pt)
  bwall(((392, 494), (406, 496), (408, 512)), th: 7pt)
  lab(416, 504, "901", sz: 7pt)
  // 灰坑
  pit(424, 464, 13, label: "坑", dx: 0, dy: -14)
  draw.content(P(404, 448), text(size: 6.2pt)[80.82], anchor: "center")
  pit(494, 448, 14, label: "坑", dx: 0, dy: -16)
  // 可能更早的墙
  lab(520, 492, "可能的古风期墙体", sz: 7pt)
  bwall(((512, 512), (520, 514), (518, 536)), th: 6pt)
  draw.content(P(520, 552), text(size: 6.4pt)[79.58], anchor: "center")
  bwall(((552, 518), (562, 520), (558, 542)), th: 6pt)
  draw.content(P(554, 550), text(size: 6.4pt)[74.25], anchor: "center")

  // ---------------- 图名与比例尺 ----------------
  draw.content(P(432, 616), text(size: 10pt, weight: "bold")[东 区 (东南 extension)], anchor: "center")
  draw.content(P(432, 636), text(size: 9pt)[苏西亚纳中期 建筑], anchor: "center")
  draw.content(P(432, 654), text(size: 9pt)[烧毁建筑], anchor: "center")
  // 比例尺（0–5 m）
  let sx = 462
  let sy = 672
  for k in range(0, 5) {
    let fc = if calc.rem(k, 2) == 0 { ink } else { white }
    draw.rect(P(sx + k * 17, sy), P(sx + (k + 1) * 17, sy + 5), fill: fc, stroke: (paint: ink, thickness: 0.4pt))
  }
  draw.content(P(sx, sy + 14), text(size: 6.6pt)[0], anchor: "center")
  draw.content(P(sx + 85, sy + 14), text(size: 6.6pt)[5 m], anchor: "center")
})