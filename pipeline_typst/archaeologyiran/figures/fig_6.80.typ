// =====================================================================
// 图 6.80 —— 伊朗高原及周边公元前 5700–3200 年遗址分布与文字/印章出土图
// 原图：figures/fig_6.80.jpg（1118×831）
// 说明：灰色地形晕渲为示意近似；圆点颜色表示三期（5700–5000、
//       5000–4000、4000–3200 BC），遗址旁小符号表示出土遗物类型；
//       右下为图例，左下为指北针与 0–500 km 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1118
#let H = 831
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let c1 = rgb("#7e2f6b")
#let c2 = rgb("#c060a0")
#let c3 = rgb("#e090c0")
#let sea = rgb("#b3b3b3")
#let land = rgb("#eeeeee")

// 多边形填充
#let poly(pts, fill, stroke: none, sw: 0.5pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill,
    stroke: if stroke == none { none } else { (paint: stroke, thickness: sw) })
}
// 内陆水体/盐沼
#let lake(x, y, rx, ry) = draw.circle(P(x, y), radius: rx * u, fill: rgb("#d0d0d0"), stroke: none)

// 遗址小符号
#let sym(x, y, kind) = {
  let s = 5
  if kind == "tri" {
    draw.line(P(x - s, y + s), P(x + s, y + s), P(x, y - s), close: true, stroke: (paint: ink, thickness: 0.5pt))
  } else if kind == "sq" {
    draw.rect(P(x - s, y - s), P(x + s, y + s), stroke: (paint: ink, thickness: 0.5pt))
  } else if kind == "circ" {
    draw.circle(P(x, y), radius: s * u, stroke: (paint: ink, thickness: 0.5pt))
  } else if kind == "十字" {
    draw.circle(P(x, y), radius: s * u, stroke: (paint: ink, thickness: 0.5pt))
    draw.line(P(x - s * 0.7, y - s * 0.7), P(x + s * 0.7, y + s * 0.7), stroke: (paint: ink, thickness: 0.5pt))
    draw.line(P(x - s * 0.7, y + s * 0.7), P(x + s * 0.7, y - s * 0.7), stroke: (paint: ink, thickness: 0.5pt))
  } else if kind == "trap" {
    draw.line(P(x - s, y - s * 0.7), P(x + s, y - s * 0.7), P(x + s * 0.6, y + s * 0.8), P(x - s * 0.6, y + s * 0.8), close: true, stroke: (paint: ink, thickness: 0.5pt))
  } else if kind == "点" {
    draw.circle(P(x, y), radius: 2.8 * u, fill: rgb("#6a6a6a"), stroke: none)
  }
}

