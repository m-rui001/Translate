// =====================================================================
// 图 20.7 —— 寄生虫与污染两类胁迫源的生物标志物响应（Biomarker response）
// 原图：figures/fig20_7.png（1250 × 958 px）
//   · 左上 Parasites：绦虫、吸虫、线虫幼体、棘头虫等寄生虫图示；
//     右上 Pollution：管道排放污水与水滴；
//   · 两组粉色空心箭头在 Stressors（胁迫源）处折向下方，分别指向：
//     底栖双壳类（牡蛎/贻贝）、端足类（♀♂）、鱼类等生物标志物响应生物；
//   · 左列文字“Biomarker response”；
//   · 右下“Type of response:” 给出 a、b、c 三种响应模式图：
//     黑色竖箭头 + 圆点表示胁迫前后指标水平，+ / − 表示升高或降低，
//     “s”表示相同（same），青色箭头与青色点表示另一对比/参照响应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 958
#let u = 10.0 / W
#let S(x) = x * u * 1cm
#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(34), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(34), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

#let coral = rgb("#e06a6a")
#let teal = rgb("#5fcfc8")
// 平滑闭合轮廓
#let blob(pts) = {
  let n = pts.len()
  let cmds = (("M", P(pts.at(0).at(0), pts.at(0).at(1))),)
  for i in range(0, n) {
    let p0 = pts.at(calc.rem(i - 1 + n, n)); let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, n)); let p3 = pts.at(calc.rem(i + 2, n))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    cmds.push(("C", P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), P(p2.at(0), p2.at(1))))
  }
  cmds.push(("Z",)); cmds
}
#let shape(pts, fill: none, stroke: none) = draw.svg-path(..blob(pts), fill: fill, stroke: stroke)
// 平滑曲线
#let curve(pts, th: 3, col: black) = {
  let n = pts.len()
  let cmds = (("M", P(pts.at(0).at(0), pts.at(0).at(1))),)
  for i in range(0, n - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i); let p2 = pts.at(i + 1)
    let p3 = if i + 2 >= n { pts.at(n - 1) } else { pts.at(i + 2) }
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    cmds.push(("C", P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), P(p2.at(0), p2.at(1))))
  }
  draw.svg-path(..cmds, stroke: (paint: col, thickness: S(th)), fill: none)
}
// 空心三角箭头（沿方向 (dx,dy)）
#let openhead(x, y, ang: 0deg, sz: 26, col: coral) = {
  let ca = calc.cos(ang); let sa = calc.sin(ang)
  let pts = ((-sz, -sz * 0.85), (sz * 1.1, 0), (-sz, sz * 0.85))
  let rp = pts.map(p => P(x + p.at(0) * ca - p.at(1) * sa, y + p.at(0) * sa + p.at(1) * ca))
  draw.line(..rp, close: true, fill: white, stroke: (paint: col, thickness: S(5)))
}

