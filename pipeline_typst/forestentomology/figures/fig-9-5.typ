// 图 9.5 欧洲冰期避难所与冰期后再定殖路线示意（简化地图 + 饼图 + 箭头）
// 原图 1378×1062 px；国界轮廓与饼图为按原图位置/比例的矢量示意
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1378
#let PH = 1062
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

// 多边形填充/描边
#let poly(pts, fill: rgb("#ECECEC"), stroke: 0.8pt + rgb("#555555")) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}

// 扫描线斜线填充多边形（自左上向右下）
#let hatch-poly(pts, spacing: 9, stroke: 0.8pt + rgb("#333333")) = {
  let ys = pts.map(p => p.at(1))
  let ymin = calc.min(..ys)
  let ymax = calc.max(..ys)
  let y = ymin + spacing / 2
  while y < ymax {
    // 求水平线与多边形边的交点 x
    let xs = ()
    for i in range(pts.len()) {
      let a = pts.at(i)
      let b = pts.at(calc.rem(i + 1, pts.len()))
      let y1 = a.at(1)
      let y2 = b.at(1)
      if (y1 <= y and y2 > y) or (y2 <= y and y1 > y) {
        let t = (y - y1) / (y2 - y1)
        xs.push(a.at(0) + t * (b.at(0) - a.at(0)))
      }
    }
    xs = xs.sorted()
    for k in range(0, xs.len() - 1, step: 2) {
      draw.line(P(xs.at(k), y), P(xs.at(k + 1), y + 4), stroke: stroke)
    }
    y += spacing
  }
}

// 饼图：frac 列表（颜色），自 12 点顺时针
#let pie(cx, cy, r, fracs) = {
  let acc = -90
  let total = 0.0
  for (f, c) in fracs { total += f }
  for (f, c) in fracs {
    let a0 = acc
    let a1 = acc + 360 * f / total
    let steps = calc.max(2, int((a1 - a0) / 6))
    let pts = ()
    pts.push(P(cx, cy))
    for k in range(steps + 1) {
      let t = (a0 + (a1 - a0) * k / steps) * 1deg
      pts.push(P(cx + r * calc.cos(t), cy + r * calc.sin(t)))
    }
    draw.line(..pts, close: true, fill: c, stroke: 1pt + rgb("#222222"))
    acc = a1
  }
}

