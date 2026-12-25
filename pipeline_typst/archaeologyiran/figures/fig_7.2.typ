// =====================================================================
// 图 7.2 —— 原埃兰时期遗址分布图（伊朗与美索不达米亚，1–36）
// 原图：figures/fig_7.2.jpg（1055×687）
// 说明：灰阶地形底图（扎格罗斯山地、高原与低地平原），里海（Caspian Sea）与
//       波斯湾（Persian Gulf）为灰色块面，河流为细线。编号 1–36 对应遗址；
//       橙色方块 = 出土原埃兰文字（Proto-Elamite texts），蓝圈 = 原埃兰
//       滚筒印章（Proto-Elamite cylinder seals），碗形符号 = 彩陶器
//       （Polychrome vessels）。底部为 1–36 名称图例、符号图例、指北针与
//       0–500 km 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1055
#let H = 687
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let sea = rgb("#a9a9a9")
#let relief = rgb("#e2e2e2")
#let relief2 = rgb("#d0d0d0")
#let orange = rgb("#e08030")
#let blue = rgb("#2f7ec0")
#let ln = (paint: ink, thickness: 0.6pt)
#let thin = (paint: rgb("#8a8a8a"), thickness: 0.4pt)

// 阴影地形块（灰阶示意）
#let ridge(pts, fill: relief2) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: none)
// 河流（浅灰曲线）
#let river(pts) = draw.hobby(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#9a9a9a"), thickness: 0.7pt))

