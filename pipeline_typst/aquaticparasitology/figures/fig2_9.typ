// =====================================================================
// 图 2.9  贾第虫（Giardia）传播途径与生活史示意图
// 原图 1670 x 1428 px；坐标沿用原图像素（左上原点，y 向下）。
// 三个环节：1 污染水源/食物/手 → 2 肠道内成熟增殖 → 3 随粪便排出
// =====================================================================
#set page(width: 18cm, height: 15.392cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1428
#let u = 18cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 11pt, fill: black, anchor: "center", bold: false) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
#let TL(x, y, body, size: 11pt, fill: black, bold: false) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body), anchor: "west")
#let circ(x, y, r, fill: none, stroke: none, sw: 0.9pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 0.9pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else { sw + stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1pt + rgb("#444444"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1pt + rgb("#444444")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 开口箭头
#let open-arrow(pts, size: 24, stroke: 2.2pt + rgb("#111111")) = {
  let sm = smooth(pts, closed: false, n: 8)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  let e = sm.last()
  let b = sm.at(sm.len() - 3)
  let ang = calc.atan2(e.at(1) - b.at(1), e.at(0) - b.at(0))
  for da in (-0.42rad, 0.42rad) {
    let a = ang + da
    draw.line(P(e.at(0), e.at(1)), P(e.at(0) - calc.cos(a) * size, e.at(1) - calc.sin(a) * size), stroke: stroke)
  }
}

// -------- 贾第虫包囊（椭圆，4 核 + 2 中体 + 轴丝 + 囊壁）--------
#let cyst(cx, cy, sc, ang: 0deg) = {
  let rx = 48 * sc
  let ry = 76 * sc
  ell(cx, cy, rx, ry, fill: rgb("#a9cad8"), stroke: rgb("#4f7a8a"), sw: 1.2pt, angle: ang)
  ell(cx, cy, rx * 0.83, ry * 0.86, fill: rgb("#d7e6ec"), stroke: rgb("#7fa5b3"), sw: 0.8pt, angle: ang)
  // 涂布与旋转辅助
  let r = ang / 1deg * calc.pi / 180
  let tr(dx, dy) = (cx + (dx * sc) * calc.cos(r) - (dy * sc) * calc.sin(r), cy + (dx * sc) * calc.sin(r) + (dy * sc) * calc.cos(r))
  // 轴丝（4 条纵向细线）
  for dx in (-14, -5, 5, 14) {
    let a = tr(dx, -62)
    let b = tr(dx * 0.8, 0)
    let c = tr(dx, 62)
    curve((a, b, c), stroke: 0.8pt + rgb("#3a4a52"))
  }
  // 中体（两条弯曲黄褐色短棒）
  for dy in (-10, 8) {
    let p1 = tr(-20, dy - 4)
    let p2 = tr(0, dy + 2)
    let p3 = tr(20, dy - 2)
    curve((p1, p2, p3), stroke: 4.5pt + rgb("#c9a04a"))
    curve((p1, p2, p3), stroke: 1pt + rgb("#8a6a24"))
  }
  // 4 个细胞核（上下各一对深色圆）
  for q in ((-20, -42), (20, -42), (-18, 40), (18, 40)) {
    let p = tr(q.at(0), q.at(1))
    circ(p.at(0), p.at(1), 11 * sc, fill: rgb("#2f3b42"), stroke: rgb("#1c262c"), sw: 0.8pt)
    circ(p.at(0), p.at(1), 4.5 * sc, fill: rgb("#9b4a3c"))
  }
}

