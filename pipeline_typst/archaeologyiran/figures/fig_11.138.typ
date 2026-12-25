// =====================================================================
// 图 11.138 —— 阿契美尼德帝国时期苏萨的物资流通网络示意图
// 原图：figures/fig_11.138.jpg（991×494）
// 说明：以苏萨为中心的物资流向图：橙色为装饰材料（decorative materials），
//       蓝色为木材（timber），绿色为砖（brick），粉色为石料（stone）。
//       底图为伊朗高原及周边地区的简化地理轮廓与区域名称。
//       坐标按原图像素量取（左上原点），y 轴翻转。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 991
#let H = 494
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let orange = rgb("#dd8448")
#let blue = rgb("#5479b5")
#let green = rgb("#4f9e77")
#let pink = rgb("#cc7fa0")
#let sea = rgb("#c3c3c3")
#let land = rgb("#f6f6f4")
#let land2 = rgb("#e9e9e6")

// 二次贝塞尔采样
#let qpts(p0, p1, p2, n: 30) = {
  let out = ()
  for k in range(0, n + 1) {
    let t = k / n
    let x = (1 - t) * (1 - t) * p0.at(0) + 2 * (1 - t) * t * p1.at(0) + t * t * p2.at(0)
    let y = (1 - t) * (1 - t) * p0.at(1) + 2 * (1 - t) * t * p1.at(1) + t * t * p2.at(1)
    out.push((x, y))
  }
  out
}

// 绘制物资流带（曲线 + 箭头）
#let flow(p0, p1, p2, col, w: 8.0) = {
  let pts = qpts(p0, p1, p2)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: w * 0.32pt))
  // 末端箭头（由最后一段方向计算）
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  let hw = w * 1.05
  let hl = w * 2.2
  draw.line(
    P(b.at(0), b.at(1)),
    P(b.at(0) - ux * hl + px * hw, b.at(1) - uy * hl + py * hw),
    P(b.at(0) - ux * hl - px * hw, b.at(1) - uy * hl - py * hw),
    close: true, fill: col, stroke: none)
}

