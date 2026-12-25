// 图 12-4　大洋洲研究地点与声学/文化传播路径地图（CeTZ 重绘）
// 澳大利亚东部、新喀里多尼亚、汤加、美属萨摩亚、库克群岛与法属波利尼西亚的
// 回声/鸣唱类型分布及连接箭头，附年份、经纬度刻度与指北针。
// 注：海岸线为按原图位置手工绘制的简化矢量轮廓。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 14cm, height: 288 / 562 * 14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 562
#let H = 288
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)

// 手绘海岸线/岛屿轮廓（像素坐标，close 闭合）
#let land(pts, fill: white, sw: 0.75pt, close: true) = {
  line(..pts.map(p => P(p.at(0), p.at(1))), close: close, fill: fill, stroke: sw + black, line-join: "round")
}

// 小岛散点（实心或空心小圆/短划）
#let isle(x, y, r: 1.2, fill: black) = circle(P(x, y), radius: r * u, fill: fill, stroke: none)
#let isle-line(x0, y0, x1, y1, sw: 0.8pt) = line(P(x0, y0), P(x1, y1), stroke: sw + black, line-cap: "round")

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  line(P(2, 2), P(560, 2), P(560, 286), P(2, 286), close: true, stroke: 0.6pt + black)

  // ═══════════ 陆地轮廓 ═══════════
  // 澳大利亚
  land(((8, 140), (10, 128), (18, 120), (28, 112), (38, 105), (48, 100), (58, 96), (68, 94), (78, 92),
        (88, 86), (96, 82), (105, 79), (115, 77), (124, 82), (132, 85), (138, 82), (143, 76), (150, 68),
        (155, 65), (158, 72), (160, 82), (168, 90), (178, 94), (188, 94), (197, 90), (202, 94), (205, 102),
        (208, 112), (212, 123), (214, 135), (216, 147), (212, 160), (205, 172), (202, 185), (195, 197),
        (185, 207), (175, 214), (165, 220), (155, 224), (148, 222), (140, 218), (130, 212), (120, 212),
        (110, 208), (100, 207), (90, 205), (78, 202), (65, 198), (55, 200), (42, 200), (30, 197), (20, 192),
        (12, 185), (8, 176), (7, 165), (8, 152)))
  // 塔斯马尼亚
  land(((167, 228), (178, 225), (185, 232), (183, 243), (176, 250), (168, 248), (164, 240)))
  // 新西兰北岛
  land(((292, 196), (302, 200), (314, 204), (321, 209), (319, 216), (312, 221), (316, 229), (308, 235),
        (298, 233), (292, 225), (296, 215), (288, 207)))
  // 新西兰南岛
  land(((263, 236), (276, 230), (288, 235), (294, 242), (299, 251), (292, 261), (283, 269), (272, 272),
        (262, 268), (256, 260), (261, 250), (268, 242)))
  // 新几内亚
  land(((128, 18), (135, 12), (148, 10), (162, 12), (174, 17), (185, 21), (194, 25), (200, 33), (196, 40),
        (185, 42), (175, 46), (168, 52), (162, 60), (155, 66), (148, 66), (145, 56), (138, 48), (132, 42),
        (126, 34), (126, 24)))
  // 印尼/小巽他群岛（左上小岛）
  isle-line(128, 30, 136, 34, sw: 1.6pt)
  isle-line(140, 36, 150, 40, sw: 1.4pt)
  isle-line(152, 42, 162, 44, sw: 1.2pt)
  isle-line(165, 28, 176, 32, sw: 1.4pt)
  // 俾斯麦群岛 / 所罗门群岛
  isle-line(198, 12, 212, 20, sw: 1.6pt)
  isle-line(210, 22, 222, 30, sw: 1.3pt)
  isle-line(220, 32, 232, 42, sw: 1.2pt)
  isle-line(232, 44, 244, 56, sw: 1.2pt)
  isle-line(240, 58, 248, 65, sw: 1.0pt)

  // 新喀里多尼亚岛
  land(((248, 108), (255, 112), (262, 121), (268, 132), (264, 137), (258, 132), (253, 120), (246, 113)), sw: 1pt)
  // 汤加群岛（椭圆内的小岛）
  for (x, y) in ((337, 86), (339, 92), (342, 96), (341, 104), (340, 110), (338, 116), (341, 120)) { isle(x, y, r: 1.2) }
  // 美属萨摩亚
  isle(386, 76, r: 2.0); isle(391, 80, r: 1.4)
  // 斐济/瓦努阿图一带小岛
  for (x, y) in ((288, 96), (294, 99), (300, 94), (322, 92), (328, 97), (334, 100), (330, 105), (325, 108)) { isle(x, y, r: 1.1) }

  // 库克群岛 / 法属波利尼西亚及周边散布小岛（确定性伪随机散布）
  for k in range(130) {
    let f1 = calc.sin(k * 12.9898) * 43758.5453
    let f2 = calc.sin(k * 78.233) * 12543.8531
    let r1 = f1 - calc.floor(f1)
    let r2 = f2 - calc.floor(f2)
    let (x, y) = if k < 62 {
      (452 + r1 * 98, 24 + r2 * 66)
    } else if k < 100 {
      (486 + r1 * 48, 84 + r2 * 58)
    } else {
      (456 + r1 * 42, 90 + r2 * 26)
    }
    isle(x, y, r: 0.75 + 0.65 * r1)
  }
  // 斐济附近几个较大的岛
  isle-line(322, 92, 329, 96, sw: 1.8pt)
  isle-line(326, 101, 333, 104, sw: 1.5pt)
  // 珊瑚海/新喀里多尼亚附近小岛
  for (x, y) in ((270, 88), (276, 86), (282, 90), (284, 102), (280, 112), (286, 118), (290, 126), (278, 128), (274, 140), (270, 148), (266, 156)) { isle(x, y, r: 1.0) }

  // ═══════════ 区域椭圆与连线箭头 ═══════════
  // 旋转椭圆辅助
  let rot-ellipse(cx, cy, rx, ry, ang, sw: 0.9pt) = {
    let pts = range(48).map(i => {
      let th = i * 7.5deg
      let x = rx * calc.cos(th)
      let y = ry * calc.sin(th)
      (cx + x * calc.cos(ang) + y * calc.sin(ang), cy - x * calc.sin(ang) + y * calc.cos(ang))
    })
    line(..pts.map(p => P(p.at(0), p.at(1))), close: true, stroke: sw + black)
  }
  rot-ellipse(180, 116, 34, 24, -35deg)
  rot-ellipse(262, 114, 15, 13, 0deg)
  rot-ellipse(344, 105, 9, 21, -28deg)
  rot-ellipse(388, 78, 8, 10, 0deg)
  rot-ellipse(440, 108, 8, 19, 0deg)
  rot-ellipse(485, 100, 21, 16, 0deg)

  // 箭头（带箭头的曲线/折线）
  let arrow-last(pts) = {
    let n = pts.len()
    let p1 = pts.at(n - 2)
    let p2 = pts.at(n - 1)
    let dx = p2.at(0) - p1.at(0)
    let dy = p2.at(1) - p1.at(1)
    let l = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / l
    let uy = dy / l
    let px = -uy
    let py = ux
    line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + black, line-cap: "round")
    line(P(p2.at(0), p2.at(1)), P(p2.at(0) - ux * 6 + px * 3.5, p2.at(1) - uy * 6 + py * 3.5), stroke: 0.8pt + black)
    line(P(p2.at(0), p2.at(1)), P(p2.at(0) - ux * 6 - px * 3.5, p2.at(1) - uy * 6 - py * 3.5), stroke: 0.8pt + black)
  }
  // 澳大利亚东部 → 新喀里多尼亚
  arrow-last(((205, 103), (222, 105), (240, 110), (250, 112)))
  // 新喀里多尼亚 → 汤加
  arrow-last(((274, 111), (294, 111), (315, 108), (334, 104)))
  // 汤加 → 美属萨摩亚
  arrow-last(((350, 92), (360, 80), (372, 74), (381, 74)))
  // 美属萨摩亚 → 库克群岛
  arrow-last(((396, 78), (410, 84), (425, 92), (433, 98)))
  // 库克群岛 → 法属波利尼西亚
  arrow-last(((449, 104), (458, 102), (466, 100), (472, 98)))

  // ═══════════ 文字标签 ═══════════
  // 指北针
  line(P(30, 62), P(30, 22), stroke: 0.7pt + black)
  line(P(23, 48), P(38, 48), stroke: 0.6pt + black)
  content(P(30, 15), anchor: "center", text(size: 8pt)[N])

  content(P(150, 118), anchor: "center", text(size: 8.4pt)[东])
  content(P(150, 132), anchor: "center", text(size: 8.4pt)[澳大利亚])
  content(P(184, 153), anchor: "center", text(size: 8.4pt)[2002])

  content(P(262, 143), anchor: "center", text(size: 8.4pt)[新喀里多尼亚])
  content(P(262, 158), anchor: "center", text(size: 8.4pt)[2002–])
  content(P(262, 170), anchor: "center", text(size: 8.4pt)[2004])

  content(P(347, 138), anchor: "center", text(size: 8.4pt)[汤加])
  content(P(347, 156), anchor: "center", text(size: 8.4pt)[2002–])
  content(P(347, 168), anchor: "center", text(size: 8.4pt)[2003])

  content(P(390, 47), anchor: "center", text(size: 8.4pt)[2003–2004])
  content(P(390, 60), anchor: "center", text(size: 8.4pt)[美属])
  content(P(390, 72), anchor: "center", text(size: 8.4pt)[萨摩亚])

  content(P(417, 104), anchor: "center", text(size: 8.4pt)[库克])
  content(P(417, 117), anchor: "center", text(size: 8.4pt)[群岛])
  content(P(440, 160), anchor: "center", text(size: 8.4pt)[2003–])
  content(P(440, 172), anchor: "center", text(size: 8.4pt)[2005])

  content(P(497, 125), anchor: "center", text(size: 8.4pt)[法属])
  content(P(497, 138), anchor: "center", text(size: 8.4pt)[波利尼西亚])
  content(P(490, 160), anchor: "center", text(size: 8.4pt)[2004–])
  content(P(490, 172), anchor: "center", text(size: 8.4pt)[2005])

  // 底部经度刻度
  for (xx, lab) in ((220, "160° E"), (323, "180°"), (432, "160° W")) {
    line(P(xx, 280), P(xx, 288), stroke: 0.7pt + black)
    content(P(xx, 268), anchor: "north", text(size: 8.4pt)[#lab])
  }
})
