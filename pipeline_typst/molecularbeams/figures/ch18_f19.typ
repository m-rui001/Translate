// 图 18.19　电子/反冲离子符合测量装置示意（Helmholtz 线圈、上下电极、原子束、离子束与两侧探测器）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1073
#let H = 677
#let w-cm = 13
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
// 像素坐标 → 画布坐标（左上原点，y 向下）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let mid = rgb("#b8b8b8")
#let dgray = rgb("#777777")

// 接地符号（三横线，x,y 为第一条横线中心）
#let ground(x, y, w: 34) = {
  draw.line(P(x - w / 2, y), P(x + w / 2, y), stroke: 1.4pt + ink)
  draw.line(P(x - w / 3, y + 9), P(x + w / 3, y + 9), stroke: 1.4pt + ink)
  draw.line(P(x - w / 6, y + 18), P(x + w /6, y + 18), stroke: 1.4pt + ink)
}
// 多点折线
#let pline(pts, stroke: 1pt + ink, ..args) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, ..args)

#context canvas({
  // 满幅白色底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 上下电极（关于离子束轴对称）=====================
  // 上部电极：顶板（浅灰渐变感）+ 梯形收纳极
  draw.rect(P(250, 204), P(812, 232), fill: rgb("#d9d9d9"), stroke: 1.5pt + ink)
  draw.rect(P(250, 222), P(812, 232), fill: rgb("#c9c9c9"), stroke: none)
  draw.line(P(250, 222), P(812, 222), stroke: 0.8pt + ink)
  draw.line(..((250, 232), (812, 232), (752, 308), (315, 308)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#ececec"), stroke: 1.5pt + ink)
  // 梯形内部渐变条
  draw.line(..((268, 250), (790, 250), (762, 280), (300, 280)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#f7f7f7"), stroke: none)
  // 上部中心小孔（椭圆环）
  draw.circle(P(520, 276), radius: (32 * u, 12 * u), stroke: 1.4pt + ink, fill: white)
  draw.circle(P(520, 276), radius: (23 * u, 8 * u), stroke: 1.0pt + ink, fill: rgb("#d0d0d0"))

  // 下部电极（镜像）
  draw.line(..((315, 376), (752, 376), (812, 430), (250, 430)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#ececec"), stroke: 1.5pt + ink)
  draw.line(..((300, 398), (762, 398), (790, 422), (270, 422)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#f7f7f7"), stroke: none)
  draw.rect(P(250, 430), P(812, 492), fill: rgb("#d4d4d4"), stroke: 1.5pt + ink)
  draw.rect(P(250, 470), P(812, 492), fill: rgb("#c4c4c4"), stroke: none)
  draw.line(P(250, 430), P(812, 430), stroke: 1.5pt + ink)
  draw.line(P(250, 470), P(812, 470), stroke: 0.8pt + ink)
  draw.line(P(250, 492), P(812, 492), stroke: 1.5pt + ink)
  // 下部中心小孔
  draw.circle(P(520, 410), radius: (32 * u, 12 * u), stroke: 1.4pt + ink, fill: white)
  draw.circle(P(520, 410), radius: (23 * u, 8 * u), stroke: 1.0pt + ink, fill: rgb("#d0d0d0"))

  // 上电极接地与 +100 V 接线
  draw.line(P(255, 204), P(255, 172), P(293, 172), stroke: 1.4pt + ink)
  draw.line(P(293, 172), P(293, 162), stroke: 1.4pt + ink)
  ground(293, 162)
  draw.line(P(762, 204), P(762, 172), P(808, 172), P(808, 204), stroke: 1.4pt + ink)
  draw.circle(P(762, 172), radius: 5 * u, fill: ink, stroke: none)
  draw.content(P(715, 152), text(size: 9pt)[+100 V])
  // 下电极接地与 +100 V 接线
  draw.line(P(255, 492), P(255, 525), P(293, 525), stroke: 1.4pt + ink)
  draw.line(P(293, 525), P(293, 535), stroke: 1.4pt + ink)
  ground(293, 535)
  draw.line(P(750, 492), P(750, 522), P(808, 522), P(808, 492), stroke: 1.4pt + ink)
  draw.circle(P(750, 522), radius: 5 * u, fill: ink, stroke: none)
  draw.content(P(715, 556), text(size: 9pt)[+100 V])

  // ===================== 原子束 =====================
  // 上部进气管
  draw.rect(P(492, 4), P(552, 150), fill: white, stroke: 1.6pt + ink)
  draw.line(P(492, 4), P(492, 150), stroke: 1.6pt + ink)
  // 撇取锥（三组横片与收敛线）
  draw.line(P(488, 128), P(556, 128), stroke: 1.3pt + ink)
  draw.line(P(494, 146), P(550, 146), stroke: 1.3pt + ink)
  draw.line(P(482, 162), P(562, 162), stroke: 1.6pt + ink)
  draw.line(P(482, 174), P(562, 174), stroke: 1.6pt + ink)
  draw.line(P(496, 150), P(514, 188), stroke: 1.2pt + ink)
  draw.line(P(548, 150), P(530, 188), stroke: 1.2pt + ink)
  draw.circle(P(522, 188), radius: 4 * u, fill: ink, stroke: none)
  // 穿过两电极小孔的原子束（竖直线束）
  for k in range(0, 5) {
    let x = 508 + k * 6
    draw.line(P(x, 292), P(x, 360), stroke: 0.9pt + rgb("#555555"))
    draw.line(P(x, 420), P(x, 492), stroke: 0.9pt + rgb("#555555"))
    draw.line(P(x, 492), P(x, 555), stroke: 0.7pt + rgb("#666666"))
  }
  // 原子束下方接收框
  draw.line(P(482, 492), P(482, 560), P(488, 560), stroke: 1.4pt + ink)
  draw.line(P(562, 492), P(562, 560), P(556, 560), stroke: 1.4pt + ink)
  draw.line(P(482, 492), P(562, 492), stroke: 1.4pt + ink)
  // 原子束标注
  draw.content(P(578, 68), text(size: 10pt)[原子], anchor: "west")
  draw.content(P(578, 108), text(size: 10pt)[束], anchor: "west")
  draw.line(P(572, 120), P(532, 160), stroke: 1.2pt + ink)
  draw.line(P(532, 160), P(544, 154), stroke: 1.2pt + ink)
  draw.line(P(532, 160), P(538, 148), stroke: 1.2pt + ink)

  // ===================== 离子束（水平贯穿）=====================
  draw.line(P(0, 342), P(1073, 342), stroke: 3.2pt + ink)
  draw.content(P(12, 290), text(size: 10pt)[离子束], anchor: "west")

  // ===================== Helmholtz 线圈 =====================
  // 左线圈：带弧度的圆柱筒（外轮廓 + 灰填充 + 高光）
  let lc-l = ((143, 80), (150, 200), (163, 330), (170, 460), (168, 560), (160, 600))
  let lc-r = ((186, 80), (196, 200), (210, 330), (214, 460), (208, 560), (196, 600))
  let lc-poly = lc-l + ((196, 600), (208, 560), (214, 460), (210, 330), (196, 200), (186, 80))
  draw.line(..lc-poly.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#a8a8a8"), stroke: 1.5pt + ink)
  // 筒身高光条
  draw.line(..((158, 90), (168, 200), (180, 330), (184, 460), (178, 560)).map(p => P(p.at(0), p.at(1))), stroke: 7pt + rgb("#c6c6c6"))
  // 顶面椭圆 + 中心点
  draw.circle(P(164, 80), radius: (22 * u, 14 * u), stroke: 1.5pt + ink, fill: rgb("#c2c2c2"))
  draw.circle(P(174, 80), radius: 7 * u, fill: rgb("#eeeeee"), stroke: 1.4pt + ink)
  draw.circle(P(174, 80), radius: 3 * u, fill: ink, stroke: none)
  // 底面椭圆 + 十字线
  draw.circle(P(172, 612), radius: (28 * u, 22 * u), stroke: 1.5pt + ink, fill: rgb("#b8b8b8"))
  draw.line(P(146, 600), P(198, 624), stroke: 1.3pt + ink)
  draw.line(P(146, 624), P(198, 600), stroke: 1.3pt + ink)
  draw.line(P(172, 590), P(172, 634), stroke: 1.3pt + ink)
  draw.line(P(144, 612), P(200, 612), stroke: 1.3pt + ink)

  // 右线圈（镜像弧）
  let rc-l = ((848, 68), (838, 200), (826, 330), (822, 460), (830, 560), (856, 600))
  let rc-r = ((892, 68), (882, 200), (870, 330), (866, 460), (874, 560), (896, 600))
  let rc-poly = rc-l + ((896, 600), (874, 560), (866, 460), (870, 330), (882, 200), (892, 68))
  draw.line(..rc-poly.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#a8a8a8"), stroke: 1.5pt + ink)
  draw.line(..((862, 78), (852, 200), (840, 330), (836, 460), (844, 560)).map(p => P(p.at(0), p.at(1))), stroke: 7pt + rgb("#c6c6c6"))
  // 顶面
  draw.circle(P(870, 68), radius: (22 * u, 14 * u), stroke: 1.5pt + ink, fill: rgb("#c2c2c2"))
  draw.circle(P(868, 68), radius: 7 * u, fill: rgb("#eeeeee"), stroke: 1.4pt + ink)
  draw.circle(P(868, 68), radius: 3 * u, fill: ink, stroke: none)
  // 底面
  draw.circle(P(886, 610), radius: (28 * u, 22 * u), stroke: 1.5pt + ink, fill: rgb("#b8b8b8"))
  draw.line(P(860, 598), P(912, 622), stroke: 1.3pt + ink)
  draw.line(P(860, 622), P(912, 598), stroke: 1.3pt + ink)
  draw.line(P(886, 588), P(886, 632), stroke: 1.3pt + ink)
  draw.line(P(858, 610), P(914, 610), stroke: 1.3pt + ink)

  // 线圈上束流穿过的刻线（斜短线组）
  for (cx, cy, n) in ((196, 300, 4), (196, 440, 4), (842, 300, 4), (842, 440, 4)) {
    for k in range(0, n) {
      draw.line(P(cx - 16 + k * 8, cy + 18), P(cx - 2 + k * 8, cy - 22), stroke: 1.3pt + ink)
    }
  }

  // ===================== 左侧探测器（反冲离子）=====================
  // 圆柱侧视：前端椭圆面（带点斑）+ 筒身
  draw.circle(P(68, 426), radius: (22 * u, 67 * u), stroke: 1.5pt + ink, fill: rgb("#f3f3f3"))
  draw.line(P(68, 359), P(103, 363), stroke: 1.5pt + ink)
  draw.line(P(68, 493), P(103, 489), stroke: 1.5pt + ink)
  draw.circle(P(103, 425), radius: (12 * u, 64 * u), stroke: 1.4pt + ink, fill: rgb("#eaeaea"))
  // 面内小方块（撞击点）
  for k in range(0, 16) {
    let x = 68 + 6 * calc.sin(k * 2.1)
    let y = 400 + 4.2 * k
    draw.rect(P(x - 2, y - 2), P(x + 2, y + 2), fill: rgb("#777777"), stroke: none)
  }
  // 反冲离子轨迹（灰色曲线：由探测器经左线圈至相互作用区，再向右）
  pline(((84, 427), (150, 420), (240, 416), (330, 412), (392, 400), (432, 372), (460, 330), (485, 305), (515, 292), (560, 283), (605, 288), (635, 310), (652, 336)), stroke: 2.2pt + dgray)
  // 各箭头（灰色）
  draw.line(P(646, 326), P(662, 344), P(646, 348), stroke: 2.0pt + dgray, close: true, fill: dgray)
  // 第二段轨迹（电子/离子向右探测器）
  pline(((655, 344), (676, 322), (705, 302), (745, 285), (785, 283), (820, 298), (855, 318), (895, 315), (930, 302)), stroke: 2.2pt + dgray)
  draw.line(P(808, 330), P(824, 346), P(808, 350), stroke: 2.0pt + dgray, close: true, fill: dgray)
  draw.line(P(922, 292), P(938, 308), P(920, 312), stroke: 2.0pt + dgray, close: true, fill: dgray)

  // ===================== 右侧探测器（电子）=====================
  draw.circle(P(960, 340), radius: (28 * u, 124 * u), stroke: 1.5pt + ink, fill: rgb("#f3f3f3"))
  draw.line(P(960, 216), P(1050, 225), stroke: 1.5pt + ink)
  draw.line(P(960, 464), P(1050, 455), stroke: 1.5pt + ink)
  draw.circle(P(1048, 340), radius: (24 * u, 118 * u), stroke: 1.5pt + ink, fill: rgb("#eaeaea"))
  // 面内点斑
  for k in range(0, 22) {
    let x = 960 + 10 * calc.sin(k * 1.7) + 8 * calc.cos(k * 0.9)
    let y = 316 + 3.2 * k + 10 * calc.sin(k * 1.1)
    draw.rect(P(x - 2, y - 2), P(x + 2, y + 2), fill: rgb("#777777"), stroke: none)
  }

  // ===================== 文字与标注框 =====================
  // 5 cm 标尺
  draw.line(P(253, 140), P(383, 140), stroke: 1.4pt + ink)
  draw.line(P(253, 132), P(253, 148), stroke: 1.4pt + ink)
  draw.line(P(383, 132), P(383, 148), stroke: 1.4pt + ink)
  draw.content(P(318, 108), text(size: 10pt)[5 cm])
  // 探测器文字框
  draw.rect(P(925, 135), P(1050, 182), fill: rgb("#bdbdbd"), stroke: 1.4pt + ink)
  draw.content(P(987, 160), text(size: 10pt)[电子])
  draw.rect(P(6, 522), P(128, 604), fill: rgb("#9e9e9e"), stroke: 1.4pt + ink)
  draw.content(P(67, 550), text(size: 10pt)[反冲], fill: white)
  draw.content(P(67, 584), text(size: 10pt)[离子], fill: white)
  // Helmholtz 线圈标注与引线
  draw.content(P(438, 600), text(size: 11pt)[Helmholtz], anchor: "west")
  draw.content(P(474, 640), text(size: 11pt)[线圈], anchor: "west")
  draw.line(P(428, 622), P(215, 588), stroke: 1.6pt + ink)
  draw.line(P(612, 628), P(835, 582), stroke: 1.6pt + ink)
})
