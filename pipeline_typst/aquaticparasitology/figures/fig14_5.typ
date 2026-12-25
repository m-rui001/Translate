// 图 14.5 eDNA 样品捕获寄生虫自由生活阶段（尾蚴、卵、孢子）示意
// 原图 1250 × 1234 px。背景为 5 个浅蓝圆（四角各一 + 中央大圆，r=250/439），
// 中央为半透明样品瓶（瓶盖、瓶颈、肩、束腰、瓶底），瓶内悬浮各种虫体与细菌；
// 左上“Cercariae”、右上“Eggs”、左下/右下“Spores”四个生活史小循环 + 两条红色处理箭头。
#set page(width: 13.0cm, height: 12.834cm, margin: 0pt)
#set text(font: ("Segoe UI", "Arial"), size: 7.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1234
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let px = 13.0cm / W

#let INK = rgb("#1b1b1b")
#let TEAL = rgb("#1bb7b2")
#let TEAL2 = rgb("#2fb3ae")
#let BLUE = rgb("#4a5a9a")
#let PURPLE = rgb("#6a5a9a")
#let YELLOW = rgb("#f5c26b")
#let CORAL = rgb("#e16968")
#let BG = rgb("#bfe4ea")

// ───────────── 基础绘图助手 ─────────────
#let ell(cx, cy, rx, ry, ang: 0, fill: white, th: 1.3pt, stroke: INK) = {
  let rad = ang * 1deg
  let pts = range(0, 44).map(i => {
    let t = i / 44 * 2 * calc.pi
    let ex = rx * calc.cos(t)
    let ey = ry * calc.sin(t)
    (cx + ex * calc.cos(rad) - ey * calc.sin(rad), cy + ex * calc.sin(rad) + ey * calc.cos(rad))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: stroke, thickness: th))
}

// 旋转矩形（细菌）：中心 (cx,cy)，长 L、宽 Wd，角度 ang（度）
#let rod(cx, cy, L, Wd, ang: 0, fill: white, th: 1.1pt) = {
  let rad = ang * 1deg
  let c = calc.cos(rad)
  let s = calc.sin(rad)
  let pts = ((-L / 2, -Wd / 2), (L / 2, -Wd / 2), (L / 2, Wd / 2), (-L / 2, Wd / 2)).map(q => (
    cx + q.at(0) * c - q.at(1) * s,
    cy + q.at(0) * s + q.at(1) * c,
  ))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: INK, thickness: th))
}

// Catmull-Rom 平滑采样
#let cr(pts, n: 8) = {
  let out = ()
  let k = pts.len()
  for i in range(0, k - 1) {
    let p0 = pts.at(if i == 0 { 0 } else { i - 1 })
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(if i + 2 < k { i + 2 } else { k - 1 })
    for j in range(0, n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let f = (a, b, c, d) => 0.5 * (2 * b + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.last())
  out
}

// 平滑曲线（黑色描边 + 填色芯线，用于虫体/腹足/尾）
#let worm(pts, w: 8, col: TEAL, outline: 3.2, olcol: INK) = {
  let pl = cr(pts)
  draw.line(..pl.map(p => P(p.at(0), p.at(1))), stroke: (paint: olcol, thickness: (w + outline) * px, cap: "round", join: "round"))
  draw.line(..pl.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: w * px, cap: "round", join: "round"))
}

// 带刺纤毛虫/刺球
#let ciliate(cx, cy, rx, ry, ang: 0, fill: white, n: 26, sp: 5) = {
  ell(cx, cy, rx, ry, ang: ang, fill: fill, th: 1.2pt)
  let rad = ang * 1deg
  for i in range(0, n) {
    let t = i / n * 2 * calc.pi
    let ex = rx * calc.cos(t)
    let ey = ry * calc.sin(t)
    let bx = cx + ex * calc.cos(rad) - ey * calc.sin(rad)
    let by = cy + ex * calc.sin(rad) + ey * calc.cos(rad)
    let nx = calc.cos(t) / rx
    let ny = calc.sin(t) / ry
    let nl = calc.sqrt(nx * nx + ny * ny)
    let dx = (nx / nl) * calc.cos(rad) - (ny / nl) * calc.sin(rad)
    let dy = (nx / nl) * calc.sin(rad) + (ny / nl) * calc.cos(rad)
    draw.line(P(bx, by), P(bx + dx * sp, by + dy * sp), stroke: (paint: INK, thickness: 0.9pt, cap: "round"))
  }
}