// 区域名称
#let rlabel(x, y, s, sz: 6.6pt, rot: 0deg) = draw.content(
  P(x, y),
  if rot == 0deg { text(size: sz, fill: rgb("#6a6a6a"))[#s] }
  else { text(size: sz, fill: rgb("#6a6a6a"), rotate(rot, reflow: true)[#s]) },
  anchor: "center")

// 城市点与名称
#let city(x, y, s, side: "east") = {
  draw.circle(P(x, y), radius: 2.0 * u, fill: rgb("#222222"), stroke: none)
  draw.content(P(x + (if side == "east" { 6 } else { -6 }), y - 5), text(size: 5.6pt)[#s], anchor: if side == "east" { "west" } else { "east" })
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: land, stroke: none)

  // ---------------- 地形明暗底纹（简化色块） ----------------
  // 扎格罗斯—安纳托利亚—高原山地的浅灰起伏带
  for (cx, cy, rx, ry) in (
    (120, 180, 60, 35), (230, 140, 55, 28), (320, 100, 50, 30), (420, 90, 45, 25),
    (300, 220, 40, 25), (520, 120, 45, 30), (560, 180, 35, 30), (610, 120, 35, 25),
    (720, 140, 60, 35), (800, 110, 50, 30), (880, 150, 45, 40), (900, 250, 40, 35),
    (760, 280, 40, 25), (700, 230, 30, 20), (640, 270, 30, 15),
  ) {
    draw.circle(P(cx, cy), radius: rx * u * 0.42, fill: land2, stroke: none)
  }

  // ---------------- 海洋与海湾 ----------------
  // 地中海（左侧）
  let med = ((0, 118), (45, 110), (95, 108), (160, 125), (175, 160), (165, 200), (175, 235),
             (155, 270), (120, 250), (100, 215), (60, 225), (30, 205), (0, 210))
  draw.line(..med.map(p => P(p.at(0), p.at(1))), close: true, fill: sea, stroke: (paint: rgb("#8f8f8f"), thickness: 0.5pt))
  // 里海（上中）
  let casp = ((520, 20), (555, 8), (600, 10), (640, 22), (650, 55), (630, 88), (595, 100),
              (560, 95), (535, 70), (520, 45))
  draw.line(..casp.map(p => P(p.at(0), p.at(1))), close: true, fill: sea, stroke: (paint: rgb("#8f8f8f"), thickness: 0.5pt))
  // 波斯湾（中下）
  let pg = ((500, 290), (530, 300), (550, 335), (585, 350), (600, 380), (640, 400), (650, 435),
            (700, 472), (760, 494), (735, 494), (675, 465), (625, 430), (580, 415), (548, 385),
            (520, 350), (498, 320))
  draw.line(..pg.map(p => P(p.at(0), p.at(1))), close: true, fill: sea, stroke: (paint: rgb("#8f8f8f"), thickness: 0.5pt))
  // 阿曼海（右下）
  let oman = ((715, 400), (790, 390), (880, 405), (991, 420), (991, 494), (780, 494), (745, 450), (715, 430))
  draw.line(..oman.map(p => P(p.at(0), p.at(1))), close: true, fill: sea, stroke: (paint: rgb("#8f8f8f"), thickness: 0.5pt))

  // ---------------- 主要河流（细灰线） ----------------
  let rivers = (
    ((235, 150), (260, 200), (300, 235), (360, 270), (430, 285), (480, 290)),
    ((330, 150), (370, 195), (410, 235), (460, 270), (495, 295)),
    ((895, 180), (900, 240), (905, 300), (880, 350), (900, 400), (930, 440)),
    ((700, 130), (720, 170), (760, 210), (820, 240)),
  )
  for rv in rivers {
    draw.line(..rv.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#a8a8a8"), thickness: 0.45pt))
  }

  // ---------------- 区域名称 ----------------
  rlabel(22, 14, "INDIA", sz: 6.0pt)
  rlabel(38, 70, "CARIA")
  rlabel(12, 128, "IONIA", sz: 5.8pt)
  rlabel(372, 32, "ARMENIA")
  rlabel(246, 164, "ASSYRIA")
  rlabel(368, 236, "BABYLONIA")
  rlabel(490, 150, "MEDIA")
  rlabel(650, 150, "PARTHIA")
  rlabel(920, 72, "BADAKHSHAN", sz: 5.6pt)
  rlabel(835, 98, "BACTRIA")
  rlabel(748, 202, "CHORASMIA", sz: 5.8pt)
  rlabel(922, 148, "GANDARA")
  rlabel(812, 294, "ARACHOSIA")
  rlabel(930, 268, "SATAGYDIA", sz: 5.8pt)
  rlabel(766, 356, "DRANGIANA", sz: 5.8pt)
  rlabel(736, 424, "SAGARTIA", sz: 5.6pt)
  rlabel(736, 438, "(CARMANIA)", sz: 5.6pt)
  rlabel(926, 452, "INDUS", sz: 6.0pt)
  rlabel(205, 398, "ARABIA")
  rlabel(52, 412, "EGYPT")
  rlabel(158, 484, "NUBIA")
  rlabel(560, 302, "埃兰", sz: 5.8pt)
  rlabel(650, 350, "PERSIA")
  rlabel(688, 460, "MAKA", sz: 5.8pt)
  // 海洋名称（斜体）
  draw.content(P(100, 244), text(size: 6.4pt, style: "italic", fill: rgb("#707070"))[地中海], anchor: "center")
  draw.content(P(582, 78), text(size: 6.2pt, style: "italic", fill: rgb("#707070"))[里海], anchor: "center")
  draw.content(P(556, 396), text(size: 6.2pt, style: "italic", fill: rgb("#707070"))[波斯湾], anchor: "center")
  draw.content(P(806, 466), text(size: 6.2pt, style: "italic", fill: rgb("#707070"))[阿曼湾], anchor: "center")

  // ---------------- 物资流带 ----------------
  // 装饰材料（橙色）：来自印度、卡里亚、埃及、努比亚、中亚与印度
  flow((92, 22), (350, 46), (478, 220), orange, w: 12.0)     // gold（印度）
  flow((26, 68), (250, 62), (476, 224), orange, w: 11.0)     // Caria
  flow((70, 408), (200, 272), (478, 234), orange, w: 10.0)   // silver, ebony
  flow((62, 425), (150, 350), (475, 240), orange, w: 11.0)   // ivory（埃及）
  flow((160, 488), (86, 380), (100, 300), orange, w: 13.0)
  // 上面一条需经两段折线：补充中间曲线段
  flow((100, 300), (240, 265), (480, 226), orange, w: 13.0)
  flow((826, 290), (650, 312), (480, 240), orange, w: 9.0)   // ivory（阿拉霍西亚）
  flow((985, 352), (700, 412), (498, 248), orange, w: 9.5)   // ivory（印度）
  flow((870, 8), (650, 118), (480, 228), orange, w: 11.0)    // lapis lazuli, cornelian
  flow((852, 86), (650, 170), (478, 230), orange, w: 10.0)   // gold（巴克特里亚）
  flow((742, 186), (600, 250), (482, 233), orange, w: 9.0)   // turquoise
  // 木材（蓝色）
  flow((225, 188), (340, 220), (470, 228), blue, w: 10.0)    // cedar timber
  flow((910, 168), (940, 315), (760, 360), blue, w: 11.0)    // timber（犍陀罗）
  flow((760, 360), (640, 345), (492, 248), blue, w: 11.0)
  flow((650, 388), (610, 320), (494, 246), blue, w: 8.0)     // teak timber
  // 砖（绿色）
  flow((452, 210), (470, 220), (486, 230), green, w: 7.0)
  // 石料（粉色）
  flow((520, 236), (505, 236), (490, 231), pink, w: 4.5)

  // 重新叠加区域名称，避免被流带遮挡
  rlabel(22, 14, "INDIA", sz: 6.0pt)
  rlabel(38, 70, "CARIA")
  rlabel(12, 128, "IONIA", sz: 5.8pt)
  rlabel(372, 32, "ARMENIA")
  rlabel(246, 164, "ASSYRIA")
  rlabel(368, 236, "BABYLONIA")
  rlabel(490, 150, "MEDIA")
  rlabel(650, 150, "PARTHIA")
  rlabel(920, 72, "BADAKHSHAN", sz: 5.6pt)
  rlabel(835, 98, "BACTRIA")
  rlabel(748, 202, "CHORASMIA", sz: 5.8pt)
  rlabel(922, 148, "GANDARA")
  rlabel(812, 294, "ARACHOSIA")
  rlabel(930, 268, "SATAGYDIA", sz: 5.8pt)
  rlabel(766, 356, "DRANGIANA", sz: 5.8pt)
  rlabel(736, 424, "SAGARTIA", sz: 5.6pt)
  rlabel(736, 438, "(CARMANIA)", sz: 5.6pt)
  rlabel(926, 452, "INDUS", sz: 6.0pt)
  rlabel(205, 398, "ARABIA")
  rlabel(52, 412, "EGYPT")
  rlabel(158, 484, "NUBIA")
  rlabel(560, 302, "埃兰", sz: 5.8pt)
  rlabel(650, 350, "PERSIA")
  rlabel(688, 460, "MAKA", sz: 5.8pt)

  // ---------------- 城市点 ----------------
  city(486, 231, "苏萨", side: "east")
  draw.circle(P(486, 231), radius: 4.0 * u, fill: none, stroke: (paint: rgb("#222222"), thickness: 0.8pt))
  city(411, 212, "巴比伦", side: "west")
  city(503, 149, "Hamadan", side: "east")
  city(487, 161, "贝希斯敦", side: "west")
  city(569, 281, "波斯波利斯", side: "west")
  city(604, 281, "帕萨尔加德", side: "east")
  city(186, 231, "Jerusalem", side: "east")
  city(73, 295, "Memphis", side: "east")
  city(114, 404, "Thebes", side: "east")

  // ---------------- 物资流标签 ----------------
  let flabel(x, y, s, rot: 0deg) = draw.content(
    P(x, y),
    text(size: 5.8pt, rotate(rot, reflow: true)[#s]),
    anchor: "center")
  flabel(202, 16, "金")
  flabel(286, 198, "雪松木材", rot: 12deg)
  flabel(212, 278, "银, ebony", rot: -6deg)
  flabel(326, 282, "象牙", rot: 4deg)
  flabel(744, 266, "象牙")
  flabel(930, 360, "象牙")
  flabel(808, 44, "青金石, cornelian", rot: 27deg)
  flabel(760, 106, "金", rot: 22deg)
  flabel(676, 208, "绿松石", rot: 18deg)
  flabel(862, 302, "木材", rot: -62deg)
  flabel(604, 348, "柚木木材", rot: -52deg)

  // ---------------- 图例 ----------------
  let lx = 286
  let ly = 398
  for (i, (nm, col)) in (("木材", blue), ("石", pink), ("砖", green), ("装饰 materials", orange)).enumerate() {
    let yy = ly + i * 22
    draw.rect(P(lx, yy), P(lx + 11, yy + 11), fill: col, stroke: none)
    draw.content(P(lx + 17, yy + 5.5), text(size: 6.8pt)[#nm], anchor: "west")
  }
})