// 遗址点：黑圆 + 编号；可选 extra: "text"（橙方块）、"seal"（蓝圈）、"bowl"（碗）
#let site(x, y, n, txt: false, seal: false, bowl: false) = {
  if txt {
    draw.rect(P(x - 7, y - 6), P(x + 7, y + 6), fill: orange, stroke: (paint: rgb("#8a4a10"), thickness: 0.4pt))
    draw.content(P(x, y), text(size: 5pt, fill: rgb("#f6f6f6"))[#n], anchor: "center")
  } else {
    draw.circle(P(x, y), radius: 8 * u, fill: ink, stroke: ink)
    draw.content(P(x, y), text(size: 5pt, fill: rgb("#ffffff"))[#n], anchor: "center")
  }
  if seal {
    draw.circle(P(x + 14, y - 10), radius: 5 * u, fill: blue, stroke: (paint: rgb("#1a4a7a"), thickness: 0.4pt))
    draw.circle(P(x + 14, y - 10), radius: 2 * u, fill: white, stroke: none)
  }
  if bowl {
    // 彩陶碗形小符号（置于编号右下）
    draw.line(P(x - 8, y + 11), P(x + 8, y + 11), P(x + 4, y + 18), P(x - 4, y + 18), close: true,
      fill: rgb("#f0f0f0"), stroke: (paint: ink, thickness: 0.4pt))
    draw.line(P(x - 6, y + 13), P(x + 6, y + 13), stroke: (paint: ink, thickness: 0.8pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 地图范围裁剪（白底 + 地形示意） =================
  draw.rect(P(4, 4), P(1051, 524), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 里海（上部灰色块）
  draw.line(P(468, 4), P(480, 26), P(524, 40), P(566, 34), P(610, 46), P(660, 40), P(700, 26),
    P(724, 4), close: true, fill: sea, stroke: (paint: rgb("#555555"), thickness: 0.8pt))
  draw.content(P(590, 24), text(size: 9pt, style: "italic", fill: rgb("#333333"))[里海], anchor: "center")
  // 波斯湾（中下灰色块）
  draw.line(P(392, 470), P(420, 442), P(464, 432), P(516, 452), P(560, 494), P(606, 528),
    P(640, 524), P(610, 480), P(568, 432), P(524, 404), P(470, 398), P(424, 424), P(400, 444),
    close: true, fill: sea, stroke: (paint: rgb("#555555"), thickness: 0.8pt))
  draw.content(P(500, 470), text(size: 9pt, style: "italic", fill: rgb("#333333"))[波斯湾], anchor: "center")

  // 扎格罗斯山地与高原的灰阶地形块（示意）
  let ridges = (
    ((60, 90), (160, 70), (250, 96), (310, 130), (280, 170), (190, 150), (110, 160), (50, 130)),
    ((240, 170), (360, 150), (460, 180), (520, 220), (470, 260), (380, 240), (300, 250), (240, 210)),
    ((300, 270), (420, 260), (520, 300), (560, 360), (500, 390), (420, 360), (340, 370), (290, 320)),
    ((520, 120), (640, 90), (740, 110), (800, 150), (760, 190), (660, 170), (570, 180), (520, 150)),
    ((660, 200), (780, 180), (880, 210), (930, 270), (880, 320), (780, 300), (700, 300), (650, 250)),
    ((380, 130), (470, 110), (560, 130), (600, 170), (540, 190), (460, 170), (400, 170)),
    ((160, 220), (250, 210), (300, 260), (260, 300), (180, 290), (140, 260)),
    ((600, 310), (720, 300), (820, 340), (860, 400), (780, 430), (680, 410), (610, 370)),
    ((820, 360), (940, 350), (1000, 400), (998, 470), (920, 480), (850, 430), (800, 400)),
    ((380, 400), (460, 380), (520, 420), (540, 470), (480, 480), (420, 450), (370, 430)),
    ((60, 260), (140, 250), (200, 300), (170, 350), (90, 340), (50, 300)),
  )
  for r in ridges { ridge(r) }
  // 地形细碎阴影斑（点阵，增加起伏感）
  for i in range(160) {
    let fx = calc.fract(i * 0.6180339 + 0.13)
    let fy = calc.fract(i * 0.7548776 + 0.37)
    let x = 20 + 1010 * fx
    let y = 20 + 480 * fy
    if y < 110 and x > 470 and x < 720 { } else {
      draw.line(P(x, y), P(x + 12, y - 4), P(x + 20, y + 3), stroke: (paint: rgb("#c8c8c8"), thickness: 0.6pt))
    }
  }
  // 河流（底格里斯/幼发拉底/卡伦/塞菲德鲁德等示意）
  river(((160, 60), (200, 140), (230, 230), (240, 320), (280, 410), (330, 470)))
  river(((260, 80), (300, 160), (320, 240), (340, 320), (380, 400), (410, 450)))
  river(((520, 200), (560, 260), (610, 330), (640, 400), (660, 470)))
  river(((640, 130), (660, 160), (700, 180), (730, 200)))
  river(((880, 320), (860, 380), (820, 440), (800, 500)))

  // 国界线（淡虚线，示意）
  draw.line(P(50, 120), P(120, 110), P(180, 130), P(240, 140), P(300, 170), P(360, 150),
    P(420, 160), P(480, 140), P(540, 150), P(600, 170), P(660, 160), P(720, 190),
    P(790, 200), P(860, 250), P(920, 300), P(980, 360), P(1020, 400),
    stroke: (paint: rgb("#9a9a9a"), thickness: 0.45pt, dash: (4pt, 3pt)))

  // ================= 遗址编号点（1–36） =================
  // 西部/北部边缘
  site(62, 128, 7, seal: true)
  site(245, 126, 12)
  site(560, 160, 11, bowl: true)
  site(615, 175, 10)
  site(700, 130, 26, seal: true)
  site(590, 126, 4, txt: true, bowl: true)
  // 中部高原
  site(400, 176, 2, seal: true)
  site(430, 172, 6)
  site(300, 200, 25)
  site(312, 214, 27)
  site(302, 230, 24)
  site(305, 270, 8)
  site(340, 335, 9)
  site(370, 322, 29, bowl: true)
  site(346, 392, 17, bowl: true)
  site(348, 396, 27)
  site(320, 406, 36, seal: true)
  site(340, 412, 35)
  // 中央（德黑兰—卡尚—亚兹德一线）
  site(580, 206, 30)
  site(550, 212, 13)
  site(570, 250, 1, seal: true, bowl: true)
  site(475, 310, 16, seal: true)
  site(470, 282, 21, bowl: true)
  site(482, 276, 22)
  site(460, 292, 23, seal: true)
  site(500, 460, 33)
  site(505, 446, 34)
  site(520, 462, 32)
  site(495, 482, 19)
  site(510, 482, 20)
  site(480, 490, 28, txt: true, seal: true, bowl: true)
  site(600, 470, 30, bowl: true)
  // 东南部（克尔曼—锡斯坦）
  site(730, 420, 18, bowl: true)
  site(760, 446, 3)
  site(742, 442, 5)
  site(790, 480, 31, txt: true, seal: true, bowl: true)
  site(850, 456, 32, seal: true)
  site(870, 492, 10)
  site(960, 378, 15, seal: true)
  site(930, 370, 16, txt: true)
  site(735, 380, 14)
  // 中南部（法尔斯）
  site(480, 270, 21)

  // ================= 图例：遗址名称 1–36（六列） =================
  let names = (
    (1, "阿里斯曼"), (2, "丘加马兰"), (3, "丘加米什"), (4, "埃里都"), (5, "法拉"), (6, "戈丁泰佩"),
    (7, "哈布巴卡比拉"), (8, "杰姆代特·奈斯尔"), (9, "科纳尔桑达尔"), (10, "马赫图塔巴德"), (11, "梅马纳塔巴德"), (12, "尼尼微"),
    (13, "戈利达尔维什"), (14, "沙赫达德"), (15, "沙赫里·索赫塔"), (16, "肖加勒"), (17, "苏萨"), (18, "塔勒·伊布利斯"),
    (19, "塔勒·库雷"), (20, "塔勒·马利扬"), (21, "塔勒·卡里卜"), (22, "塔勒·格塞尔"), (23, "泰佩·森贾尔"), (24, "泰勒·古巴"),
    (25, "泰勒·马德胡尔"), (26, "泰勒·拉祖克"), (27, "泰勒洛"), (28, "泰佩·希萨尔"), (29, "泰佩·奥兹巴基"), (30, "泰佩·锡亚勒克"),
    (31, "泰佩·索法林"), (32, "泰佩·叶海亚"), (33, "托勒·努拉巴德"), (34, "托勒·斯皮德"), (35, "乌尔"), (36, "乌鲁克—瓦尔卡"),
  )
  let colx = (26, 196, 366, 520, 684, 840)
  for n in names {
    let idx = n.at(0) - 1
    let col = calc.floor(idx / 6)
    let row = calc.rem(idx, 6)
    draw.content(P(colx.at(col), 542 + row * 17), text(size: 7.2pt)[#(n.at(0))    #(n.at(1))], anchor: "west")
  }

  // ================= 符号图例（右下） =================
  let lx = 1008
  draw.rect(P(lx, 546), P(lx + 18, 558), fill: orange, stroke: (paint: rgb("#8a4a10"), thickness: 0.4pt))
  draw.content(P(lx + 26, 552), text(size: 7.4pt)[原埃兰文字], anchor: "west")
  draw.circle(P(lx + 9, 586), radius: 7 * u, fill: blue, stroke: (paint: rgb("#1a4a7a"), thickness: 0.4pt))
  draw.circle(P(lx + 9, 586), radius: 2.5 * u, fill: white, stroke: none)
  draw.content(P(lx + 26, 586), text(size: 7.4pt)[原埃兰滚印], anchor: "west")
  draw.line(P(lx + 2, 616), P(lx + 18, 616), P(lx + 14, 626), P(lx + 6, 626), close: true,
    fill: rgb("#f0f0f0"), stroke: ink)
  draw.line(P(lx + 4, 619), P(lx + 16, 619), stroke: ink)
  draw.content(P(lx + 26, 620), text(size: 7.4pt)[彩陶器皿], anchor: "west")

  // ================= 指北针与比例尺 =================
  // 指北针（左下）
  draw.line(P(34, 610), P(34, 574), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(34, 574), P(26, 590), P(34, 586), P(42, 590), close: true, fill: ink, stroke: none)
  draw.content(P(22, 570), text(size: 11pt)[N], anchor: "center")
  // 比例尺 0–500 km
  let sx0 = 78
  let sy = 642
  let seg = 30
  for k in range(10) {
    draw.rect(P(sx0 + k * seg, sy), P(sx0 + (k + 1) * seg, sy + 6),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.content(P(sx0 - 4, sy - 10), text(size: 8pt)[0], anchor: "center")
  draw.content(P(sx0 + 10 * seg + 44, sy - 10), text(size: 8pt)[500 km], anchor: "center")
})
