// =====================================================================
// 图 11.137 —— 苏萨，大流士宫平面图（上）与向西看的航拍图像（下）
// 原图：figures/fig_11.137.jpg（608×832）
// 说明：上半为苏萨大流士宫平面：棕色粗线为泥砖墙，含 Apadana 柱厅、
//       宫区 A、C1/C2/C3、"Cour de l'est"（东院）、"Passage royal"（御道）、
//       Entrée Résidence、Esplanade、Porte（门）、Propylée（门廊）、
//       Poterne（边门）、Entrée principale（主入口）、ACROPOLE、
//       "Place d'Armes"、VILLE ROYALE 等标注；浅灰线为地形等高线；
//       右上指北针，底部 0–100 m 比例尺。
//       下半为自东向西的航拍照片（天空—平原—村落—土丘—遗迹—树丛），
//       以彩色色带与简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 608
#let H = 832
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")
#let brown = rgb("#8a4a2a")
#let brownl = rgb("#b07a52")
#let cont = rgb("#9a9a9a")
#let sky = rgb("#8f9aa6")
#let plain = rgb("#b9a98a")
#let field = rgb("#a89a72")
#let fieldd = rgb("#8f845c")
#let vill = rgb("#9a8a6c")
#let tell = rgb("#c9a878")
#let tell2 = rgb("#b8946a")
#let tree = rgb("#4f6a3a")
#let treed = rgb("#3c5230")
#let road = rgb("#d8c8a8")

