// =====================================================================
// 图 11.24 —— 巴斯塔姆（Bastam）：东北视图与场地平面图（Kleiss 1979：Taf. 2）
// 原图：figures/fig_11.24.jpg（1113×450）
// 说明：左侧为遗址东北向照片（灰阶矢量示意：天空—土丘—山脊—前景草地）；
//       右侧为场地平面：晕渲排线表示山体，虚线为干河床（DRY RIVER BED），
//       并标出 SETTLEMENT（聚落）、FORTRESS（城堡/hilltop）、RUIN（废墟）、
//       TUMULUS（土冢）、TEPE（土丘）、UPPER WALL、WALL（城墙）、
//       ARMENIAN MARKER（亚美尼亚标记）、BASTAM、CANAL（水渠）、
//       ROAD TO QARA ZIA EDDIN（道路）、指北针与比例尺。
//       排线、等高线与照片为简化示意（位置与标签对应原图）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1113
#let H = 450
#let u = 18.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 18.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")
#let grey = rgb("#8a8a8a")
#let greyl = rgb("#b8b8b8")
#let greyf = rgb("#dcdcdc")

// 折线
#let pl(pts, th: 0.8pt, col: ink, close: false, dash: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if dash == none { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th, join: "round")) }
  else { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th, dash: dash, join: "round")) }
}
// 填充多边形
#let poly(pts, fill, col: none, th: 0.7pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if col == none { draw.line(close: true, ..arr, fill: fill, stroke: none) }
  else { draw.line(close: true, ..arr, fill: fill, stroke: (paint: col, thickness: th)) }
}
// 文字
#let t(x, y, s, sz: 6.4pt, anchor: "center", rot: 0deg, w: "regular", bg: 0) = {
  if bg > 0 { draw.rect(P(x - bg, y - 4), P(x + bg, y + 4), fill: white, stroke: none) }
  let body = text(size: sz, weight: w)[#s]
  if rot == 0deg { draw.content(P(x, y), body, anchor: anchor) }
  else { draw.content(P(x, y), rotate(rot, reflow: true, body), anchor: anchor) }
}
// 晕渲排线：围绕椭圆山丘画同心的短斜线（用多条环状排线近似）
#let hachure(cx, cy, rx, ry, rings: 6, step: 5, ang: -60deg) = {
  for j in range(rings) {
    let f = 1 - j * 0.15
    let n = int(2 * calc.pi * rx * f / step)
    for i in range(n) {
      let a = 2 * calc.pi * i / n
      let x1 = cx + rx * f * calc.cos(a)
      let y1 = cy + ry * f * calc.sin(a)
      draw.line(P(x1, y1), P(x1 + 4 * calc.cos(ang), y1 + 4 * calc.sin(ang)), stroke: (paint: grey, thickness: 0.5pt))
    }
  }
}
// 弧形排线带（山脊）
#let hachband(pts, n: 60, h: 7, step: 4) = {
  for i in range(pts.len() - 1) {
    let (x0, y0) = pts.at(i)
    let (x1, y1) = pts.at(i + 1)
    let m = int(calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0)) / step)
    let dx = x1 - x0
    let dy = y1 - y0
    let len = calc.sqrt(dx * dx + dy * dy)
    for j in range(m) {
      let tt = j / m
      let xx = x0 + dx * tt
      let yy = y0 + dy * tt
      draw.line(P(xx, yy), P(xx - dy / len * h, yy + dx / len * h), stroke: (paint: grey, thickness: 0.5pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左侧：东北向照片（灰阶示意） ====================
  // 天空（上亮下灰）
  draw.rect(P(0, 0), P(495, 150), fill: rgb("#c9c9c9"), stroke: none)
  draw.rect(P(0, 70), P(495, 150), fill: rgb("#b4b4b4"), stroke: none)
  // 远山（左侧与右侧山脊淡灰）
  poly(((0, 150), (60, 118), (140, 110), (210, 122), (250, 136), (300, 112), (360, 102), (430, 114), (470, 142), (495, 162), (495, 260), (0, 260)), rgb("#a2a2a2"))
  // 土丘（主体，梯形台地，带遗址墙基）
  poly(((0, 200), (60, 180), (120, 170), (170, 152), (250, 142), (330, 148), (400, 162), (450, 184), (495, 204), (495, 330), (0, 330)), rgb("#b5afa0"))
  // 土丘上的遗址：深色墙基/平台
  poly(((130, 168), (210, 160), (280, 166), (300, 178), (206, 176), (128, 178)), rgb("#6e6a60"))
  poly(((0, 186), (80, 190), (180, 198), (260, 214), (284, 240), (180, 246), (60, 236), (0, 230)), rgb("#7c776c"))
  // 山脊坡面线条
  for i in range(14) {
    let xx = 130 + i * 24
    draw.line(P(xx, 168 + calc.rem(i * 7, 16)), P(xx + 18, 200 + calc.rem(i * 5, 12)), stroke: (paint: rgb("#8f8a7e"), thickness: 0.7pt))
  }
  // 坡脚草丛带
  poly(((0, 290), (495, 276), (495, 450), (0, 450)), rgb("#9a9a8e"))
  // 前景草地纹理（密集短竖线/点簇）
  for i in range(130) {
    let xx = 6 + calc.rem(i * 47 + 3, 484)
    let yy = 306 + calc.rem(i * 29 + 7, 136)
    draw.line(P(xx, yy), P(xx + 2, yy - 8 - calc.rem(i, 4)), stroke: (paint: (if calc.rem(i, 3) == 0 { rgb("#5e5e52") } else { rgb("#77776a") }), thickness: 0.8pt))
  }
  // 左侧小树/灌丛（深色点簇）
  for i in range(22) {
    let xx = 14 + calc.rem(i * 31, 120)
    let yy = 400 + calc.rem(i * 13, 44)
    draw.circle(P(xx, yy), radius: (7 + calc.rem(i, 4) * 2) * L, fill: rgb("#5a5a48"), stroke: none)
  }
  // 照片与平面分界
  draw.line(P(495, 0), P(495, 450), stroke: (paint: ink, thickness: 1.0pt))

  // ==================== 右侧：平面图 ====================
  draw.rect(P(496, 0), P(1112, 448), fill: rgb("#f6f6f2"), stroke: none)
  // —— 山体晕渲（主丘与山脊） ——
  hachure(700, 190, 90, 46, rings: 7, step: 4.2, ang: -50deg)
  hachure(650, 280, 60, 34, rings: 5, step: 4.2, ang: -50deg)
  hachure(640, 360, 80, 46, rings: 6, step: 4.6, ang: -50deg)
  hachure(830, 230, 46, 26, rings: 4, step: 4.2, ang: -50deg)
  hachure(820, 100, 80, 32, rings: 5, step: 4.4, ang: -50deg)
  hachure(900, 300, 30, 20, rings: 3, step: 4.4, ang: -50deg)
  // 山脊排线带
  hachband(((500, 110), (540, 100), (560, 130), (530, 160)), n: 20, h: 8)
  hachband(((500, 330), (530, 300), (560, 330), (540, 400)), n: 20, h: 8)
  hachband(((880, 60), (960, 50), (1000, 70)), n: 20, h: 8)
  hachband(((880, 380), (940, 340), (1020, 360), (1060, 420)), n: 20, h: 8)
  hachband(((1010, 260), (1050, 200), (1080, 160)), n: 16, h: 7)

  // —— 干河床（虚线双线） ——
  pl(((500, 96), (560, 80), (640, 60), (720, 68), (800, 90), (860, 110), (920, 130), (980, 120)), th: 1.0pt, dash: (5pt, 3pt), col: rgb("#555555"))
  pl(((500, 108), (560, 92), (640, 72), (720, 80), (800, 102), (860, 122)), th: 1.0pt, dash: (5pt, 3pt), col: rgb("#555555"))
  pl(((880, 130), (930, 150), (980, 170), (1010, 210)), th: 0.9pt, dash: (5pt, 3pt), col: rgb("#555555"))

  // —— 道路 ——
  // 右侧大路（ROAD TO QARA ZIA EDDIN 向下）
  pl(((1090, 8), (1072, 50), (1040, 120), (1000, 200), (960, 270), (940, 330), (960, 390), (1000, 430)), th: 1.4pt)
  pl(((1096, 8), (1078, 52), (1046, 122), (1006, 202), (966, 272), (946, 332), (966, 392), (1006, 432)), th: 1.0pt)
  // 下方道路（自左下到右下）
  pl(((640, 448), (700, 410), (780, 384), (860, 376), (920, 390), (950, 420), (960, 442)), th: 1.4pt)
  pl(((646, 448), (706, 414), (784, 390), (860, 382), (916, 396), (944, 424), (954, 442)), th: 1.0pt)
  // 左下方支路
  pl(((600, 448), (610, 420), (640, 396), (660, 400)), th: 1.0pt)

  // —— 城墙（UPPER WALL / WALL） ——
  pl(((1080, 44), (1070, 90), (1078, 140), (1064, 190), (1070, 230)), th: 2.2pt)
  pl(((1078, 40), (1068, 88), (1076, 138), (1062, 188)), th: 1.0pt)
  // 西侧城墙
  pl(((538, 218), (548, 248), (560, 270)), th: 2.0pt)
  pl(((592, 388), (596, 420), (608, 444)), th: 2.0pt)
  // 南侧长墙（自西南向东北绕山脚）
  pl(((596, 446), (604, 400), (640, 370), (700, 362), (760, 368), (820, 360), (880, 350), (930, 340), (952, 330)), th: 1.4pt)
  // 山脚另一段墙（沿山腰）
  pl(((560, 300), (580, 252), (610, 220), (650, 200), (700, 194), (760, 196), (800, 206)), th: 1.0pt)

  // —— 聚落（SETTLEMENT）：小建筑群 + 边界 ——
  pl(((610, 200), (624, 160), (650, 142), (700, 146), (740, 160), (770, 186), (780, 212), (760, 224), (720, 214), (680, 208), (640, 204), (610, 200)), th: 1.2pt, close: true)
  for i in range(24) {
    let xx = 628 + calc.rem(i * 17 + 3, 128)
    let yy = 158 + calc.rem(i * 11 + 5, 48)
    draw.rect(P(xx, yy), P(xx + 7, yy + 5), stroke: (paint: ink, thickness: 0.6pt))
  }
  // 水源/泉眼（辐射花形）
  draw.circle(P(596, 126), radius: 8 * L, stroke: (paint: ink, thickness: 0.7pt))
  for i in range(10) {
    draw.line(P(596, 126), P(596 + 12 * calc.cos(i * 0.63), 126 + 12 * calc.sin(i * 0.63)), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 聚落旁黑色小方块（塔/建筑）
  draw.rect(P(658, 150), P(668, 160), fill: ink, stroke: ink)
  draw.rect(P(732, 204), P(742, 214), fill: ink, stroke: ink)

  // —— 城堡（FORTRESS）：山顶围合 + 内部建筑 ——
  pl(((700, 284), (724, 262), (760, 256), (800, 262), (826, 282), (830, 306), (800, 316), (760, 318), (724, 308), (700, 296)), th: 1.4pt, close: true)
  for i in range(8) {
    let xx = 736 + i * 9
    draw.rect(P(xx, 272 + calc.rem(i, 3) * 4), P(xx + 7, 284 + calc.rem(i, 3) * 4), stroke: (paint: ink, thickness: 0.6pt))
  }
  draw.rect(P(792, 304), P(804, 314), fill: ink, stroke: ink)
  // 城堡内小黑块/塔
  draw.rect(P(754, 260), P(762, 268), fill: ink, stroke: ink)

  // —— 土冢（TUMULUS）与土丘（TEPE） ——
  draw.circle(P(922, 200), radius: 9 * L, stroke: (paint: ink, thickness: 0.8pt))
  for i in range(8) {
    draw.line(P(922, 200), P(922 + 13 * calc.cos(i * 0.785), 200 + 13 * calc.sin(i * 0.785)), stroke: (paint: ink, thickness: 0.6pt))
  }
  draw.circle(P(922, 200), radius: 3 * L, fill: ink, stroke: none)
  // TEPE 旁的晕渲丘
  hachure(968, 250, 18, 12, rings: 2, step: 4, ang: -60deg)

  // —— 水渠（CANAL） ——
  pl(((1050, 350), (1064, 310), (1086, 270), (1108, 236)), th: 1.4pt)
  pl(((1056, 352), (1070, 314), (1092, 276), (1112, 244)), th: 1.0pt)

  // —— 废墟（RUIN）：小方框（下方）与上方 RUIN 处 ——
  draw.rect(P(586, 292), P(596, 302), stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(P(812, 34), radius: 10 * L, stroke: (paint: ink, thickness: 0.8pt))
  for i in range(8) {
    draw.line(P(812, 34), P(812 + 14 * calc.cos(i * 0.785), 34 + 14 * calc.sin(i * 0.785)), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 亚美尼亚标记（小方框 + 点）
  draw.rect(P(744, 366), P(752, 374), stroke: (paint: ink, thickness: 0.8pt))

  // ==================== 标注 ====================
  t(590, 66, "干河床", sz: 6.4pt, anchor: "west")
  t(782, 34, "废墟", sz: 6.4pt, w: "bold", bg: 16)
  t(1020, 14, "道路 至", sz: 6.2pt, anchor: "west", bg: 26)
  t(1020, 26, "QARA ZIA EDDIN", sz: 6.2pt, anchor: "west", bg: 48)
  t(1104, 66, "上", sz: 6.2pt, anchor: "east", bg: 22)
  t(1104, 78, "墙", sz: 6.2pt, anchor: "east", bg: 18)
  t(684, 134, "聚落", sz: 6.6pt, w: "bold", bg: 36)
  t(992, 160, "BASTAM", sz: 7pt, w: "bold", bg: 30)
  t(898, 190, "冢", sz: 6.4pt, bg: 30)
  t(960, 240, "土丘", sz: 6.6pt, bg: 18)
  t(752, 292, "堡垒", sz: 7pt, w: "bold", bg: 30)
  t(582, 290, "废墟", sz: 6.2pt, anchor: "east", bg: 18)
  t(1058, 300, "渠", sz: 6.4pt, rot: -60deg, bg: 18)
  t(680, 360, "亚美尼亚标记", sz: 6.4pt, w: "bold", bg: 50)
  t(534, 246, "墙", sz: 6.2pt, rot: -64deg, bg: 16)
  t(600, 402, "墙", sz: 6.2pt, rot: -64deg, bg: 16)

  // ==================== 指北针与比例尺（右下） ====================
  draw.line(P(1044, 386), P(1028, 430), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(1028, 430), P(1024, 416), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(1028, 430), P(1040, 422), stroke: (paint: ink, thickness: 0.9pt))
  t(1054, 392, "N", sz: 7pt, w: "bold")
  // 比例尺
  let sx = 1000
  let sy = 436
  for i in range(3) {
    let ww = (if i == 0 { 30 } else { 48 })
    draw.rect(P(sx, sy), P(sx + ww, sy + 5), fill: (if calc.rem(i, 2) == 0 { ink } else { white }), stroke: (paint: ink, thickness: 0.6pt))
    sx += ww
  }
  t(1000, sy - 10, "0", sz: 5.6pt)
  t(1030, sy - 10, "100", sz: 5.6pt)
  t(1078, sy - 10, "300m", sz: 5.6pt)

  // 图框
  draw.rect(P(2, 2), P(W - 2, H - 2), stroke: (paint: ink, thickness: 0.8pt))
})