// 弯曲箭头：路径 + 空心三角头（三点）
#let curve-arrow(pts, tri, w: 1.6pt) = {
  let pl = cr(pts)
  draw.line(..pl.map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: w, cap: "round"))
  draw.line(..tri.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: w))
}

// 朝左的鱼：nose=(x,y)，s 为缩放（1.0 对应体长 ~175px，与原图各鱼比例一致）
#let fish(x, y, s: 1.0) = {
  let M(pts) = pts.map(q => (x + q.at(0) * s, y + q.at(1) * s))
  // 尾鳍（白，带鳍条）
  draw.line(..M(((142, -2), (173, -32), (166, -6), (176, 22), (146, 8))).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.4pt))
  // 背鳍、腹鳍（白）
  draw.line(..M(((46, -24), (54, -40), (86, -38), (80, -23))).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.3pt))
  draw.line(..M(((76, 16), (80, 26), (90, 16))).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.2pt))
  draw.line(..M(((102, 15), (108, 24), (116, 14))).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.2pt))
  // 青色鱼体
  draw.line(..M(((0, 0), (14, -12), (38, -24), (88, -26), (138, -22), (146, -2), (128, 10), (88, 16), (43, 18), (14, 13))).map(p => P(p.at(0), p.at(1))), close: true, fill: TEAL, stroke: (paint: INK, thickness: 1.5pt))
  // 白色头部/腹
  draw.line(..M(((0, 0), (16, -8), (30, -2), (34, 10), (18, 14), (4, 6))).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.4pt))
  // 体侧白亮线
  draw.line(..cr(M(((38, -6), (68, -10), (103, -12), (128, -14)))).map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 1.4pt, cap: "round"))
  // 眼
  ell(x + 20 * s, y - 6 * s, 4 * s, 4 * s, ang: 0, fill: INK, th: 0.4pt, stroke: INK)
}

// 朝右的鸟：body 中心 (bx,by)，s 缩放（1.0 对应 Fig 14.3 尺寸）
#let bird(bx, by, s: 1.0, leg: 1.0) = {
  let M(pts) = pts.map(q => (bx + (q.at(0) - 888) * s, by + (q.at(1) - 898) * s))
  // 尾（白三角）
  draw.line(..M(((828, 922), (848, 904), (850, 932))).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.4pt))
  // 身体
  ell(bx, by, 40 * s, 34 * s, ang: -20, fill: white, th: 1.5pt)
  // 青翅
  draw.line(..cr(M(((832, 915), (848, 890), (872, 878), (898, 876), (906, 892), (892, 910), (862, 922), (832, 915)))).map(p => P(p.at(0), p.at(1))), close: true, fill: TEAL, stroke: (paint: INK, thickness: 1.3pt))
  // 翅上白羽纹
  for k in range(0, 3) {
    draw.line(..cr(M(((864 + k * 8, 888 + k * 2), (874 + k * 8, 892 + k * 2), (880 + k * 8, 900 + k * 2)))).map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 1.1pt, cap: "round"))
  }
  // 头、喙、眼
  draw.circle(P(bx + 25 * s, by - 40 * s), radius: 27 * s * u, fill: white, stroke: (paint: INK, thickness: 1.5pt))
  draw.line(..M(((936, 860), (975, 870), (936, 877))).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.4pt))
  ell(bx + 34 * s, by - 48 * s, 4 * s, 4 * s, ang: 0, fill: INK, th: 0.4pt, stroke: INK)
  // 腿与脚
  draw.line(P(bx, by + 32 * s), P(bx - 4 * s, by + (32 + 24 * leg) * s), stroke: (paint: INK, thickness: 1.5pt, cap: "round"))
  draw.line(P(bx + 14 * s, by + 32 * s), P(bx + 16 * s, by + (32 + 24 * leg) * s), stroke: (paint: INK, thickness: 1.5pt, cap: "round"))
  draw.line(P(bx - 16 * s, by + (34 + 24 * leg) * s), P(bx - 4 * s, by + (32 + 24 * leg) * s), stroke: (paint: INK, thickness: 1.5pt, cap: "round"))
  draw.line(P(bx + 16 * s, by + (32 + 24 * leg) * s), P(bx + 37 * s, by + (34 + 24 * leg) * s), stroke: (paint: INK, thickness: 1.5pt, cap: "round"))
}

