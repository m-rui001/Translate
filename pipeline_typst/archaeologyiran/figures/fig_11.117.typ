// =====================================================================
// 图 11.117 —— 五座阿契美尼德时期柱厅建筑的平面图
// 原图：figures/fig_11.117.jpg（777×757）
// 说明：上排从左至右为 Charkhab、Sang-e Siah、Bardak-e Siah；
//       下排为 Palace P、Palace S。粗黑/灰色为墙体，小方块/圆点为柱位，
//       虚线为复原或推测墙体；底部附 0–20 m 比例尺与指北针。
//       坐标按原图像素量取（左上原点），y 轴翻转。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 777
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let wallgray = rgb("#585858")

// 绘制实心墙段
#let wall(x0, y0, x1, y1, col: ink) = draw.rect(P(x0, y0), P(x1, y1), fill: col, stroke: none)
// 绘制细线矩形
#let frame(x0, y0, x1, y1, col: ink, th: 0.6pt) = draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: col, thickness: th))
// 小方块柱位
#let sq(x, y, s: 3.2, filled: false) = draw.rect(P(x - s, y - s), P(x + s, y + s),
  fill: if filled { ink } else { white }, stroke: (paint: ink, thickness: 0.5pt))
// 小圆点柱位
#let dot(x, y, r: 2.2) = draw.circle(P(x, y), radius: r * u, fill: ink, stroke: none)
// 指北针
#let north(x, y, ang: 140deg) = {
  let dx = calc.cos(ang) * 26
  let dy = calc.sin(ang) * 26
  draw.line(P(x - dx, y + dy), P(x + dx, y - dy), stroke: (paint: ink, thickness: 0.8pt))
  // 箭头翼
  let hx = x + dx
  let hy = y - dy
  let wx = calc.cos(ang + 150deg) * 8
  let wy = calc.sin(ang + 150deg) * 8
  draw.line(P(hx, hy), P(hx - wx, hy + wy), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(hx, hy), P(hx + calc.cos(ang - 150deg) * 9, hy - calc.sin(ang - 150deg) * 9), stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(x - dx * 0.9, y + dy * 0.9 - 4), text(size: 6.4pt)[N], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================================================================
  // 1. Charkhab（左上）
  // ================================================================
  // 柱厅双线墙框（上下边各留门道缺口）
  frame(12, 72, 128, 192)
  frame(16, 76, 124, 188)
  // 上下门道
  draw.rect(P(60, 69), P(82, 76), fill: white, stroke: (paint: ink, thickness: 0.5pt))
  draw.rect(P(60, 188), P(82, 195), fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 柱厅内两列五排小方柱
  for cx in (52, 91) {
    for ry in (95, 112, 129, 146, 163) {
      sq(cx, ry, s: 3.4)
    }
  }
  // 柱厅内西侧纵向小方块与横线
  draw.line(P(30, 72), P(30, 192), stroke: (paint: ink, thickness: 0.45pt))
  // 东侧门廊（双线墙 + 4 列 11 排柱位）
  frame(131, 14, 191, 212)
  frame(135, 18, 187, 208)
  for cx in (144, 156, 168, 180) {
    for k in range(0, 12) {
      let ry = 30 + k * 15.6
      draw.rect(P(cx - 2.2, ry - 2.2), P(cx + 2.2, ry + 2.2), fill: none, stroke: (paint: ink, thickness: 0.45pt))
    }
  }
  // 通道口连线
  draw.rect(P(124, 130), P(135, 142), fill: white, stroke: (paint: ink, thickness: 0.45pt))
  // 标签与指北针
  draw.content(P(106, 228), text(size: 8.4pt)[Charkhab], anchor: "center")
  north(197, 220, ang: 50deg)

  // ================================================================
  // 2. Sang-e Siah（上中）
  // ================================================================
  // 主体厚墙轮廓
  wall(303, 4, 313, 230, col: wallgray)      // 西外墙
  wall(345, 4, 355, 230, col: wallgray)      // 西内墙
  wall(468, 4, 478, 230, col: wallgray)      // 东内墙
  wall(516, 4, 526, 230, col: wallgray)      // 东外墙
  wall(303, 4, 526, 12, col: wallgray)       // 北墙
  wall(303, 222, 526, 230, col: wallgray)    // 南墙
  // 内部分隔墙（留通道）
  wall(303, 48, 355, 56, col: wallgray)
  wall(303, 160, 355, 168, col: wallgray)
  wall(355, 48, 400, 56, col: wallgray)
  wall(355, 160, 400, 168, col: wallgray)
  wall(468, 48, 526, 56, col: wallgray)
  wall(468, 160, 526, 168, col: wallgray)
  wall(355, 4, 363, 48, col: wallgray)
  wall(355, 168, 363, 222, col: wallgray)
  wall(468, 4, 476, 48, col: wallgray)
  wall(468, 168, 476, 222, col: wallgray)
  // 中央大厅两列七排柱位
  for cx in (404, 438) {
    for k in range(0, 7) {
      let ry = 72 + k * 13.2
      sq(cx, ry, s: 3.0)
    }
  }
  // 北侧横向柱列
  for cx in (370, 388, 406, 424, 442) {
    for ry in (20, 34) { sq(cx, ry, s: 2.8) }
  }
  // 南侧横向柱列
  for k in range(0, 7) {
    let cx = 370 + k * 14.2
    for ry in (186, 202) { sq(cx, ry, s: 2.8) }
  }
  // 西侧柱列（两列 × 8 排）
  for cx in (317, 333) {
    for k in range(0, 8) {
      let ry = 58 + k * 13.2
      sq(cx, ry, s: 2.6)
    }
  }
  // 东侧柱廊（3 列 × 16 排）
  for cx in (484, 500, 514) {
    for k in range(0, 16) {
      let ry = 18 + k * 13.0
      sq(cx, ry, s: 2.5)
    }
  }
  // 标签、比例/断面小标记
  draw.content(P(410, 247), text(size: 8.4pt)[Sang-e Siah], anchor: "center")
  draw.line(P(300, 205), P(300, 230), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(300, 230), P(322, 230), stroke: (paint: ink, thickness: 0.6pt))
  for k in range(0, 4) { draw.line(P(303 + k * 6, 230), P(303 + k * 6, 236), stroke: (paint: ink, thickness: 0.4pt)) }

  // ================================================================
  // 3. Bardak-e Siah（右上）
  // ================================================================
  // 虚线复原墙（顶部与两侧）
  draw.line(P(618, 66), P(750, 66), stroke: (paint: ink, thickness: 0.6pt, dash: (3pt, 2pt)))
  draw.line(P(618, 74), P(750, 74), stroke: (paint: ink, thickness: 0.6pt, dash: (3pt, 2pt)))
  draw.line(P(618, 66), P(618, 160), stroke: (paint: ink, thickness: 0.6pt, dash: (3pt, 2pt)))
  draw.line(P(626, 78), P(626, 160), stroke: (paint: ink, thickness: 0.6pt, dash: (3pt, 2pt)))
  draw.line(P(750, 66), P(750, 160), stroke: (paint: ink, thickness: 0.6pt, dash: (3pt, 2pt)))
  draw.line(P(742, 78), P(742, 160), stroke: (paint: ink, thickness: 0.6pt, dash: (3pt, 2pt)))
  // 柱网 5 列 × 4 排
  for k in range(0, 5) {
    let cx = 642 + k * 20.5
    for j in range(0, 4) {
      let ry = 88 + j * 19
      // 交错画空心与实心/半实心柱位
      sq(cx, ry, s: 3.6, filled: calc.rem(k + j, 2) == 0)
      if calc.rem(k + j, 2) == 1 {
        draw.line(P(cx, ry - 3.6), P(cx, ry + 3.6), stroke: (paint: ink, thickness: 0.5pt))
      }
    }
  }
  // 南侧残墙与建筑细部
  draw.line(P(648, 168), P(648, 215), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(648, 168), P(760, 168), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(660, 175), P(760, 175), stroke: (paint: ink, thickness: 0.5pt))
  draw.rect(P(700, 168), P(742, 180), fill: none, stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(700, 168), P(700, 186), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(742, 168), P(760, 186), stroke: (paint: ink, thickness: 0.5pt))
  // 南侧零散柱位
  for (cx, ry) in ((662, 196), (680, 190), (698, 200), (720, 192), (742, 200)) {
    sq(cx, ry, s: 2.8, filled: true)
  }
  draw.content(P(687, 232), text(size: 8.4pt)[Bardak-e Siah], anchor: "center")
  north(622, 222, ang: 60deg)

  // ================================================================
  // 4. Palace P（左下）
  // ================================================================
  // 西翼：外墙与内部柱列
  wall(5, 300, 14, 640)
  wall(48, 300, 55, 640)
  wall(5, 300, 55, 308)
  wall(5, 632, 55, 640)
  wall(5, 345, 55, 352)
  wall(5, 590, 55, 598)
  // 西北角小室柱位（2×2）
  for cx in (22, 38) { for ry in (316, 331) { sq(cx, ry, s: 2.6) } }
  // 西翼长厅柱列（2 列 × 11 排）
  for cx in (20, 40) {
    for k in range(0, 11) { sq(cx, 360 + k * 21, s: 2.6) }
  }
  // 西南角小室柱位（2×2）
  for cx in (22, 38) { for ry in (608, 623) { sq(cx, ry, s: 2.6) } }

  // 中央大厅厚墙与门道缺口
  wall(55, 392, 78, 400)
  wall(100, 392, 125, 400)
  wall(148, 392, 175, 400)
  wall(55, 562, 78, 570)
  wall(100, 562, 125, 570)
  wall(148, 562, 175, 570)
  // 中央大厅柱网（7 列 × 7 排）+ 南北两排方基
  for k in range(0, 7) {
    let cx = 72 + k * 14.3
    for j in range(0, 7) {
      let ry = 415 + j * 20.5
      dot(cx, ry, r: 2.0)
    }
  }
  // 南北墙内侧的黑色方柱基（各 5 个）
  for k in range(0, 5) {
    let cx = 80 + k * 19
    wall(cx - 4, 402, cx + 4, 412, col: ink)
    wall(cx - 4, 550, cx + 4, 560, col: ink)
  }
  // 东侧柱廊：厚黑西墙 + 柱网 2 列 × 23 排 + 细线东边界
  wall(175, 290, 185, 635)
  for cx in (195, 215) {
    for k in range(0, 23) { dot(cx, 302 + k * 14.5, r: 2.0) }
  }
  frame(233, 292, 238, 632, th: 0.5pt)
  draw.content(P(100, 665), text(size: 8.6pt)[宫殿 P], anchor: "center")
  north(247, 622, ang: 45deg)

  // ================================================================
  // 5. Palace S（右下）
  // ================================================================
  // 西翼
  wall(300, 320, 309, 642)
  wall(347, 320, 355, 642)
  wall(300, 320, 355, 329)
  wall(300, 633, 355, 642)
  wall(300, 378, 355, 385)
  wall(300, 585, 355, 592)
  // 西翼长厅柱列（2 列 × 9 排）
  for cx in (317, 336) {
    for k in range(0, 9) { dot(cx, 397 + k * 20.5, r: 2.2) }
  }
  // 中央大厅厚墙与门道
  wall(355, 390, 385, 398)
  wall(415, 390, 445, 398)
  wall(470, 390, 478, 398)
  wall(355, 578, 385, 586)
  wall(415, 578, 445, 586)
  wall(470, 578, 478, 586)
  // 中央大厅复合柱基（2 列 × 4 排，方框套实心方块）
  for cx in (390, 442) {
    for k in range(0, 4) {
      let ry = 415 + k * 38
      draw.rect(P(cx - 8, ry - 8), P(cx + 8, ry + 8), fill: none, stroke: (paint: ink, thickness: 0.8pt))
      draw.rect(P(cx - 4.5, ry - 4.5), P(cx + 4.5, ry + 4.5), fill: ink, stroke: none)
    }
  }
  // 北侧柱列（4 列 × 2 排）
  for cx in (385, 410, 435, 460) {
    for ry in (342, 364) { dot(cx, ry, r: 2.2) }
  }
  // 南侧柱列（4 列 × 2 排）
  for cx in (385, 410, 435, 460) {
    for ry in (600, 624) { dot(cx, ry, r: 2.2) }
  }
  // 东侧柱廊
  wall(475, 345, 485, 625)
  for cx in (493, 515) {
    for k in range(0, 18) { dot(cx, 355 + k * 15.0, r: 2.1) }
  }
  frame(548, 345, 553, 625, th: 0.5pt)
  draw.content(P(410, 665), text(size: 8.6pt)[宫殿 S], anchor: "center")
  north(560, 625, ang: 45deg)

  // ================================================================
  // 比例尺（左下角）
  // ================================================================
  let sx = 8
  let sy = 735
  draw.line(P(sx, sy), P(sx + 118, sy), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(sx, sy - 6), P(sx, sy + 6), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(sx + 118, sy - 6), P(sx + 118, sy + 6), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(sx, sy - 17), text(size: 8.2pt)[0], anchor: "center")
  draw.content(P(sx + 118, sy - 17), text(size: 8.2pt)[20 m], anchor: "center")
})