// 遗址点：彩色圆 + 名称 + 若干小符号
#let site(x, y, col, name, lx, ly, symbols: (), anchor: "west") = {
  draw.circle(P(x, y), radius: 7 * u, fill: col, stroke: (paint: rgb("#7a5a6a"), thickness: 0.4pt))
  draw.content(P(lx, ly), text(size: 6.8pt)[#name], anchor: anchor)
  for (dx, dy, k) in symbols {
    sym(x + dx, y + dy, k)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(2, 2), P(1116, 829), stroke: (paint: rgb("#444444"), thickness: 0.6pt))

  // ---------------- 地形晕渲（示意） ----------------
  let terrain = (
    ((0, 10), (180, 0), (300, 60), (420, 120), (520, 180), (620, 150), (740, 100),
      (900, 60), (1020, 130), (1116, 180), (1116, 320), (980, 280), (840, 290),
      (720, 330), (600, 390), (480, 430), (400, 500), (300, 560), (160, 520),
      (40, 420), (0, 300)),
    ((0, 250), (120, 280), (240, 360), (380, 430), (520, 500), (640, 570),
      (760, 640), (880, 700), (1000, 730), (1116, 760), (1116, 828), (900, 828),
      (760, 760), (620, 700), (500, 640), (360, 610), (220, 600), (80, 560), (0, 520)),
  )
  for t in terrain {
    poly(t, rgb("#e6e6e6"))
  }
  // 较浅地形斑块
  for b in (((180, 180), (300, 140), (380, 220), (320, 300), (200, 260)),
            ((560, 220), (700, 180), (800, 240), (720, 330), (600, 320)),
            ((840, 260), (980, 250), (1080, 330), (960, 400), (840, 360)),
            ((300, 360), (440, 340), (520, 430), (440, 520), (320, 470)),
            ((560, 420), (680, 440), (760, 530), (660, 610), (560, 540))) {
    poly(b, rgb("#ededed"))
  }
  // 山脉阴影（深灰薄带）
  for (x1, y1, x2, y2, w) in (
    (120, 100, 360, 250, 28), (360, 250, 560, 330, 24), (560, 330, 760, 420, 22),
    (760, 420, 1040, 560, 26), (260, 420, 520, 560, 24), (520, 560, 760, 680, 22),
    (700, 90, 980, 220, 22),
  ) {
    let pts = ()
    let dx = x2 - x1
    let dy = y2 - y1
    let len = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / len * w
    let ny = dx / len * w
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#d8d8d8"), thickness: w * u * 0.6))
    draw.line(P(x1 + 20, y1 - 8), P(x2 - 30, y2 - 10), stroke: (paint: rgb("#d0d0d0"), thickness: w * u * 0.35))
  }

  // ---------------- 里海、波斯湾与湖泊 ----------------
  poly(((310, 20), (350, 3), (386, 12), (420, 3), (462, 16), (505, 8), (540, 40),
    (570, 52), (590, 42), (600, 80), (582, 108), (592, 142), (560, 180), (540, 190),
    (520, 172), (492, 180), (462, 180), (430, 172), (400, 190), (370, 195), (340, 185),
    (320, 160), (305, 120), (296, 80), (300, 40)), sea)
  draw.content(P(450, 98), text(size: 11pt, style: "italic")[里海], anchor: "center")
  // 波斯湾
  poly(((345, 560), (372, 558), (398, 580), (420, 600), (440, 630), (465, 665),
    (485, 700), (495, 740), (520, 780), (560, 810), (610, 826), (660, 831), (300, 831),
    (300, 720), (340, 660), (350, 610)), sea)
  draw.content(P(395, 665), text(size: 11pt, style: "italic")[波斯湾], anchor: "center")
  // 湖泊/盐沼
  lake(560, 250, 14, 7)
  lake(590, 320, 16, 8)
  lake(600, 345, 10, 5)
  lake(320, 620, 10, 12)
  lake(420, 640, 8, 6)
  lake(700, 560, 12, 8)
  // 主要河流（细灰线）
  let rivers = (
    ((120, 60), (150, 120), (140, 180), (170, 260), (220, 330), (260, 420), (300, 500), (330, 560)),
    ((380, 120), (400, 200), (420, 280), (440, 340), (470, 380)), 
    ((520, 200), (540, 260), (560, 320), (580, 380), (600, 450), (640, 520), (660, 600), (700, 650)),
    ((760, 180), (780, 240), (820, 300), (840, 380), (860, 460), (900, 520), (960, 560)),
    ((980, 140), (1000, 200), (1040, 260), (1060, 330)),
    ((220, 240), (200, 300), (190, 360), (160, 410)),
  )
  for r in rivers {
    draw.line(..r.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#bcbcbc"), thickness: 0.7pt))
  }

  // ---------------- 遗址点 ----------------
  // 北部/西北
  site(320, 205, c2, "Tepe Karvansara", 355, 198, symbols: ((10, 6, "tri"), (22, 6, "trap")))
  site(390, 236, c1, "泰佩·扎格赫", 372, 225, anchor: "east", symbols: ((8, 12, "trap"),))
  site(275, 240, c2, "Tepe Gheshlagh", 190, 240, anchor: "east", symbols: ((10, 14, "tri"),))
  site(350, 247, c3, "Alou", 365, 246, symbols: ((10, 6, "trap"),))
  site(340, 276, c3, "Ghabrestan", 365, 276)
  site(480, 282, c2, "泰佩·索法林", 500, 270, symbols: ((12, 12, "tri"), (24, 12, "sq"), (36, 12, "circ")))
  site(580, 243, c2, "泰佩·希萨尔", 596, 252, symbols: ((8, 16, "十字"), (20, 16, "sq")))
  site(450, 300, c2, "Qara Tepe", 466, 294, symbols: ((6, 12, "十字"),))
  site(235, 290, c3, "Nad Ali Beig", 214, 290, anchor: "east", symbols: ((10, 8, "tri"),))
  site(266, 278, c2, "Seh Gabi", 280, 283, symbols: ((8, 10, "十字"),))
  site(265, 322, c2, "戈丁泰佩", 282, 318, symbols: ((8, 6, "tri"), (8, 16, "trap")))
  site(225, 335, c2, "奇加萨布兹", 196, 345, anchor: "east")
  site(275, 345, c3, "泰佩·吉延", 290, 350, symbols: ((8, 2, "trap"),))
  site(445, 365, c3, "泰佩·锡亚勒克", 466, 350, symbols: ((8, 14, "十字"), (20, 14, "circ"), (32, 14, "sq")))
  site(725, 385, c3, "Chakhmaghlokh", 735, 404, anchor: "east", symbols: ((0, 18, "十字"),))
  // 西部/扎格罗斯
  site(170, 390, c3, "Hakalan", 145, 395, anchor: "east", symbols: ((10, 4, "十字"),))
  site(230, 395, c3, "卡姆塔尔兰", 242, 412, symbols: ((8, 10, "十字"),))
  site(160, 410, c3, "Dum Gar-e", 130, 418, anchor: "east", symbols: ((10, -6, "trap"),))
  draw.content(P(128, 428), text(size: 6.8pt)[Parchineh], anchor: "east")
  site(200, 425, c3, "Jaffarabad", 210, 416, symbols: ((8, 10, "trap"),))
  site(235, 415, c3, "泰佩·萨卜兹", 252, 385, symbols: ((12, 14, "trap"),))
  site(300, 435, c3, "Tepe Sharafabad", 312, 438, symbols: ((10, 8, "tri"), (22, 8, "trap")))
  site(330, 440, c3, "丘加米什", 330, 452, symbols: ((8, 12, "tri"),))
  site(240, 450, c3, "苏萨", 262, 458, symbols: ((10, 8, "tri"), (22, 8, "十字")))
  // 南部/东南
  site(460, 480, c3, "Tal-e Mash Karim", 478, 470, symbols: ((10, 12, "tri"), (22, 12, "sq")))
  site(490, 510, c3, "Tappeh Mehr Ali", 508, 502, symbols: ((10, 10, "十字"),))
  site(535, 543, c3, "Tall-e Bakun A", 550, 532, symbols: ((10, -2, "tri"), (22, -2, "trap"), (34, -2, "十字")))
  site(375, 553, c3, "Tol-e Chega Sofla", 398, 545, symbols: ((8, -10, "十字"),))
  // 原图未标河流名称（仅灰色水系线）

  // 零散小灰点（未命名遗址/对比点）
  let dots = ((215, 180), (250, 210), (280, 150), (195, 250), (330, 160), (350, 180),
    (300, 240), (420, 210), (470, 220), (520, 210), (640, 190), (700, 200), (760, 230),
    (840, 180), (900, 210), (930, 190), (960, 230), (990, 260), (1020, 240),
    (760, 280), (800, 320), (860, 340), (900, 390), (950, 430), (680, 300), (650, 360),
    (620, 420), (600, 470), (700, 480), (730, 560), (760, 620), (800, 640), (780, 680),
    (700, 700), (640, 660), (560, 620), (480, 620), (430, 580), (520, 580),
    (140, 350), (120, 420), (100, 480), (150, 520), (180, 560), (230, 580),
    (300, 260), (360, 330), (400, 420), (450, 450), (500, 460), (560, 500),
    (620, 540), (660, 600), (100, 200), (80, 240), (130, 150), (170, 120), (230, 100),
    (280, 80), (340, 100), (400, 140), (460, 160), (540, 130), (600, 120), (660, 140),
    (720, 120), (780, 100), (860, 90), (920, 120), (980, 100), (1040, 160), (1080, 200))
  for d in dots {
    draw.circle(P(d.at(0), d.at(1)), radius: 3 * u, fill: rgb("#6a6a6a"), stroke: none)
  }

  // ---------------- 图例 ----------------
  draw.rect(P(888, 478), P(1098, 812), fill: white, stroke: (paint: rgb("#666666"), thickness: 0.6pt))
  let leg = ((c1, "5700-5000 公元前"), (c2, "5000-4000 公元前"), (c3, "4000-3200 公元前"))
  for (i, l) in leg.enumerate() {
    let (col, nm) = l
    let y = 500 + i * 24
    draw.circle(P(910, y), radius: 7.5 * u, fill: col, stroke: (paint: rgb("#7a5a6a"), thickness: 0.4pt))
    draw.content(P(928, y), text(size: 7pt)[#nm], anchor: "west")
  }
  // 符号图例
  let sle = (("tri", "筹码"), ("trap", "封泥"), ("十字", "印章"), ("circ", "滚印"),
    ("sq", "数字泥板"), ("trap", "数字—表意泥板"), ("十字", "压印 陶器"),
    ("circ", "封泥球"), ("sq", "封泥泥板"), ("trap", "刻铭泥板"))
  for (i, s) in sle.enumerate() {
    let y = 592 + i * 21
    sym(910, y, s.at(0))
    draw.content(P(926, y), text(size: 7pt)[#s.at(1)], anchor: "west")
  }
  // 图例中的附加小图标（原图有圆圈纹饰等细节，此处同为符号示意）

  // ---------------- 指北针 ----------------
  draw.line(P(65, 700), P(65, 760), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(65, 700), P(52, 728), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(65, 700), P(78, 728), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(52, 728), P(65, 718), P(78, 728), stroke: (paint: ink, thickness: 1.4pt))
  draw.content(P(65, 690), text(size: 11pt)[N], anchor: "center")

  // ---------------- 比例尺 ----------------
  let sx = 50
  let sy = 800
  for k in range(0, 6) {
    let fc = if calc.rem(k, 2) == 0 { ink } else { white }
    draw.rect(P(sx + k * 44, sy), P(sx + (k + 1) * 44, sy + 8), fill: fc, stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.content(P(sx, sy - 12), text(size: 8pt)[0], anchor: "center")
  draw.content(P(sx + 220, sy - 12), text(size: 8pt)[500 km], anchor: "center")
})