// 灰色/黑色/白色
#let W_ = rgb("#FFFFFF")
#let G_ = rgb("#9E9E9E")
#let K_ = rgb("#2B2B2B")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------------- 欧洲陆块（简化多边形，示意） ----------------
  let land = rgb("#ECECEC")
  let edge = 0.8pt + rgb("#555555")
  // 伊比利亚
  poly(((30, 620), (62, 598), (120, 565), (175, 555), (205, 585), (180, 630),
    (200, 690), (185, 760), (130, 790), (70, 770), (35, 720)), fill: land, stroke: edge)
  // 法国
  poly(((240, 560), (270, 500), (300, 470), (360, 470), (400, 510), (430, 560),
    (395, 600), (360, 640), (300, 660), (255, 720), (215, 680), (245, 620)),
    fill: land, stroke: edge)
  // 英国
  poly(((255, 250), (295, 240), (320, 290), (310, 350), (330, 390), (285, 415),
    (255, 380), (275, 330), (245, 300)), fill: land, stroke: edge)
  // 爱尔兰
  poly(((205, 315), (238, 300), (248, 350), (225, 370), (205, 350)), fill: land, stroke: edge)
  // 挪威+瑞典（斯堪的纳维亚）
  poly(((420, 250), (450, 160), (500, 90), (560, 50), (610, 80), (640, 150),
    (600, 260), (560, 320), (520, 380), (480, 390), (440, 340)), fill: land, stroke: edge)
  // 芬兰
  poly(((620, 110), (700, 90), (760, 140), (760, 250), (700, 310), (620, 270), (610, 180)),
    fill: land, stroke: edge)
  // 丹麦
  poly(((430, 410), (470, 400), (485, 440), (455, 475), (425, 455)), fill: land, stroke: edge)
  // 中欧（德国/波兰）
  poly(((360, 450), (520, 410), (600, 430), (680, 400), (760, 440), (790, 520),
    (740, 580), (660, 590), (580, 560), (500, 590), (420, 560), (380, 520)),
    fill: land, stroke: edge)
  // 阿尔卑斯/奥地利/捷克一带
  poly(((420, 560), (520, 560), (610, 590), (660, 640), (600, 670), (500, 650),
    (430, 620)), fill: land, stroke: edge)
  // 意大利
  poly(((470, 620), (520, 600), (560, 650), (600, 700), (640, 750), (610, 800),
    (570, 760), (540, 690), (500, 660)), fill: land, stroke: edge)
  // 巴尔干
  poly(((560, 610), (650, 590), (720, 620), (760, 700), (730, 780), (680, 820),
    (630, 800), (600, 740), (560, 690)), fill: land, stroke: edge)
  // 希腊/爱琴
  poly(((700, 790), (760, 800), (800, 850), (770, 900), (720, 890), (690, 840)),
    fill: land, stroke: edge)
  // 东欧/俄罗斯
  poly(((760, 440), (880, 380), (1000, 360), (1120, 380), (1180, 440), (1200, 540),
    (1120, 600), (1020, 620), (920, 600), (820, 580), (780, 520)),
    fill: land, stroke: edge)
  // 土耳其/安纳托利亚
  poly(((900, 700), (1000, 680), (1120, 660), (1200, 680), (1250, 720), (1180, 760),
    (1060, 780), (960, 760), (900, 740)), fill: land, stroke: edge)
  // 冰岛（左上小岛）
  poly(((60, 50), (115, 42), (130, 75), (95, 95), (58, 80)), fill: land, stroke: edge)
  // 北非沿海（底部）
  poly(((60, 930), (200, 900), (400, 880), (650, 870), (850, 880), (870, 930),
    (700, 960), (450, 980), (200, 990), (60, 980)), fill: land, stroke: edge)

  // ---------------- 冰期避难所（斜线阴影带） ----------------
  let refuge1 = ((110, 650), (250, 630), (400, 660), (520, 680), (640, 690), (760, 740),
    (880, 760), (1000, 780), (1160, 760), (1320, 740), (1350, 800), (1200, 840),
    (1000, 860), (880, 840), (760, 800), (640, 760), (520, 740), (400, 720),
    (280, 730), (150, 720), (80, 700))
  hatch-poly(refuge1, spacing: 10)
  let refuge2 = ((60, 900), (240, 880), (460, 870), (700, 865), (860, 875), (850, 920),
    (650, 945), (420, 965), (200, 975), (60, 965))
  hatch-poly(refuge2, spacing: 10)

  // ---------------- 冰期后再定殖路线（黑色箭头） ----------------
  let arr-line(pts, th: 2.6pt) = {
    // 折线 + 末端箭头
    draw.line(..pts.slice(0, -1).map(p => P(p.at(0), p.at(1))),
      P(pts.last().at(0), pts.last().at(1)),
      stroke: (paint: rgb("#111111"), thickness: th),
      mark: (end: "stealth", fill: rgb("#111111"), scale: 1.0))
  }
  // 伊比利亚 → 英国（左侧长弧）
  arr-line(((230, 690), (195, 600), (175, 470), (190, 360), (225, 300)))
  // 法国 → 英国
  arr-line(((340, 540), (320, 450), (300, 380)))
  // 法国/意大利 → 丹麦—中欧
  arr-line(((440, 600), (430, 500), (455, 420)))
  // 意大利 → 中欧
  arr-line(((600, 650), (590, 570), (585, 500)))
  // 巴尔干 → 中欧/波兰
  arr-line(((800, 680), (790, 580), (760, 490)))
  // 土耳其 → 巴尔干
  arr-line(((1130, 700), (1020, 720), (900, 720), (820, 730)))
  // 法国 → 伊比利亚?（原图左侧还有一条向下箭头）示意
  arr-line(((300, 560), (250, 590), (210, 630)))

  // ---------------- 各地点饼图 ----------------
  let r = 42
  // 英国（白）
  pie(200, 300, 48, ((1, W_),))
  // 爱尔兰（白 + 少量灰）
  pie(262, 388, 42, ((7, W_), (1, G_)))
  // 挪威（灰 + 白）
  pie(485, 200, 36, ((1, G_), (1, W_)))
  // 丹麦（灰 + 白）
  pie(480, 352, 28, ((1, G_), (1, W_)))
  // 荷兰/比利时（灰 + 白）
  pie(445, 455, 55, ((2, G_), (2, W_)))
  // 瑞典（灰 + 黑）
  pie(680, 255, 34, ((2, G_), (1, K_)))
  // 德国/捷克（全黑）
  pie(590, 465, 46, ((1, K_),))
  // 法国（灰 + 白）
  pie(330, 548, 56, ((1, G_), (2, W_)))
  // 法国东部/瑞士（灰 + 白）
  pie(462, 598, 38, ((2, G_), (1, W_)))
  // 奥地利/意大利北部（黑 + 灰）
  pie(632, 520, 46, ((1, K_), (1, G_)))
  // 意大利中部（黑/灰/白）
  pie(580, 612, 32, ((1, G_), (1, W_), (1, K_)))
  // 巴尔干北部（黑 + 灰）
  pie(688, 562, 34, ((2, K_), (1, G_)))
  // 巴尔干南部（黑 + 灰）
  pie(770, 702, 56, ((3, K_), (1, G_)))
  // 土耳其（全黑）
  pie(1220, 688, 46, ((1, K_),))
  // 瑞士/法国东南（小灰白）
  pie(500, 648, 26, ((1, G_), (1, W_)))
  // 西班牙（白）
  pie(205, 728, 40, ((1, W_),))

  // ---------------- 外框 ----------------
  draw.rect(P(6, 8), P(1370, 1052), stroke: 1.4pt + rgb("#222222"))

  // ---------------- 图例（右下白框） ----------------
  draw.rect(P(985, 790), P(1320, 1038), fill: white, stroke: 1.2pt + rgb("#333333"))
  draw.content(P(1150, 820), anchor: "center", text(size: 16.2pt)[图例])
  draw.content(P(1150, 866), anchor: "center", text(size: 12.0pt)[推定的冰期后])
  draw.content(P(1150, 900), anchor: "center", text(size: 12.0pt)[再定殖路线，对象：])
  draw.content(P(1150, 932), anchor: "center", text(size: 4.2pt)[Manduca jurina])
  // 斜线图例块
  let swatch = ((1025, 960), (1085, 960), (1095, 990), (1035, 990))
  poly(swatch, fill: rgb("#E6E6E6"), stroke: 1.2pt + rgb("#333333"))
  hatch-poly(swatch, spacing: 7)
  draw.content(P(1150, 966), anchor: "center", text(size: 10.8pt)[推测的冰期避难所])
  draw.content(P(1150, 998), anchor: "center", text(size: 10.8pt)[末次盛冰期])
})
