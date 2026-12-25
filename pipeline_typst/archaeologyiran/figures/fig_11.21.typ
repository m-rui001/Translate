// =====================================================================
// 图 11.21 —— 哈桑卢，城堡第三期（Kroll 2013 之后：图 6）
// 原图：figures/fig_11.21.jpg（779×757）
// 说明：椭圆形城堡围墙（粗黑带），沿墙有 13 座方形塔楼（编号 1–13，塔旁标号）；
//       围墙内西北部与西南部为房址群（粗黑墙线 + 虚线墙基 + 斜线填充带），
//       其间散布小圆点（柱础/卵石）；中南部另有一组小圆点与一处方形建筑；
//       左侧指北针（N）、左下 0–50 M 比例尺。墙线与塔楼按原图位置量取近似绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 779
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

#let ink = rgb("#141414")
#let grey = rgb("#7a7a7a")

// 折线
#let pl(pts, th: 1.0pt, col: ink, close: false, dash: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if dash == none { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th, join: "round")) }
  else { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th, dash: dash, join: "round")) }
}
// 粗墙段（粗黑线）
#let wl(x0, y0, x1, y1, th: 9pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: th))
}
// 粗折线墙
#let wpath(pts, th: 8pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(..arr, stroke: (paint: ink, thickness: th, join: "round"))
}
// 塔楼（旋转方块）
#let tower(cx, cy, s, ang) = {
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  let cs = ((-s, -s), (s, -s), (s, s), (-s, s))
  let q = ()
  for c in cs { q.push(P(cx + c.at(0) * ca - c.at(1) * sa, cy + c.at(0) * sa + c.at(1) * ca)) }
  draw.line(close: true, ..q, fill: ink, stroke: ink)
}
// 椭圆形围墙：用极坐标点生成平滑折线
#let ovalpts(cx, cy, rx, ry, n: 72, wob: 0.7) = {
  let pts = ()
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    let r = 1 + 0.012 * calc.sin(5 * a + 0.7) + 0.008 * calc.sin(9 * a)
    pts.push((cx + rx * r * calc.cos(a), cy + ry * r * calc.sin(a) + 4 * calc.sin(3 * a + wob)))
  }
  pts
}
// 文字
#let t(x, y, s, sz: 6.4pt, anchor: "center", w: "bold") = {
  draw.content(P(x, y), text(size: sz, weight: w)[#s], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 椭圆围墙 ====================
  let wallpts = ovalpts(400, 372, 360, 335, n: 96)
  pl(wallpts, th: 7pt, close: true)
  // 内侧第二道细线（墙内缘）
  let innerpts = ovalpts(400, 372, 347, 322, n: 96)
  pl(innerpts, th: 1.0pt, close: true)

  // ==================== 13 座塔楼 ====================
  // 编号 1–13（按原图顺时针：1 底部、2 左下、3 左中下、4 左中、5 左下、6 左中上、7 左上、8 顶部、9–13 右侧）
  let towers = (
    (1, 440, 722, 19, 0deg),
    (2, 285, 688, 17, 40deg),
    (3, 200, 520, 19, 30deg),
    (4, 112, 456, 19, 30deg),
    (5, 46, 368, 19, 30deg),
    (6, 44, 232, 19, -20deg),
    (7, 148, 108, 19, -30deg),
    (8, 342, 38, 20, 0deg),
    (9, 526, 62, 19, 20deg),
    (10, 650, 148, 19, 30deg),
    (11, 722, 306, 19, 20deg),
    (12, 736, 452, 19, 10deg),
    (13, 638, 630, 19, 30deg),
  )
  for tr in towers {
    tower(tr.at(1), tr.at(2), tr.at(3), tr.at(4))
  }
  // 编号标注（位于各塔旁）
  t(442, 746, "1", sz: 7pt)
  t(270, 674, "2", sz: 7pt)
  t(184, 520, "3", sz: 7pt)
  t(112, 462, "4", sz: 7pt)
  t(42, 392, "5", sz: 7pt)
  t(12, 228, "6", sz: 7pt)
  t(128, 92, "7", sz: 7pt)
  t(342, 12, "8", sz: 7pt)
  t(538, 40, "9", sz: 7pt)
  t(678, 148, "10", sz: 7pt)
  t(750, 300, "11", sz: 7pt)
  t(758, 448, "12", sz: 7pt)
  t(652, 644, "13", sz: 7pt)

  // ==================== 西北部建筑群（x 70–290, y 90–340） ====================
  // 主体外墙（折线粗墙）
  wpath(((152, 112), (190, 126), (212, 148), (238, 172), (250, 200)), th: 6pt)
  wpath(((140, 150), (166, 142), (168, 160), (196, 172), (204, 200), (176, 206), (150, 190)), th: 5pt)
  wpath(((196, 176), (220, 164), (232, 182), (214, 196), (226, 212)), th: 5pt)
  wpath(((176, 216), (206, 232), (226, 262), (230, 300), (214, 326), (190, 330), (176, 312), (160, 320), (148, 300), (150, 268), (162, 246)), th: 5pt)
  wpath(((230, 300), (252, 312), (252, 334)), th: 5pt)
  wpath(((206, 232), (244, 222), (252, 238), (230, 262)), th: 4pt)
  wpath(((238, 172), (262, 170), (300, 168)), th: 4pt)
  wpath(((260, 220), (286, 216), (300, 224)), th: 4pt)
  wpath(((252, 238), (270, 252), (268, 280), (252, 288)), th: 4pt)
  // 斜线填充的长条（屋顶/铺面）
  for i in range(8) {
    draw.line(P(230 + i * 4, 188 - i * 3), P(244 + i * 4, 204 - i * 3), stroke: (paint: ink, thickness: 1.2pt))
  }
  // 西北外墙（粗，近墙处）
  wpath(((80, 190), (110, 180), (132, 196), (150, 214), (170, 222)), th: 5pt)
  wpath(((150, 214), (160, 236), (150, 252)), th: 4pt)
  wpath(((70, 232), (96, 220), (116, 236), (140, 250)), th: 4pt)
  // 西部横向虚墙（向园内延伸）
  pl(((56, 322), (180, 322)), th: 2.2pt, dash: (5pt, 3pt))
  pl(((186, 322), (230, 322)), th: 2.2pt, dash: (5pt, 3pt))
  // 虚线房基（西北群右侧）
  pl(((232, 160), (300, 148), (302, 260), (252, 264)), th: 1.2pt, dash: (4pt, 3pt))
  pl(((204, 260), (286, 260), (286, 286), (204, 286)), th: 1.2pt, dash: (4pt, 3pt))
  pl(((172, 290), (184, 296), (184, 342), (172, 342)), th: 1.2pt, dash: (4pt, 3pt))
  pl(((204, 322), (240, 322), (240, 336), (204, 336)), th: 1.2pt, dash: (4pt, 3pt))
  // 细实线房基
  wpath(((150, 260), (150, 290), (176, 296)), th: 3pt)

  // 小圆点（柱础/卵石，西北区）
  for i in range(70) {
    let xx = 84 + calc.rem(i * 37 + 13, 300)
    let yy = 130 + calc.rem(i * 53 + 7, 190)
    // 避开中部密集墙线区域，仅保留在空隙
    if xx > 250 or yy > 240 or (xx > 190 and yy > 210) {
      draw.circle(P(xx, yy), radius: (2.2 + calc.rem(i, 3) * 0.6) * L, stroke: (paint: ink, thickness: 0.7pt))
    }
  }

  // ==================== 西南部建筑群（x 110–330, y 430–650） ====================
  wpath(((140, 446), (200, 442), (240, 460), (256, 490), (300, 486)), th: 6pt)
  wpath(((200, 442), (212, 428), (240, 436), (246, 458)), th: 4pt)
  wpath(((156, 474), (190, 470), (220, 484), (228, 510), (206, 528), (180, 520), (160, 500)), th: 5pt)
  wpath(((228, 510), (262, 500), (286, 520), (286, 556), (262, 566), (240, 550), (228, 536)), th: 5pt)
  wpath(((252, 490), (256, 530), (250, 560)), th: 4pt)
  wpath(((190, 548), (216, 556), (236, 584), (232, 612), (206, 620), (184, 600), (178, 570)), th: 5pt)
  wpath(((232, 584), (258, 592), (272, 620), (262, 636)), th: 4pt)
  wpath(((262, 566), (296, 580), (300, 610), (288, 630)), th: 4pt)
  wpath(((240, 460), (274, 452), (300, 464), (296, 486)), th: 4pt)
  // 斜线填充长条
  for i in range(7) {
    draw.line(P(168 + i * 4, 470 - i * 1), P(178 + i * 4, 480 - i * 1), stroke: (paint: ink, thickness: 1.2pt))
  }
  // 外侧短墙（向左延伸）
  wpath(((112, 480), (140, 494), (172, 502)), th: 4pt)
  wpath(((160, 500), (178, 520), (176, 546)), th: 4pt)
  // 虚线部分
  pl(((282, 600), (322, 610), (326, 630)), th: 1.2pt, dash: (4pt, 3pt))
  pl(((250, 596), (252, 640)), th: 1.2pt, dash: (4pt, 3pt))
  // 小圆点
  for i in range(40) {
    let xx = 130 + calc.rem(i * 41 + 5, 190)
    let yy = 460 + calc.rem(i * 57 + 9, 180)
    if yy > 560 or xx > 280 or (xx > 160 and xx < 200 and yy > 520) {
      draw.circle(P(xx, yy), radius: 2.4 * L, stroke: (paint: ink, thickness: 0.7pt))
    }
  }

  // ==================== 中南部：柱础点群 + 方形建筑 ====================
  // 方形建筑（粗黑方框）
  wpath(((372, 522), (416, 524), (418, 568), (374, 570)), th: 6pt)
  // 点群（细小圆圈，散布在 x 300–500, y 500–640）
  for i in range(60) {
    let xx = 304 + calc.rem(i * 29 + 11, 196)
    let yy = 500 + calc.rem(i * 43 + 7, 150)
    if not (xx > 360 and xx < 430 and yy > 510 and yy < 580) {
      draw.circle(P(xx, yy), radius: (1.6 + calc.rem(i, 3) * 0.5) * L, stroke: (paint: ink, thickness: 0.6pt))
    }
  }
  // 零散小方块/黑点
  for (cx, cy) in ((436, 506), (504, 574), (330, 606), (452, 606), (470, 578), (320, 648), (560, 660)) {
    draw.rect(P(cx - 3, cy - 3), P(cx + 3, cy + 3), stroke: (paint: ink, thickness: 0.8pt))
  }

  // ==================== 左侧指北针 ====================
  draw.line(P(150, 346), P(150, 444), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(150, 444), P(140, 444), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(150, 444), P(160, 444), stroke: (paint: ink, thickness: 1.0pt))
  // 指针尖（细长）
  draw.line(P(150, 346), P(146, 388), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(150, 346), P(154, 388), stroke: (paint: ink, thickness: 0.8pt))
  t(146, 382, "N", sz: 7pt, w: "regular")

  // ==================== 比例尺 0–50 M ====================
  let sy = 722
  let sx = 104
  for i in range(4) {
    draw.rect(P(sx + i * 45, sy), P(sx + (i + 1) * 45, sy + 8), fill: (if calc.rem(i, 2) == 0 { ink } else { white }), stroke: (paint: ink, thickness: 0.7pt))
  }
  draw.line(P(sx, sy + 4), P(sx + 180, sy + 4), stroke: (paint: ink, thickness: 1.0pt))
  t(sx + 194, sy + 4, "50 M", sz: 7pt, w: "regular")
})