// 螺：shell 中心 (sx,sy)，朝右
#let snail(sx, sy, s: 1.0) = {
  // 腹足与头部（青色粗曲线）
  let body = ((sx - 60, sy + 40), (sx - 28, sy + 44), (sx + 17, sy + 44), (sx + 52, sy + 38), (sx + 72, sy + 28), (sx + 82, sy + 14), (sx + 78, sy + 4))
  let mb = body.map(q => (sx + (q.at(0) - sx) * s, sy + (q.at(1) - sy) * s))
  draw.line(..cr(mb).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 25 * s * px, cap: "round", join: "round"))
  draw.line(..cr(mb).map(p => P(p.at(0), p.at(1))), stroke: (paint: TEAL, thickness: 20 * s * px, cap: "round", join: "round"))
  // 触角
  draw.line(P(sx + 71 * s, sy + 7 * s), P(sx + 74 * s, sy - 25 * s), stroke: (paint: INK, thickness: 1.3pt, cap: "round"))
  draw.line(P(sx + 79 * s, sy + 4 * s), P(sx + 94 * s, sy - 20 * s), stroke: (paint: INK, thickness: 1.3pt, cap: "round"))
  // 螺壳 + 螺旋纹
  ell(sx, sy, 60 * s, 24 * s, ang: -14, fill: white, th: 1.5pt)
  for k in range(0, 4) {
    let kx = sx - 52 * s + k * 7 * s
    draw.line(..cr(((kx, sy + 15 * s - k * 2 * s), (kx + 4 * s, sy - 2 * s - k * 2 * s), (kx + 16 * s, sy - 15 * s + k * s), (kx + 28 * s, sy - 7 * s + k * s))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.2pt, cap: "round"))
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect((0pt, 0pt), (13.0cm, -12.834cm), fill: white, stroke: none)

  // ───────────── 背景五个浅蓝大圆 ─────────────
  draw.circle(P(253, 252), radius: 250 * u, fill: BG, stroke: none)
  draw.circle(P(996, 252), radius: 250 * u, fill: BG, stroke: none)
  draw.circle(P(253, 980), radius: 250 * u, fill: BG, stroke: none)
  draw.circle(P(996, 980), radius: 250 * u, fill: BG, stroke: none)
  draw.circle(P(616, 619), radius: 439 * u, fill: BG, stroke: none)

  // ═════════════ 左上圆：Cercariae（鸟→螺→鱼→鸟） ═════════════
  bird(199, 114, s: 0.9)
  snail(503, 350, s: 0.92)
  fish(96, 442, s: 1.05)
  // 尾蚴（叉尾幼虫）：白色体 + 青色眼点 + 两条尾叉
  let fork1 = ((460, 543), (466, 566), (472, 590), (476, 604))
  let fork2 = ((475, 548), (496, 560), (502, 580), (496, 606))
  worm(fork1, w: 10, col: white, outline: 3)
  worm(fork2, w: 10, col: white, outline: 3)
  worm(((540, 505), (520, 520), (495, 538), (468, 545)), w: 11, col: white, outline: 3)
  ell(556, 492, 30, 20, ang: -32, fill: white, th: 1.5pt)
  ell(551, 486, 6, 5, ang: -32, fill: TEAL, th: 0.9pt)
  ell(562, 496, 6, 5, ang: -32, fill: TEAL, th: 0.9pt)
  // 循环箭头
  curve-arrow(((335, 155), (360, 172), (388, 196), (410, 225)), ((400, 236), (424, 250), (432, 222)))
  curve-arrow(((500, 388), (470, 410), (430, 430), (380, 442), (330, 452), (305, 462)), ((305, 452), (278, 466), (308, 480)))
  curve-arrow(((190, 382), (180, 350), (175, 305), (180, 260), (192, 220)), ((186, 220), (196, 198), (206, 222)))

  // ═════════════ 右上圆：Eggs（桡足类→鱼→卵→桡足类） ═════════════
  // 顶部似桡足类（白色弯曲体 + 触角 + 青色眼 + 青色尾叉）
  worm(((960, 145), (955, 120), (965, 95), (990, 78), (1020, 72), (1045, 78), (1058, 68), (1070, 58)), w: 22, col: white, outline: 3.4)
  worm(((958, 108), (972, 88), (995, 74)), w: 7, col: white, outline: 2.6)
  // 体内波浪线
  for k in range(0, 2) {
    draw.line(..cr(((968 + k * 10, 120), (976 + k * 10, 108), (968 + k * 10, 96), (980 + k * 10, 88))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.2pt, cap: "round"))
  }
  ell(1007, 88, 9, 8, ang: 0, fill: TEAL, th: 1.3pt)
  ell(1009, 88, 3.5, 3.5, ang: 0, fill: INK, th: 0.4pt, stroke: INK)
  draw.line(..((998, 160), (1012, 176), (1016, 190), (1002, 172)).map(p => P(p.at(0), p.at(1))), close: true, fill: TEAL, stroke: (paint: INK, thickness: 1.2pt))
  // 鱼与卵
  fish(1092, 290, s: 0.82)
  ell(880, 320, 22, 38, ang: 10, fill: TEAL, th: 1.5pt)
  ell(868, 308, 7, 10, ang: 10, fill: white, th: 1.0pt)
  ell(888, 325, 7, 10, ang: 10, fill: white, th: 1.0pt)
  ell(825, 345, 20, 12, ang: -25, fill: white, th: 1.3pt)
  ell(832, 350, 5, 5, ang: 0, fill: TEAL, th: 0.8pt)
  ell(875, 405, 26, 12, ang: -5, fill: white, th: 1.3pt)
  ell(888, 408, 4, 4, ang: 0, fill: TEAL, th: 0.7pt)
  // 循环箭头
  curve-arrow(((1062, 105), (1088, 122), (1110, 145), (1124, 170)), ((1112, 174), (1134, 192), (1140, 166)))
  curve-arrow(((1120, 325), (1090, 352), (1050, 372), (1005, 384), (975, 390)), ((975, 378), (945, 392), (975, 406)))
  curve-arrow(((858, 262), (862, 230), (868, 190), (878, 155), (884, 132)), ((876, 130), (890, 108), (900, 134)))

  // ═════════════ 左下圆：Spores（孢子，机械处理） ═════════════
  // 白色黏体孢子（两个变形虫状白团）
  let blob(pts, fill: white, th: 1.5pt) = draw.line(..cr(pts).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: INK, thickness: th))
  blob(((365, 800), (385, 790), (410, 794), (450, 804), (470, 820), (473, 840), (455, 853), (425, 850), (390, 845), (368, 832), (356, 818)))
  for c in ((375, 812), (386, 808), (383, 821), (393, 817), (377, 826)) { ell(c.at(0), c.at(1), 4, 4, ang: 0, fill: TEAL, th: 0.8pt) }
  ell(445, 836, 18, 10, ang: 0, fill: TEAL, th: 1.1pt)
  blob(((468, 900), (480, 882), (505, 880), (530, 890), (555, 905), (562, 925), (552, 938), (525, 942), (495, 938), (472, 928), (464, 915)))
  ell(492, 897, 15, 9, ang: 0, fill: TEAL, th: 1.1pt)
  for c in ((532, 910), (543, 905), (549, 916), (536, 920), (525, 914)) { ell(c.at(0), c.at(1), 4, 4, ang: 0, fill: TEAL, th: 0.8pt) }
  // 放大镜：青色镜面 + 珊瑚红粗环 + 3 个白色孢子
  draw.circle(P(100, 955), radius: 72 * u, fill: TEAL2, stroke: (paint: CORAL, thickness: 2.6pt))
  // 镜面高光弧
  draw.line(..cr(((50, 910), (62, 892), (82, 882))).map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 2.2pt, cap: "round"))
  draw.line(..cr(((122, 912), (134, 922), (140, 938))).map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 1.8pt, cap: "round"))
  ell(72, 953, 18, 12, ang: 0, fill: white, th: 1.4pt)
  ell(130, 942, 16, 10, ang: 0, fill: white, th: 1.4pt)
  ell(90, 992, 18, 11, ang: 0, fill: white, th: 1.4pt)
  // 珊瑚红引线连到鱼鳃（终点小圆）
  draw.line(P(128, 1018), P(133, 1085), stroke: (paint: CORAL, thickness: 2.2pt))
  draw.circle(P(133, 1085), radius: 6 * u, fill: white, stroke: (paint: CORAL, thickness: 2.0pt))
  fish(88, 1088, s: 1.05)
  // 循环箭头
  curve-arrow(((158, 878), (185, 845), (225, 815), (270, 797), (305, 792)), ((305, 778), (332, 790), (306, 804)))
  curve-arrow(((520, 962), (502, 1000), (470, 1040), (420, 1075), (360, 1095), (325, 1100)), ((325, 1084), (294, 1098), (326, 1112)))

  // ═════════════ 右下圆：Spores（孢子，化学沉淀） ═════════════
  // 三个带极丝的白色孢子
  ell(948, 800, 36, 20, ang: -15, fill: white, th: 1.5pt)
  draw.line(..cr(((914, 810), (910, 798), (898, 792), (886, 796), (878, 786), (884, 778))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.3pt, cap: "round"))
  ell(936, 848, 36, 19, ang: -10, fill: white, th: 1.5pt)
  draw.line(..cr(((902, 850), (892, 840), (880, 842), (872, 850), (864, 840), (872, 830))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.3pt, cap: "round"))
  ell(1016, 836, 18, 9, ang: 12, fill: white, th: 1.4pt)
  draw.line(..cr(((998, 840), (992, 848), (982, 848), (976, 840))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.3pt, cap: "round"))
  fish(1108, 1035, s: 0.82)
  // 青色环小放大镜 + 3 个带双核孢子
  draw.circle(P(890, 1128), radius: 38 * u, fill: white.transparentize(70%), stroke: (paint: rgb("#17b0aa"), thickness: 2.0pt))
  for it in ((883, 1108, -20), (900, 1126, 0), (886, 1144, 10)) {
    ell(it.at(0), it.at(1), 14, 9, ang: it.at(2), fill: white, th: 1.1pt)
    ell(it.at(0) - 4, it.at(1) - 1, 2.6, 2.6, ang: 0, fill: TEAL, th: 0.6pt)
    ell(it.at(0) + 4, it.at(1) + 1, 2.6, 2.6, ang: 0, fill: TEAL, th: 0.6pt)
  }
  // 循环箭头
  curve-arrow(((1055, 832), (1085, 848), (1110, 868), (1124, 890)), ((1114, 892), (1138, 906), (1130, 876)))
  curve-arrow(((1128, 1060), (1098, 1088), (1055, 1115), (1010, 1135), (985, 1142)), ((988, 1132), (962, 1146), (990, 1160)))
  curve-arrow(((858, 1100), (845, 1080), (848, 1040), (858, 1000), (868, 968)), ((862, 965), (880, 940), (891, 966)))

  // ═════════════ 中央：样品瓶 ═════════════
  // 瓶身轮廓（粗黑描线 + 白底）
  let bottle = (
    (590, 432), (578, 440), (558, 450), (540, 460), (527, 470), (522, 480), (521, 492),
    (521, 548), (527, 558), (538, 566), (541, 580), (541, 742), (536, 752), (526, 762),
    (519, 775), (519, 855), (522, 864), (530, 871), (542, 874),
    (704, 874), (716, 871), (724, 864), (727, 855), (727, 775),
    (720, 762), (710, 752), (706, 742), (706, 580), (709, 566), (720, 558), (726, 548),
    (726, 492), (725, 480), (720, 470), (707, 460), (689, 450), (672, 440), (660, 432),
  )
  let bpath = cr(bottle, n: 5)
  draw.line(..bpath.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 2.7pt, join: "round"))
  // 瓶颈内部（液体到达颈口下方）
  draw.line(..((660, 432), (660, 406), (590, 406), (590, 432)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#8dd3db"), stroke: none)
  // 瓶内液体：先铺下层浅色，再铺上层中等青色
  let liq = (
    (529, 490), (529, 548), (543, 568), (548, 580), (548, 742), (535, 760), (527, 778),
    (527, 850), (536, 862), (544, 866), (702, 866), (714, 862), (719, 850), (719, 778),
    (712, 760), (699, 742), (699, 580), (703, 568), (717, 548), (718, 490),
  )
  draw.line(..cr(liq, n: 4).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#a9dde2"), stroke: none)
  draw.line(..((529, 490), (529, 548), (543, 568), (548, 580), (548, 742), (558, 748), (690, 748), (699, 742), (699, 580), (703, 568), (717, 548), (718, 490)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#8dd3db"), stroke: none)
  // 液面高光带
  draw.line(..((529, 490), (560, 487), (600, 491), (640, 487), (680, 491), (718, 489), (718, 508), (680, 510), (640, 506), (600, 510), (560, 506), (529, 509)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c6e8ea"), stroke: none)
  // 瓶内纵向高光/暗带
  draw.rect(P(563, 492), P(590, 862), fill: white.transparentize(82%), stroke: none)
  draw.rect(P(650, 492), P(672, 862), fill: rgb("#3fb8c5").transparentize(70%), stroke: none)

  // ── 瓶中悬浮物：上段 ──
  ell(555, 500, 24, 13, ang: -20, fill: TEAL, th: 1.3pt)
  ell(550, 494, 6, 4.5, ang: -20, fill: white, th: 0.8pt)
  ell(563, 501, 6, 4.5, ang: -20, fill: white, th: 0.8pt)
  ell(675, 470, 25, 15, ang: -10, fill: white, th: 1.3pt)
  for c in ((666, 466, TEAL), (676, 462, PURPLE), (683, 470, YELLOW), (675, 476, BLUE)) { ell(c.at(0), c.at(1), 3.6, 3.6, ang: 0, fill: c.at(2), th: 0.6pt) }
  for it in ((598, 462, 10, 4, 70), (636, 472, 26, 6, -25), (594, 480, 20, 5, -15), (616, 490, 10, 4, 65), (634, 500, 20, 5, 60), (660, 497, 10, 4, 15), (578, 455, 10, 4, 80)) {
    rod(it.at(0), it.at(1), it.at(2), it.at(3), ang: it.at(4), fill: white)
  }
  // 左上青色线虫（S 形环）
  worm(((588, 530), (576, 538), (562, 540), (550, 538), (542, 548), (544, 560), (554, 568), (564, 564), (566, 552), (558, 546)), w: 8)
  // 右上白/青虾形小体
  worm(((638, 542), (630, 548), (628, 558), (620, 565), (610, 568)), w: 9, col: white, outline: 3.2)
  ell(641, 547, 6, 6, ang: 0, fill: TEAL, th: 1.1pt)
  draw.line(..((606, 560), (624, 560), (620, 578), (602, 570)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.2pt))

  // ── 中段 ──
  ell(618, 606, 16, 10, ang: 15, fill: BLUE, th: 1.3pt)
  ell(621, 603, 4, 4, ang: 0, fill: white, th: 0.7pt)
  ell(655, 660, 22, 13, ang: -20, fill: TEAL, th: 1.3pt)
  ell(651, 655, 6, 4.5, ang: -20, fill: white, th: 0.8pt)
  ell(662, 666, 6, 4.5, ang: -20, fill: white, th: 0.8pt)
  ciliate(548, 706, 20, 16, ang: 0, fill: TEAL, n: 26, sp: 5)
  ell(615, 690, 22, 13, ang: -15, fill: TEAL, th: 1.3pt)
  ell(609, 686, 6, 4.5, ang: -15, fill: white, th: 0.8pt)
  ell(621, 695, 6, 4.5, ang: -15, fill: white, th: 0.8pt)
  ciliate(646, 730, 17, 20, ang: 30, fill: white, n: 26, sp: 5)
  ell(672, 735, 14, 20, ang: 15, fill: white, th: 1.3pt)
  for c in ((668, 726, TEAL), (676, 732, PURPLE), (671, 741, YELLOW), (678, 746, BLUE)) { ell(c.at(0), c.at(1), 3.2, 3.2, ang: 0, fill: c.at(2), th: 0.6pt) }
  for it in ((575, 610, 14, 5, 75), (570, 632, 18, 5, 60), (596, 636, 28, 6, -25), (572, 656, 24, 6, 0), (580, 676, 22, 5, 20), (628, 662, 10, 4, 80), (660, 700, 12, 4, 78)) {
    rod(it.at(0), it.at(1), it.at(2), it.at(3), ang: it.at(4), fill: white)
  }

  // ── 下段 ──
  // 左侧白色裂体吸虫样小体（青色三角尾）
  ell(560, 762, 26, 16, ang: -10, fill: white, th: 1.3pt)
  for k in range(0, 2) {
    draw.line(..cr(((546 + k * 10, 752), (538 + k * 10, 762), (550 + k * 10, 770))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.1pt, cap: "round"))
  }
  draw.line(..((530, 776), (548, 762), (552, 780)).map(p => P(p.at(0), p.at(1))), close: true, fill: TEAL, stroke: (paint: INK, thickness: 1.1pt))
  ell(632, 772, 16, 28, ang: 5, fill: white, th: 1.3pt)
  ell(626, 762, 5.5, 7, ang: 5, fill: TEAL, th: 0.8pt)
  ell(637, 779, 5.5, 7, ang: 5, fill: TEAL, th: 0.8pt)
  ciliate(598, 800, 18, 20, ang: 10, fill: white, n: 26, sp: 5)
  ell(558, 832, 22, 13, ang: -10, fill: white, th: 1.3pt)
  for c in ((547, 832, BLUE), (559, 829, TEAL), (566, 832, YELLOW), (557, 838, PURPLE)) { ell(c.at(0), c.at(1), 3.6, 3.6, ang: 0, fill: c.at(2), th: 0.6pt) }
  ell(678, 798, 12, 16, ang: 20, fill: white, th: 1.3pt)
  ell(675, 794, 4, 5, ang: 20, fill: TEAL, th: 0.7pt)
  ell(682, 803, 4, 5, ang: 20, fill: TEAL, th: 0.7pt)
  // 底部长青虫 + 细黑线虫
  worm(((632, 798), (641, 808), (650, 818), (654, 828), (645, 838), (626, 838), (610, 830), (598, 836), (594, 848), (604, 858), (622, 860), (645, 854), (660, 842)), w: 8)
  worm(((592, 830), (602, 844), (615, 852), (630, 852), (642, 844)), w: 4, col: INK, outline: 0)
  for it in ((570, 810, 12, 4, 80), (585, 822, 22, 5, -35), (660, 825, 12, 4, 75), (608, 840, 26, 5, 20), (682, 838, 22, 6, 5)) {
    rod(it.at(0), it.at(1), it.at(2), it.at(3), ang: it.at(4), fill: white)
  }

  // 瓶盖：下方宽盖缘 + 上方盖体（深蓝灰 + 竖向高光）
  draw.rect(P(570, 389), P(678, 405), fill: rgb("#3f648e"), stroke: (paint: INK, thickness: 2.7pt), radius: 0.04cm)
  draw.rect(P(578, 337), P(670, 390), fill: rgb("#3f648e"), stroke: (paint: INK, thickness: 2.7pt), radius: 0.08cm)
  draw.rect(P(590, 341), P(603, 386), fill: rgb("#6b8cb5"), stroke: none)
  draw.rect(P(648, 341), P(659, 386), fill: rgb("#587aa3"), stroke: none)
  draw.line(P(590, 405), P(590, 432), stroke: (paint: INK, thickness: 2.7pt))
  draw.line(P(660, 405), P(660, 432), stroke: (paint: INK, thickness: 2.7pt))

  // ═════════════ 红色处理箭头与文字 ═════════════
  // 左侧“Mechanical Processing”：向左的红色块状箭头
  draw.line(..((352, 640), (392, 590), (392, 615), (470, 615), (470, 665), (392, 665), (392, 690)).map(p => P(p.at(0), p.at(1))), close: true, fill: CORAL, stroke: none)
  // 右侧“Chemical Precipitation”：向右的红色块状箭头
  draw.line(..((818, 640), (778, 590), (778, 615), (700, 615), (700, 665), (778, 665), (778, 690)).map(p => P(p.at(0), p.at(1))), close: true, fill: CORAL, stroke: none)

  // 主题文字（深灰黑粗体）
  draw.content(P(197, 291), text(size: 12.5pt, weight: "bold", fill: rgb("#232227"))[尾蚴], anchor: "north-west")
  draw.content(P(927, 278), text(size: 12.5pt, weight: "bold", fill: rgb("#232227"))[卵], anchor: "north-west")
  draw.content(P(203, 960), text(size: 10.5pt, weight: "bold", fill: rgb("#232227"))[孢子], anchor: "north-west")
  draw.content(P(955, 962), text(size: 10.5pt, weight: "bold", fill: rgb("#232227"))[孢子], anchor: "north-west")
  draw.content(P(155, 588), text(size: 9.6pt, weight: "bold", fill: rgb("#232227"))[机械], anchor: "north-west")
  draw.content(P(155, 627), text(size: 9.6pt, weight: "bold", fill: rgb("#232227"))[处理], anchor: "north-west")
  draw.content(P(917, 588), text(size: 9.6pt, weight: "bold", fill: rgb("#232227"))[化学], anchor: "north-west")
  draw.content(P(917, 627), text(size: 9.6pt, weight: "bold", fill: rgb("#232227"))[沉淀], anchor: "north-west")
})