#let rotp(cx, cy, ang, x, y) = {
  let a = ang * 1deg
  (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左上：寄生虫图示 =====================
  // 绦虫 1（绿色带纹，略倾斜）
  let t1 = ((-70, 0), (-55, -18), (-30, -22), (-5, -10), (15, 10), (40, 18), (62, 6), (70, -10), (58, -4), (38, 4), (16, -4), (-4, -22), (-30, -34), (-56, -30), (-74, -10))
  draw.line(..t1.map(p => { let q = rotp(90, 55, -8, p.at(0), p.at(1)); P(q.at(0), q.at(1)) }), close: true,
            fill: rgb("#5fbfa8"), stroke: (paint: black, thickness: S(3)))
  for i in range(0, 8) {
    let a1 = rotp(90, 55, -8, -58 + i * 16, -26 + i * 3); let a2 = rotp(90, 55, -8, -52 + i * 16, 10 + i * 3)
    draw.line(P(a1.at(0), a1.at(1)), P(a2.at(0), a2.at(1)), stroke: (paint: rgb("#2a6a5a"), thickness: S(1.6)))
  }
  // 绦虫 2（下方弯曲）
  let t2 = ((-45, -6), (-30, -20), (-8, -12), (8, 6), (28, 14), (44, 2), (48, -12), (38, -6), (24, 2), (8, -8), (-8, -24), (-32, -32), (-50, -20))
  draw.line(..t2.map(p => { let q = rotp(75, 95, 6, p.at(0), p.at(1)); P(q.at(0), q.at(1)) }), close: true,
            fill: rgb("#5fbfa8"), stroke: (paint: black, thickness: S(3)))
  // 白色吸虫/头节（两个椭圆吸盘 + 柄）
  draw.circle(P(160, 125), radius: (S(26), S(16)), fill: rgb("#f7f7f2"), stroke: (paint: black, thickness: S(3)))
  draw.circle(P(163, 122), radius: (S(14), S(8)), fill: rgb("#cfe8e0"), stroke: (paint: black, thickness: S(2)))
  draw.line(P(160, 140), P(150, 180), P(170, 198), P(185, 180), P(170, 165), stroke: (paint: black, thickness: S(3)))
  // 线虫幼体（青色圆头 + 弯曲长尾）
  curve(((215, 40), (230, 60), (238, 95), (230, 130), (214, 160), (228, 185), (252, 176), (262, 155)), th: 14, col: rgb("#5fcfc8"))
  curve(((215, 40), (230, 60), (238, 95), (230, 130), (214, 160), (228, 185), (252, 176), (262, 155)), th: 20, col: rgb("#2a5a5a"))
  curve(((215, 40), (230, 60), (238, 95), (230, 130), (214, 160), (228, 185), (252, 176), (262, 155)), th: 14, col: rgb("#5fcfc8"))
  draw.circle(P(215, 38), radius: S(16), fill: rgb("#5fcfc8"), stroke: (paint: black, thickness: S(3)))
  draw.circle(P(215, 38), radius: S(7), fill: rgb("#1a3a3a"), stroke: none)
  // 棘头虫（灰色带棘小体）
  draw.circle(P(78, 152), radius: (S(22), S(13)), fill: rgb("#9a9a9a"), stroke: (paint: black, thickness: S(2.6)))
  for i in range(0, 6) {
    let x = 58 + i * 8
    draw.line(P(x, 140), P(x - 4, 126), stroke: (paint: black, thickness: S(2.2)))
    draw.line(P(x, 164), P(x - 4, 178), stroke: (paint: black, thickness: S(2.2)))
  }
  T(149, 250, [寄生虫], size: S(44), weight: "bold")

  // ===================== 右上：污染排放图示 =====================
  // 管道口（灰色）
  draw.line(P(735, 32), P(860, 32), stroke: (paint: black, thickness: S(4)))
  curve(((735, 32), (700, 55), (692, 95), (720, 128), (760, 140)), th: 4)
  draw.line(P(735, 32), P(735, 128), stroke: (paint: black, thickness: S(4)))
  draw.line(P(840, 32), P(840, 96), stroke: (paint: black, thickness: S(4)))
  // 出水（青绿）
  shape(((770, 96), (800, 84), (830, 96), (850, 120), (860, 145), (800, 145), (784, 122)), fill: rgb("#5fcfc8"), stroke: (paint: black, thickness: S(3)))
  draw.line(P(840, 96), P(840, 140), stroke: (paint: black, thickness: S(3)))
  // 水面波浪
  curve(((660, 158), (690, 150), (720, 158), (750, 150), (780, 158), (810, 150), (840, 158), (870, 150)), th: 4)
  // 水滴
  for p in ((662, 172, 10), (725, 178, 13), (790, 174, 8), (822, 176, 10)) {
    draw.circle(P(p.at(0), p.at(1)), radius: S(p.at(2)), fill: rgb("#5fcfc8"), stroke: (paint: black, thickness: S(2.6)))
  }
  T(748, 255, [污染], size: S(44), weight: "bold")

  // ===================== 胁迫源折线箭头 =====================
  // 左：Parasites → Stressors → 底栖生物
  draw.line(P(176, 284), P(341, 407), P(112, 409), stroke: (paint: coral, thickness: S(7)))
  openhead(108, 409, ang: 180deg, sz: 24)
  draw.line(P(112, 409), P(278, 526), stroke: (paint: coral, thickness: S(7)))
  openhead(278, 526, ang: 55deg, sz: 24)
  // 右：Pollution → Stressors → 底栖生物/鱼类
  draw.line(P(750, 282), P(591, 407), P(816, 406), stroke: (paint: coral, thickness: S(7)))
  openhead(818, 406, ang: 0deg, sz: 24)
  draw.line(P(816, 406), P(642, 526), stroke: (paint: coral, thickness: S(7)))
  openhead(642, 526, ang: 125deg, sz: 24)
  T(482, 430, [胁迫因子], size: S(44), weight: "bold")

  // ===================== 左下：生物标志物响应生物 =====================
  T(22, 785, [生物标志物], size: S(42), anchor: "west", weight: "bold")
  T(22, 850, [响应], size: S(42), anchor: "west", weight: "bold")

  // 牡蛎/贻贝（褐色贝壳，放射肋）
  let ot = ((-70, 20), (-62, -30), (-38, -62), (-4, -72), (34, -58), (64, -30), (78, 10), (62, 42), (26, 62), (-12, 62), (-48, 48))
  draw.line(..ot.map(p => { let q = rotp(355, 660, -6, p.at(0), p.at(1)); P(q.at(0), q.at(1)) }), close: true,
            fill: rgb("#9a7a5a"), stroke: (paint: rgb("#4a3420"), thickness: S(4)))
  for i in range(0, 6) {
    let a = (-50 + i * 20) * 1deg
    let q1 = rotp(355, 660, -6, -10, 30)
    let q2 = rotp(355, 660, -6, -10 + 68 * calc.cos(a), 30 + 68 * calc.sin(a))
    draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)), stroke: (paint: rgb("#5a4030"), thickness: S(2.4)))
  }
  let oc = rotp(355, 660, -6, 8, 26)
  draw.circle(P(oc.at(0), oc.at(1)), radius: S(12), fill: rgb("#e8d8b8"), stroke: (paint: rgb("#6a5030"), thickness: S(2)))
  // 端足类（青白相间分节，具触角与足）
  let ab = ((50, 10), (20, -22), (-20, -18), (-50, 6), (-70, 30))
  let abt = ab.map(p => { let q = rotp(575, 660, -8, p.at(0), p.at(1)); P(q.at(0), q.at(1)) })
  draw.line(..abt, stroke: (paint: rgb("#2a3a4a"), thickness: S(46)))
  draw.line(..abt, stroke: (paint: rgb("#f0f2f2"), thickness: S(40)))
  for i in range(0, 5) {
    let x = -40 + i * 18
    let y = 10 - i * 5 + (if i == 2 { -4 } else { 0 })
    let q1 = rotp(575, 660, -8, x, y - 20); let q2 = rotp(575, 660, -8, x + 8, y + 20)
    draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)), stroke: (paint: rgb("#1a2a2a"), thickness: S(3)))
  }
  let ac = rotp(575, 660, -8, 6, -6)
  draw.circle(P(ac.at(0), ac.at(1)), radius: (S(26), S(14)), fill: rgb("#5fcfc8"), stroke: none)
  let an1 = ((58, 8), (90, -14), (124, -18)).map(p => { let q = rotp(575, 660, -8, p.at(0), p.at(1)); P(q.at(0), q.at(1)) })
  let an2 = ((60, 16), (96, 22), (128, 40)).map(p => { let q = rotp(575, 660, -8, p.at(0), p.at(1)); P(q.at(0), q.at(1)) })
  draw.line(..an1, stroke: (paint: black, thickness: S(3.4)))
  draw.line(..an2, stroke: (paint: black, thickness: S(3.4)))
  for i in range(0, 5) {
    let x = -50 + i * 16
    let q1 = rotp(575, 660, -8, x, 24); let q2 = rotp(575, 660, -8, x + 6, 54); let q3 = rotp(575, 660, -8, x + 18, 66)
    draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)), P(q3.at(0), q3.at(1)), stroke: (paint: black, thickness: S(3)))
  }
  T(548, 570, [♀], size: S(40), weight: "bold")
  T(584, 572, [♂], size: S(40), weight: "bold")

  // 鱼（鲷/鳊，银灰蓝，带鳞片与鳍）
  let fx = 470; let fy = 850
  let QF(x, y) = P(fx + x, fy + y)
  // 尾鳍
  draw.line(QF(178, 0), QF(240, -42), QF(262, -30), QF(238, 0), QF(258, 34), QF(232, 46), close: true, fill: rgb("#aab8c8"), stroke: (paint: rgb("#3a4a5a"), thickness: S(3)))
  // 背鳍
  draw.line(QF(92, -56), QF(120, -96), QF(140, -110), QF(164, -104), QF(186, -84), QF(200, -52), close: true, fill: rgb("#aab8c8"), stroke: (paint: rgb("#3a4a5a"), thickness: S(3)))
  // 臀鳍
  draw.line(QF(72, 56), QF(100, 92), QF(128, 104), QF(146, 88), QF(150, 54), close: true, fill: rgb("#aab8c8"), stroke: (paint: rgb("#3a4a5a"), thickness: S(3)))
  // 胸鳍
  draw.line(QF(-30, 26), QF(-74, 62), QF(-92, 78), QF(-66, 52), QF(-40, 40), close: true, fill: rgb("#aab8c8"), stroke: (paint: rgb("#3a4a5a"), thickness: S(3)))
  // 体
  let bd = ((-228, 6), (-196, -30), (-150, -52), (-80, -66), (0, -66), (80, -56), (140, -36), (186, -8), (196, 6), (186, 22), (140, 46), (80, 58), (0, 62), (-80, 58), (-150, 44), (-196, 28))
  draw.line(..bd.map(p => QF(p.at(0), p.at(1))), close: true, fill: rgb("#8fa4c0"), stroke: (paint: rgb("#2a3a4a"), thickness: S(4)))
  // 背部深色
  let bk = ((-200, -18), (-150, -44), (-80, -58), (0, -58), (80, -50), (140, -30), (180, -8), (120, 0), (20, -10), (-80, -14), (-160, -4))
  draw.line(..bk.map(p => QF(p.at(0), p.at(1))), close: true, fill: rgb("#5a7090"), stroke: none)
  // 腹部淡色
  let bl = ((-190, 20), (-140, 42), (-70, 54), (10, 56), (90, 50), (150, 34), (186, 18), (150, 40), (80, 52), (0, 56), (-80, 52), (-150, 40))
  draw.line(..bl.map(p => QF(p.at(0), p.at(1))), close: true, fill: rgb("#d8e0e8"), stroke: none)
  // 鳞片（细弧线阵列）
  for row in range(0, 5) {
    for col in range(0, 9) {
      let x = -130 + col * 34 + (if calc.rem(row, 2) == 1 { 16 } else { 0 })
      let y = -34 + row * 18
      draw.line(QF(x, y), QF(x + 8, y + 6), QF(x, y + 12), stroke: (paint: rgb("#4a5a70"), thickness: S(1.6)))
    }
  }
  // 眼
  draw.circle(P(fx - 176, fy - 6), radius: S(14), fill: rgb("#f2f2e8"), stroke: (paint: black, thickness: S(3)))
  draw.circle(P(fx - 176, fy - 6), radius: S(7), fill: black, stroke: none)
  // 口
  draw.line(QF(-228, 6), QF(-206, 12), QF(-188, 18), stroke: (paint: black, thickness: S(3.4)))

  // ===================== 右下：响应类型 =====================
  T(1122, 545, [响应类型：], size: S(38), anchor: "east", weight: "bold")
  // 共同元素辅助
  // a 模式
  draw.line(P(918, 846), P(918, 588), stroke: (paint: black, thickness: S(5)))
  draw.line(P(918, 570), P(906, 598), P(930, 598), close: true, fill: black, stroke: none)
  draw.circle(P(918, 708), radius: S(13), fill: black, stroke: none)
  draw.circle(P(918, 838), radius: S(13), fill: black, stroke: none)
  T(885, 650, [+], size: S(34), weight: "bold")
  T(885, 800, [+], size: S(34), weight: "bold")
  draw.line(P(952, 838), P(952, 588), stroke: (paint: teal, thickness: S(5)))
  draw.line(P(952, 570), P(940, 598), P(964, 598), close: true, fill: teal, stroke: none)
  draw.circle(P(952, 838), radius: S(13), fill: teal, stroke: none)
  T(925, 878, [a], size: S(38), weight: "bold")
  // b 模式
  draw.line(P(1008, 838), P(1008, 628), stroke: (paint: black, thickness: S(5)))
  draw.line(P(1008, 610), P(996, 638), P(1020, 638), close: true, fill: black, stroke: none)
  draw.circle(P(1008, 618), radius: S(13), fill: black, stroke: none)
  draw.circle(P(1008, 838), radius: S(13), fill: black, stroke: none)
  T(972, 715, [+], size: S(34), weight: "bold")
  T(1042, 715, [–], size: S(34), weight: "bold")
  draw.line(P(1092, 838), P(1092, 772), stroke: (paint: teal, thickness: S(5)))
  draw.line(P(1092, 756), P(1080, 782), P(1104, 782), close: true, fill: teal, stroke: none)
  draw.circle(P(1092, 838), radius: S(13), fill: teal, stroke: none)
  T(1035, 878, [b], size: S(38), weight: "bold")
  // c 模式
  draw.line(P(1198, 838), P(1198, 615), stroke: (paint: black, thickness: S(5)))
  draw.line(P(1198, 597), P(1186, 625), P(1210, 625), close: true, fill: black, stroke: none)
  draw.circle(P(1198, 712), radius: S(13), fill: black, stroke: none)
  draw.circle(P(1198, 838), radius: S(13), fill: black, stroke: none)
  T(1168, 632, [s], size: S(30), weight: "bold")
  T(1168, 788, [s], size: S(30), weight: "bold")
  draw.line(P(1242, 838), P(1242, 585), stroke: (paint: teal, thickness: S(5)))
  draw.line(P(1242, 567), P(1230, 595), P(1254, 595), close: true, fill: teal, stroke: none)
  draw.circle(P(1242, 838), radius: S(13), fill: teal, stroke: none)
  T(1210, 878, [c], size: S(38), weight: "bold")
})