// -------- 贾第虫滋养体（梨形，2 核 + 中体 + 鞭毛）--------
// dir = 1 头朝右 / -1 头朝左；返回虫体坐标变换
#let tropho(cx, cy, sc, ang: 0deg, tail-down: 140) = {
  // 虫体局部坐标：头在 y=-70，尾在 y=+80（然后整体旋转）
  let r = ang / 1deg * calc.pi / 180
  let tr(dx, dy) = (cx + (dx * sc) * calc.cos(r) - (dy * sc) * calc.sin(r), cy + (dx * sc) * calc.sin(r) + (dy * sc) * calc.cos(r))
  // 鞭毛（先画在虫体后面）
  let fcol = 0.9pt + rgb("#2a3338")
  let flag(pts) = curve(pts.map(p => tr(p.at(0), p.at(1))), stroke: fcol)
  flag(((-18, -66), (-44, -92), (-86, -82), (-126, -98), (-170, -70)))
  flag(((18, -66), (44, -94), (86, -84), (128, -100), (176, -72)))
  flag(((-40, -10), (-72, 16), (-112, 30), (-150, 62), (-190, 84)))
  flag(((40, -10), (74, 16), (112, 32), (148, 64), (188, 88)))
  flag(((-30, 40), (-58, 76), (-96, 102), (-130, 130), (-168, 156)))
  flag(((30, 40), (58, 78), (96, 104), (130, 132), (168, 158)))
  // 两条粗大的尾鞭毛
  flag(((-10, 76), (-18, 112), (-52, 132), (-88, 150), (-124, tail-down + 20)))
  flag(((10, 76), (20, 112), (56, 132), (92, 150), (130, tail-down + 20)))
  // 梨形虫体
  let bdy = ((-30, -70), (-6, -82), (22, -74), (40, -48), (48, -6), (42, 36), (26, 66), (10, 86), (-6, 84), (-22, 64), (-40, 34), (-46, -6), (-42, -46))
  blob(bdy.map(p => tr(p.at(0), p.at(1))), fill: rgb("#a3c4d5"), stroke: 1.2pt + rgb("#3f5560"))
  // 两个细胞核（深色椭圆 + 红褐核仁）
  for q in ((-19, -44, -10deg), (21, -40, 10deg)) {
    let c = tr(q.at(0), q.at(1))
    ell(c.at(0), c.at(1), 19 * sc, 24 * sc, fill: rgb("#2f3b42"), stroke: rgb("#1c262c"), sw: 0.9pt, angle: ang + q.at(2))
    circ(c.at(0), c.at(1), 8 * sc, fill: rgb("#9b4a3c"))
    circ(c.at(0) - 2 * sc, c.at(1) - 2 * sc, 3 * sc, fill: rgb("#c98a6a"))
  }
  // 中体（两条黄色弯棒）
  for dy in (8, 20) {
    curve((tr(-22, dy - 2), tr(0, dy + 5), tr(22, dy - 2)), stroke: (4pt * sc) + rgb("#c9a04a"))
    curve((tr(-22, dy - 2), tr(0, dy + 5), tr(22, dy - 2)), stroke: 1pt + rgb("#8a6a24"))
  }
  // 腹沟线
  curve((tr(0, -16), tr(0, 70)), stroke: 0.9pt + rgb("#3a4a52"))
}