// 折线
#let pl(pts, th: 0.8pt, col: ink, close: false) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if close { draw.line(close: true, ..arr, stroke: (paint: col, thickness: th)) }
  else { draw.line(..arr, stroke: (paint: col, thickness: th, join: "round")) }
}
// 填充多边形
#let fill(pts, col) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: true, ..arr, fill: col, stroke: none)
}
// 旋转点：绕 (200, 300) 旋转 -12°（使建筑群与原图一致略向右下倾斜）
#let rot(x, y) = {
  let a = 12deg
  let cx = 200
  let cy = 300
  let dx = x - cx
  let dy = y - cy
  // 屏幕坐标 y 向下：顺时针旋转角为正
  (cx + dx * calc.cos(a) - dy * calc.sin(a), cy + dx * calc.sin(a) + dy * calc.cos(a))
}
// 旋转矩形（墙线）
#let rbox(x0, y0, x1, y1, th: 2.6pt, col: brown, fillc: none) = {
  let q = (rot(x0, y0), rot(x1, y0), rot(x1, y1), rot(x0, y1))
  pl(q, th: th, col: col, close: true)
}
// 旋转矩形填充
#let rfill(x0, y0, x1, y1, col: brown) = {
  let q = (rot(x0, y0), rot(x1, y0), rot(x1, y1), rot(x0, y1))
  fill(q, col)
}
// 不规则闭合轮廓
#let blob(cx, cy, rx, ry, k: 18, seed: 0) = {
  let pts = ()
  for i in range(k) {
    let a = 2 * calc.pi * i / k
    let r = 1 + 0.09 * calc.sin(3 * a + seed) + 0.06 * calc.sin(5 * a + 2 * seed)
    pts.push((cx + rx * r * calc.cos(a), cy + ry * r * calc.sin(a)))
  }
  pts
}
// 文字
#let t(x, y, s, sz: 6.4pt, anchor: "center", rot: 0deg, col: ink, w: "regular", bg: 0) = {
  if bg > 0 { draw.rect(P(x - bg, y - 4), P(x + bg, y + 4), fill: white, stroke: none) }
  let body = text(size: sz, fill: col, weight: w)[#s]
  if rot == 0deg { draw.content(P(x, y), body, anchor: anchor) }
  else { draw.content(P(x, y), rotate(rot, reflow: true, body), anchor: anchor) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 上半：平面图底图 ====================
  // 等高线（周围山坡）：西侧、北侧与东侧密集
  for (cx, cy, rx, ry, sd) in (
    (48, 70, 46, 30, 0.2), (44, 110, 40, 26, 1.1), (50, 160, 36, 26, 2.0),
    (120, 40, 60, 26, 3.1), (210, 32, 70, 24, 4.0), (300, 40, 66, 26, 5.2),
    (390, 70, 50, 34, 6.1), (96, 380, 40, 34, 7.3), (56, 330, 30, 28, 8.2),
    (480, 130, 44, 40, 9.1), (480, 210, 40, 34, 10.3), (470, 290, 42, 36, 11.2),
    (500, 360, 42, 30, 12.1), (420, 430, 60, 30, 13.3), (300, 460, 70, 26, 14.0),
    (180, 455, 60, 24, 15.2),
  ) {
    for j in range(3) {
      let f = 1 - j * 0.26
      pl(blob(cx, cy, rx * f, ry * f, k: 18, seed: sd + j * 0.7), th: 0.5pt, col: cont, close: true)
    }
  }
  // 东侧陡坡（密集短斜线）
  for i in range(28) {
    let yy = 90 + i * 13
    draw.line(P(392 + 10 * calc.sin(i * 0.6), yy), P(414 + 8 * calc.sin(i * 0.6), yy - 6), stroke: (paint: cont, thickness: 0.45pt))
    draw.line(P(430, yy + 20), P(460, yy + 12), stroke: (paint: cont, thickness: 0.45pt))
  }

  // ==================== Apadana 柱厅（顶部） ====================
  // 柱厅主体（斜置方形），柱网点阵
  let aq = (rot(232, 108), rot(340, 108), rot(340, 204), rot(232, 204))
  pl(aq, th: 3.2pt, col: brown, close: true)
  // 柱网（6×6 小方格）
  for i in range(6) {
    for j in range(6) {
      let (px, py) = rot(244 + i * 17, 122 + j * 14)
      draw.rect(P(px - 2.2, py - 2.2), P(px + 2.2, py + 2.2), fill: white, stroke: (paint: brown, thickness: 0.6pt))
    }
  }
  // 柱厅两侧门道（棕色短墙）
  rbox(216, 114, 232, 124, th: 3pt)
  rbox(340, 114, 356, 124, th: 3pt)
  rbox(216, 190, 232, 204, th: 3pt)
  rbox(340, 190, 356, 204, th: 3pt)
  t(204, 116, "阿帕达纳宫", sz: 6.6pt)

  // ==================== 宫区主体（A、C1、C2、C3 等） ====================
  // 外围大轮廓（斜置矩形）
  rbox(74, 216, 330, 430, th: 3.2pt)
  // 内部主要隔墙（粗棕色）
  // 南北向纵墙
  rbox(108, 232, 118, 420, th: 2.6pt)
  rbox(150, 232, 160, 420, th: 2.6pt)
  rbox(196, 232, 206, 420, th: 2.6pt)
  rbox(238, 232, 248, 420, th: 2.6pt)
  rbox(286, 232, 296, 420, th: 2.6pt)
  // 东西向横墙
  rbox(74, 268, 330, 276, th: 2.6pt)
  rbox(74, 330, 330, 338, th: 2.6pt)
  rbox(74, 388, 330, 396, th: 2.6pt)
  // 细分小室（A 区与 C1 区的多排长条房间）
  for i in range(7) {
    rbox(80 + i * 7, 340, 83 + i * 7, 386, th: 1.2pt)
  }
  for i in range(5) {
    rbox(162 + i * 7, 340, 165 + i * 7, 386, th: 1.2pt)
  }
  for i in range(4) {
    rbox(210 + i * 7, 282, 213 + i * 7, 328, th: 1.2pt)
  }
  // C3 / 东院（Cour de l'est）：右侧大方形院落
  rbox(250, 282, 330, 388, th: 3pt)
  rfill(252, 284, 256, 386)
  // 东院四周柱廊小点
  for i in range(5) {
    for j in range(5) {
      if i == 0 or i == 4 or j == 0 or j == 4 {
        let (px, py) = rot(262 + i * 15, 296 + j * 17)
        draw.circle(P(px, py), radius: 1.4 * L, fill: brown, stroke: none)
      }
    }
  }
  // 御道（"Passage royal"）：柱厅与东院之间的通道
  rbox(220, 232, 246, 268, th: 2.2pt)
  // 入口小室（右侧）
  rbox(296, 300, 330, 330, th: 2.4pt)
  rbox(300, 346, 330, 380, th: 2.4pt)

  // 建筑内标注
  t(140, 284, "A", sz: 7pt, w: "bold")
  t(176, 300, "C1", sz: 7pt, w: "bold")
  t(236, 302, "C2", sz: 7pt, w: "bold", bg: 10)
  t(282, 330, "C3", sz: 7pt, w: "bold", bg: 10)
  t(282, 312, "Cour 的 l'东", sz: 6.4pt, w: "bold", bg: 26)
  t(272, 250, "\"通道 王室\"", sz: 6.2pt, bg: 30)
  // 问号（未定区域）
  let (q1x, q1y) = rot(132, 250)
  t(q1x, q1y, "?", sz: 7pt, col: brown, w: "bold")
  let (q2x, q2y) = rot(316, 288)
  t(q2x, q2y, "?", sz: 7pt, col: brown, w: "bold")
  // 连接墙段（西侧与东侧小墙体）
  rbox(60, 280, 74, 300, th: 2.4pt)
  rbox(60, 340, 74, 360, th: 2.4pt)

  // ==================== 右侧：Entrée Résidence / Esplanade / Porte / Propylée ====================
  t(374, 354, "Entrée Résidence", sz: 6.4pt)
  t(374, 400, "Esplanade", sz: 6.6pt)
  // Porte（门，方形，中央柱网点）
  draw.rect(P(334, 408), P(370, 450), stroke: (paint: brown, thickness: 3.2pt))
  for i in range(3) {
    for j in range(3) {
      draw.circle(P(346 + i * 12, 418 + j * 11), radius: 1.6 * L, fill: brown, stroke: none)
    }
  }
  t(378, 446, "门", sz: 6.4pt, bg: 22)
  // Propylée（右下方门廊）
  draw.rect(P(488, 400), P(520, 432), stroke: (paint: brown, thickness: 3pt))
  for i in range(2) {
    for j in range(2) {
      draw.circle(P(497 + i * 14, 409 + j * 14), radius: 1.6 * L, fill: brown, stroke: none)
    }
  }
  t(530, 446, "门廊", sz: 6.4pt, bg: 26)
  // 虚线轮廓（未发掘/推测部分，右侧）
  pl(((520, 404), (560, 384), (592, 410)), th: 0.6pt, col: cont)
  // VILLE ROYALE 标注
  t(548, 384, "王室城", sz: 6.8pt, w: "bold")

  // ==================== 左侧 / 底部标注 ====================
  t(30, 296, "Poterne", sz: 6.4pt, anchor: "west")
  t(30, 438, "Entrée principale", sz: 6.4pt, anchor: "west")
  t(36, 486, "卫城", sz: 6.8pt, w: "bold")
  t(160, 492, "\"Place d'Armes\"", sz: 6.2pt, bg: 36)
  // 比例尺 0–100 m
  draw.line(P(262, 494), P(392, 494), stroke: (paint: ink, thickness: 0.9pt))
  for i in range(11) {
    draw.line(P(262 + i * 13, 490), P(262 + i * 13, 498), stroke: (paint: ink, thickness: 0.6pt))
  }
  t(262, 482, "0", sz: 5.4pt)
  t(288, 482, "10", sz: 5.4pt)
  t(314, 482, "20", sz: 5.4pt)
  t(340, 482, "30", sz: 5.4pt)
  t(366, 482, "40", sz: 5.4pt)
  t(392, 482, "50", sz: 5.4pt)
  t(410, 482, "100 米", sz: 5.4pt, anchor: "west")
  // 指北针（右上）
  draw.line(P(552, 26), P(552, 92), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(534, 56), P(570, 56), stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(P(552, 56), radius: 10 * L, stroke: (paint: ink, thickness: 0.7pt))
  fill(((552, 26), (547, 40), (552, 36), (557, 40)), ink)

  // 平面图与照片之间的分界线
  draw.line(P(0, 500), P(W, 500), stroke: (paint: ink, thickness: 0.8pt))

  // ==================== 下半：航拍照片（简化矢量示意） ====================
  // 天空（自上而下由灰蓝渐亮）
  fill(((0, 500), (W, 500), (W, 540), (0, 540)), sky)
  fill(((0, 540), (W, 540), (W, 552), (0, 552)), rgb("#b3b0a6"))
  // 远景平原（田野条带）
  fill(((0, 552), (W, 552), (W, 590), (0, 590)), fieldd)
  fill(((0, 590), (W, 590), (W, 630), (0, 630)), field)
  fill(((0, 630), (W, 630), (W, 670), (0, 670)), plain)
  // 远处田块横纹
  for i in range(8) {
    let yy = 556 + i * 9
    draw.line(P(0, yy), P(W, yy + 2), stroke: (paint: fieldd, thickness: 0.8pt))
  }
  // 村落带（中部：密集小建筑色块）
  fill(((0, 662), (W, 662), (W, 700), (0, 700)), vill)
  for i in range(46) {
    let xx = 8 + i * 13
    let yy = 668 + calc.rem(i * 7, 22)
    draw.rect(P(xx, yy), P(xx + 9, yy + 7), fill: rgb("#d2c8b2"), stroke: (paint: rgb("#7c745e"), thickness: 0.4pt))
  }
  // 村落中蓝色屋顶（小片蓝）
  fill(((300, 690), (332, 690), (336, 700), (296, 700)), rgb("#4a7fb5"))
  // 前景：土丘（大流士宫遗址台地，土黄色）
  fill(((28, 706), (120, 690), (250, 684), (430, 686), (580, 700), (606, 720), (606, 790), (560, 812), (300, 818), (80, 810), (28, 780)), tell)
  // 土丘上的遗址区（更深色块与墙基）
  fill(((150, 736), (450, 726), (520, 760), (500, 800), (180, 806), (140, 780)), tell2)
  fill(((280, 736), (420, 730), (470, 752), (440, 772), (290, 776), (262, 760)), rgb("#d2b88a"))
  // 土丘上的探沟/墙基矩形（北部与东南部）
  for (x0, y0, x1, y1) in ((300, 720, 360, 734), (370, 720, 430, 734), (440, 730, 500, 742), (500, 770, 560, 786), (470, 786, 540, 800)) {
    draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#a8875c"), stroke: (paint: rgb("#7a6340"), thickness: 0.5pt))
  }
  // 树丛（深绿色点簇）沿台地南缘与左侧
  for i in range(60) {
    let xx = 60 + calc.rem(i * 53, 520)
    let yy = 748 + calc.rem(i * 31, 70)
    if yy > 790 or xx < 150 or xx > 540 {
      draw.circle(P(xx, yy), radius: (4 + calc.rem(i, 5)) * L, fill: (if calc.rem(i, 2) == 0 { tree } else { treed }), stroke: none)
    }
  }
  for i in range(18) {
    let xx = 20 + i * 32
    draw.circle(P(xx, 700 + calc.rem(i * 13, 20)), radius: (6 + calc.rem(i, 4)) * L, fill: treed, stroke: none)
  }
  for i in range(16) {
    let xx = 370 + i * 15
    draw.circle(P(xx, 700 + calc.rem(i * 11, 14)), radius: 6 * L, fill: tree, stroke: none)
  }
  // 左前方蜿蜒小路（浅色）
  pl(((30, 818), (80, 790), (110, 760), (98, 736), (70, 716)), th: 4pt, col: road)
  // 近景右侧树丛（深绿大块）
  for i in range(10) {
    draw.circle(P(520 + calc.rem(i * 17, 70), 806 - calc.rem(i * 9, 30)), radius: (12 - i) * L, fill: treed, stroke: none)
  }
  // 照片前景边缘
  draw.line(P(0, 818), P(W, 818), stroke: (paint: rgb("#6e5e3e"), thickness: 1.2pt))
})