#context canvas({
  draw.rect((0pt, 0pt), (18cm, -15.392cm), fill: white, stroke: none)

  // ===================== 1. 人体剪影（浅蓝） =====================
  let skin = rgb("#cbe6ef")
  // 头颈 + 躯干 + 四肢 合并轮廓（简化剪影）
  blob(((850, 8), (900, 6), (935, 30), (944, 78), (938, 112), (920, 136), (916, 160), (962, 176), (1010, 188), (1052, 214), (1082, 262), (1104, 330), (1118, 420), (1120, 512), (1110, 576), (1108, 640), (1104, 704), (1090, 740), (1052, 752), (1036, 720), (1018, 660), (1002, 600), (988, 548), (980, 600), (976, 700), (984, 800), (994, 900), (998, 1020), (990, 1150), (978, 1280), (970, 1376), (940, 1388), (908, 1376), (904, 1260), (900, 1120), (892, 1000), (884, 880), (876, 1000), (872, 1120), (872, 1260), (868, 1380), (836, 1390), (804, 1376), (800, 1260), (796, 1120), (790, 1000), (780, 900), (774, 800), (780, 700), (786, 610), (768, 700), (746, 776), (712, 812), (682, 796), (668, 752), (674, 680), (692, 590), (712, 500), (730, 420), (736, 350), (754, 286), (792, 230), (846, 200), (886, 186), (900, 164), (886, 136), (868, 106), (864, 66), (872, 34)),
    fill: skin, stroke: none)
  // 手臂内侧分隔阴影（浅蓝深一档）
  // （保留轮廓即可，剪影为扁平浅蓝色）

  // ===================== 2. 消化道与脏器 =====================
  // 食管（自口向下）
  curve(((852, 118), (892, 150), (918, 230), (930, 330), (956, 430), (980, 520)), stroke: 14pt + rgb("#e98a8a"))
  curve(((852, 118), (892, 150), (918, 230), (930, 330), (956, 430), (980, 520)), stroke: 7pt + rgb("#f2a6a6"))
  // 双肺（粉红，左侧分叶）
  blob(((778, 268), (800, 246), (832, 252), (850, 288), (852, 344), (840, 394), (812, 418), (784, 404), (772, 360), (770, 310)),
    fill: rgb("#f08f8f"), stroke: 1pt + rgb("#c65f5f"))
  blob(((890, 252), (922, 242), (950, 262), (960, 308), (958, 364), (940, 408), (908, 420), (890, 392), (882, 342), (880, 292)),
    fill: rgb("#f08f8f"), stroke: 1pt + rgb("#c65f5f"))
  curve(((790, 300), (806, 330), (800, 372)), stroke: 1pt + rgb("#d97070"))
  curve(((906, 300), (924, 330), (916, 376)), stroke: 1pt + rgb("#d97070"))
  // 胃（J 形囊）
  blob(((900, 438), (930, 420), (962, 428), (980, 458), (982, 500), (966, 532), (938, 540), (920, 520), (932, 494), (928, 468), (908, 460)),
    fill: rgb("#f08f8f"), stroke: 1pt + rgb("#c65f5f"))
  // 小肠（中央盘曲的浅粉管）
  let smallgut = ((884, 556), (944, 566), (922, 594), (862, 596), (842, 620), (908, 630), (944, 644), (876, 658), (836, 672), (902, 684), (936, 698), (872, 710), (852, 730), (914, 740), (900, 762), (860, 766))
  draw.line(..smooth(smallgut, closed: false, n: 6).map(p => P(p.at(0), p.at(1))), stroke: 20pt + rgb("#f5a8a8"))
  draw.line(..smooth(smallgut, closed: false, n: 6).map(p => P(p.at(0), p.at(1))), stroke: 10pt + rgb("#f9c4c4"))
  // 大肠（框住小肠的深一档粉红粗管）
  let lg = ((888, 540), (848, 548), (818, 580), (812, 630), (816, 690), (836, 726), (876, 744), (920, 748), (948, 722), (960, 684), (954, 640), (942, 600), (944, 560))
  draw.line(..smooth(lg, closed: false, n: 6).map(p => P(p.at(0), p.at(1))), stroke: 22pt + rgb("#ea7e7e"))
  draw.line(..smooth(lg, closed: false, n: 6).map(p => P(p.at(0), p.at(1))), stroke: 11pt + rgb("#f4a2a2"))
  // 阑尾/直肠末端
  curve(((894, 752), (888, 786), (886, 806)), stroke: 14pt + rgb("#ea7e7e"))
  // 大肠结肠袋（分节横纹）
  for k in range(9) {
    let y = 560 + k * 22
    draw.line(P(806, y), P(822, y), stroke: 1pt + rgb("#c65f5f"))
  }

  // ===================== 3. 左侧食物/水源图标 =====================
  // 水杯（蓝）
  blob(((252, 486), (324, 486), (318, 566), (306, 614), (280, 616), (262, 566)),
    fill: rgb("#e8f2f6"), stroke: 1.6pt + rgb("#3c4a52"))
  blob(((256, 500), (320, 500), (314, 560), (304, 602), (284, 604), (266, 560)),
    fill: rgb("#4f76a8"), stroke: none)
  ell(288, 486, 37, 8, fill: rgb("#dfeef4"), stroke: rgb("#3c4a52"), sw: 1.4pt)
  // 草莓（红，带籽与绿萼）
  blob(((96, 590), (150, 574), (206, 592), (216, 628), (198, 672), (160, 706), (128, 706), (100, 670), (86, 626)),
    fill: rgb("#e2604e"), stroke: 1.4pt + rgb("#8a3328"))
  for k in range(14) {
    let x = 104 + calc.rem(k * 37, 96)
    let y = 606 + calc.rem(k * 29, 78)
    circ(x, y, 2.2, fill: rgb("#f6d46a"))
  }
  blob(((112, 590), (132, 562), (160, 556), (186, 564), (204, 590), (176, 600), (150, 592), (128, 602)),
    fill: rgb("#4f9a5e"), stroke: 1.2pt + rgb("#2f6a3c"))
  // 梨（黄绿）
  blob(((168, 430), (204, 418), (246, 430), (268, 470), (274, 524), (258, 570), (226, 590), (190, 584), (166, 556), (156, 510), (158, 464)),
    fill: rgb("#ede29a"), stroke: 1.4pt + rgb("#8a7f3c"))
  curve(((210, 420), (216, 396), (230, 386)), stroke: 7pt + rgb("#8a6a3c"))
  blob(((232, 396), (262, 382), (292, 390), (278, 410), (250, 414)),
    fill: rgb("#5c9a52"), stroke: 1.2pt + rgb("#2f6a3c"))
  // 葡萄（蓝绿串）
  for g in ((62, 570, 26), (100, 556, 26), (140, 562, 26), (82, 606, 26), (122, 610, 26), (100, 650, 25), (60, 524, 22), (142, 522, 22)) {
    circ(g.at(0), g.at(1), g.at(2), fill: rgb("#4f9a9a"), stroke: rgb("#2f6a6a"), sw: 1.2pt)
    circ(g.at(0) - 8, g.at(1) - 8, 6, fill: rgb("#8fc4c4"))
  }
  // 游泳者（简笔人形 + 水波）
  circ(112, 754, 17, fill: rgb("#e8f2f6"), stroke: 1.8pt + rgb("#1c262c"))
  draw.line(P(112, 772), P(112, 812), stroke: 3pt + rgb("#e8f2f6"))
  draw.line(P(112, 812), P(92, 846), stroke: 3pt + rgb("#e8f2f6"))
  draw.line(P(112, 812), P(134, 844), stroke: 3pt + rgb("#e8f2f6"))
  draw.line(P(80, 792), P(112, 786), P(148, 800), stroke: 3pt + rgb("#e8f2f6"))
  for k in range(4) {
    let y = 806 + k * 18
    curve(((40, y), (70, y - 10), (100, y), (130, y + 10), (160, y)), stroke: 2.4pt + rgb("#4fb0b8"))
  }

  // ===================== 4. 包囊与滋养体图标 =====================
  cyst(468, 148, 1.0, ang: -12deg)    // 左上：摄入的包囊
  cyst(1218, 132, 1.0, ang: -8deg)    // 右上：Cyst
  cyst(468, 962, 1.0, ang: -10deg)    // 左下：粪便中的感染性包囊
  cyst(1168, 1038, 1.0, ang: -10deg)  // 右下：随粪便排出的包囊

  // 右上：单个滋养体（头朝左上）
  tropho(1440, 240, 1.08, ang: 118deg)
  // 右中：两个正在增殖的滋养体（镜像并排，尾朝下）
  tropho(1414, 612, 0.82, ang: 176deg, tail-down: 190)
  tropho(1534, 628, 0.82, ang: 166deg, tail-down: 196)
  // 右下：单个滋养体（头朝左上）
  tropho(1452, 892, 0.9, ang: 152deg)
  // 左下：随粪便排出的滋养体（头朝右上，尾朝左下）
  tropho(492, 1214, 1.08, ang: -30deg, tail-down: 190)

  // ===================== 5. 箭头网络 =====================
  // 左上包囊 → 口（吞咽）
  open-arrow(((566, 150), (660, 138), (750, 148), (818, 168)))
  // 左侧污染途径：包囊 → 食物/水 → 人
  // 食物/水 → 口（弧线）
  open-arrow(((402, 212), (384, 320), (356, 438), (330, 548)), size: 22)
  open-arrow(((348, 700), (420, 760), (520, 780), (590, 720)), size: 22)
  // 左下 "inStool" 包囊 → 食物/水（上行弧）
  open-arrow(((360, 944), (300, 900), (250, 850), (210, 790)), size: 22)
  // 右上包囊 → 滋养体
  open-arrow(((1266, 100), (1340, 110), (1400, 150), (1430, 190)), size: 22)
  // 滋养体 → 肠道（弧线指向上方肠道）
  open-arrow(((1490, 318), (1430, 340), (1320, 348), (1196, 320)), size: 22)
  open-arrow(((1500, 440), (1494, 520), (1480, 590), (1458, 650)), size: 22)
  // 肠道 → 右侧排出包囊
  open-arrow(((1490, 760), (1450, 824), (1380, 900), (1286, 968)), size: 22)
  // 肠道 → 左下粪便包囊
  open-arrow(((966, 720), (880, 790), (760, 850), (652, 880)), size: 22)
  // 肠道 → 左下滋养体
  open-arrow(((950, 740), (860, 860), (760, 1000), (676, 1126)), size: 22)
  // 右侧包囊 → 左下滋养体? 不画。右侧包囊与肠道间的箭头

  // ===================== 6. 文字标注 =====================
  T(462, 258, [包囊经口摄入], size: 12pt)
  T(380, 492, [1], size: 26pt, bold: true)
  TL(332, 548, [水、食物或手/], size: 12pt, bold: true)
  TL(332, 584, [污染物被具感染性的], size: 12pt, bold: true)
  TL(332, 620, [包囊污染], size: 12pt, bold: true)
  T(450, 824, [具感染性的包囊], size: 12pt)
  T(450, 858, [随粪便排出], size: 12pt)
  T(1172, 494, [2], size: 26pt, bold: true)
  TL(1104, 552, [贾第虫在肠道内], size: 12pt, bold: true)
  TL(1104, 588, [成熟并繁殖], size: 12pt, bold: true)
  T(1196, 240, [包囊], size: 13pt)
  T(1318, 404, [滋养体], size: 13pt)
  T(256, 1066, [3], size: 26pt, bold: true)
  TL(26, 1128, [滋养体也会], size: 12pt)
  TL(26, 1164, [随粪便排出，但], size: 12pt)
  TL(26, 1200, [无法在环境中], size: 12pt)
  TL(26, 1236, [存活], size: 12pt)
})
