// =====================================================================
// 图 6.27 —— 早期陶系（ware）分类线图
// 原图：figures/fig_6.27.jpg（603×757）
// 说明：按陶系统分组排列的典型器形与纹样：
//       J Ware / Dalma Painted；Dalma Impressed Ware / Black on Buff Ware；
//       Red on Buff Ware；Late Ubaid / Red, White and Black。
//       每件器物仅画口沿、器身轮廓与代表性纹带，分组名称按原图位置标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 603
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let ink = rgb("#141414")
#let ln = (paint: ink, thickness: 0.8pt)
#let ln2 = (paint: ink, thickness: 0.5pt)

// 分组名
#let grp(x, y, s) = draw.content(P(x, y), text(size: 9pt)[#s], anchor: "center")

// 器身轮廓：碗形（宽 x, 高 h，口沿 y）
#let bowlout(x, y, w, h, taper: 0.55) = {
  let pts = ((x, y), (x + w, y), (x + w * (0.5 + taper / 2), y + h * 0.55),
    (x + w * (0.5 + taper / 2.4), y + h), (x + w * (0.5 - taper / 2.4), y + h),
    (x + w * (0.5 - taper / 2), y + h * 0.55))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
}
// 口沿加粗带
#let rimb(x, y, w, th: 7) = draw.rect(P(x + 1, y), P(x + w - 1, y + th), fill: ink, stroke: none)

// 纹样：水平条纹带（在 [x0,x1]×[y0,y1] 内画条纹）
#let stripes(x0, x1, y0, y1, n: 4, vertical: false) = {
  for k in range(n) {
    let t = (k + 0.5) / n
    if vertical {
      draw.line(P(x0 + (x1 - x0) * t, y0), P(x0 + (x1 - x0) * t, y1), stroke: ln2)
    } else {
      draw.line(P(x0, y0 + (y1 - y0) * t), P(x1, y0 + (y1 - y0) * t), stroke: ln2)
    }
  }
}
// 锯齿带
#let zig(x0, x1, y0, y1, n: 5) = {
  let pts = ()
  for k in range(n * 2 + 1) {
    let x = x0 + (x1 - x0) * k / (n * 2)
    let y = if calc.even(k) { y0 } else { y1 }
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: 1.1pt))
}
// 三角带
#let tris(x0, x1, y0, y1, n: 5) = {
  for k in range(n) {
    let xa = x0 + (x1 - x0) * k / n
    let xb = x0 + (x1 - x0) * (k + 1) / n
    let xm = (xa + xb) / 2
    if calc.even(k) {
      draw.line(P(xa, y1), P(xm, y0), P(xb, y1), close: true, fill: ink, stroke: none)
    } else {
      draw.line(P(xa, y0), P(xm, y1), P(xb, y0), close: true, fill: none, stroke: ln2)
    }
  }
}
// 网格带
#let cross(x0, x1, y0, y1, n: 4) = {
  for k in range(n) {
    let xa = x0 + (x1 - x0) * k / n
    draw.line(P(xa, y0), P(xa + 10, y1), stroke: ln2)
    draw.line(P(xa + 10, y0), P(xa, y1), stroke: ln2)
  }
  for k in range(2) { draw.line(P(x0, y0 + (y1 - y0) * (k + 0.5) / 2), P(x1, y0 + (y1 - y0) * (k + 0.5) / 2), stroke: ln2) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第 1 组：J Ware（左） =================
  // 器 1：敞口碗，口沿横纹 + 黑带
  bowlout(14, 22, 152, 58, taper: 0.72)
  rimb(14, 26, 152, th: 10)
  stripes(28, 142, 40, 62, n: 4)
  draw.rect(P(20, 62), P(158, 76), fill: ink, stroke: none)
  // 器 2：钵，口沿竖条 + 三角
  bowlout(22, 94, 130, 54, taper: 0.68)
  rimb(22, 96, 130, th: 8)
  for k in range(8) { draw.line(P(38 + k * 12, 106), P(38 + k * 12, 132), stroke: ln2) }
  tris(34, 142, 128, 144, n: 5)
  // 器 3：小杯（右侧）
  bowlout(182, 24, 86, 78, taper: 0.5)
  rimb(182, 26, 86, th: 7)
  // 点带 + 斜线
  for k in range(4) { draw.circle(P(200 + k * 17, 50 + calc.rem(k, 2) * 22), radius: 7 * u, fill: ink, stroke: none) }
  for k in range(4) { draw.circle(P(200 + k * 17, 88), radius: 7 * u, fill: ink, stroke: none) }
  draw.line(P(190, 112), P(210, 96), stroke: ln2)
  draw.line(P(210, 112), P(230, 96), stroke: ln2)
  grp(88, 176, "J 类陶")

  // ================= 第 1 组：Dalma Painted（右） =================
  // 器 1：小罐（深色口沿 + 几何带）
  bowlout(352, 22, 62, 88, taper: 0.72)
  rimb(352, 24, 62, th: 6)
  tris(362, 404, 62, 86, n: 4)
  stripes(366, 400, 92, 104, n: 2)
  // 器 2：截口罐（三角 + 点）
  bowlout(466, 24, 72, 74, taper: 0.74)
  rimb(466, 26, 72, th: 7)
  for k in range(3) { draw.line(P(476 + k * 20, 70), P(486 + k * 20, 46), stroke: ln2) }
  // 器 3：圆腹小罐（右）
  bowlout(540, 84, 58, 62, taper: 0.86)
  rimb(540, 86, 58, th: 6)
  zig(552, 588, 104, 122, n: 4)
  grp(438, 176, "达尔马彩陶")

  // ================= 第 2 组：Dalma Impressed Ware（左） =================
  // 高颈罐
  bowlout(16, 196, 74, 96, taper: 0.62)
  rimb(16, 198, 74, th: 12)
  draw.line(P(24, 232), P(82, 232), stroke: ln)
  // 纵向压印短划
  for k in range(6) { draw.line(P(30 + k * 9, 240), P(32 + k * 9, 258), stroke: ln2) }
  zig(28, 80, 262, 280, n: 3)
  // 碗（残）
  bowlout(118, 226, 84, 62, taper: 0.6)
  rimb(118, 228, 84, th: 6)
  tris(128, 190, 244, 264, n: 4)
  stripes(130, 188, 268, 280, n: 2)
  grp(186, 332, "达尔马压印纹陶")

  // ================= 第 2 组：Black on Buff Ware（右） =================
  // 器 1：浅碗，黑口沿与交叉网带
  bowlout(300, 196, 146, 66, taper: 0.74)
  rimb(300, 198, 146, th: 10)
  cross(316, 430, 214, 244, n: 7)
  stripes(318, 428, 248, 258, n: 2)
  // 器 2：小杯（右）
  bowlout(480, 198, 74, 96, taper: 0.68)
  rimb(480, 200, 74, th: 9)
  draw.rect(P(488, 222), P(546, 262), fill: ink, stroke: none)
  draw.line(P(492, 228), P(542, 256), stroke: rgb("#ffffff"), thickness: 1.2pt)
  draw.circle(P(518, 242), radius: 8 * u, fill: rgb("#ffffff"), stroke: none)
  // 器 3：带流小罐
  bowlout(548, 270, 50, 70, taper: 0.7)
  rimb(548, 272, 50, th: 7)
  stripes(556, 590, 292, 318, n: 4)
  grp(486, 332, "浅地黄陶黑彩")

  // ================= 第 3 组：Red on Buff Ware =================
  // 双碗（并排）
  for x in (96, 162) {
    bowlout(x, 360, 58, 86, taper: 0.62)
    rimb(x, 362, 58, th: 8)
    draw.rect(P(x + 8, 384), P(x + 50, 404), fill: ink, stroke: none)
    draw.line(P(x + 10, 412), P(x + 48, 412), stroke: ln)
  }
  // 宽浅碗（横条）
  bowlout(268, 364, 152, 52, taper: 0.78)
  rimb(268, 366, 152, th: 12)
  stripes(286, 402, 386, 406, n: 4)
  // 折腹碗（右）
  bowlout(420, 364, 96, 50, taper: 0.72)
  rimb(420, 366, 96, th: 12)
  draw.line(P(434, 392), P(500, 392), stroke: ln)
  // 下方小杯与小碗
  bowlout(148, 430, 76, 44, taper: 0.5)
  stripes(156, 216, 442, 468, n: 4, vertical: true)
  bowlout(318, 430, 154, 56, taper: 0.68)
  rimb(318, 432, 154, th: 8)
  zig(336, 454, 454, 472, n: 6)
  draw.line(P(336, 480), P(454, 480), stroke: ln)
  grp(300, 500, "浅地黄陶红彩")

  // ================= 第 4 组：Late Ubaid（左） =================
  // 大碗：三角带 + 黑带
  bowlout(22, 556, 108, 68, taper: 0.7)
  rimb(22, 558, 108, th: 8)
  tris(34, 118, 578, 600, n: 5)
  draw.rect(P(30, 602), P(120, 614), fill: ink, stroke: none)
  // 小碗：点带 + 三角
  bowlout(134, 568, 72, 50, taper: 0.62)
  rimb(134, 570, 72, th: 6)
  for k in range(4) { draw.circle(P(148 + k * 14, 590), radius: 4.5 * u, fill: ink, stroke: none) }
  tris(146, 194, 600, 612, n: 3)
  // 小杯：点列与条纹
  bowlout(28, 652, 72, 54, taper: 0.55)
  rimb(28, 654, 72, th: 9)
  for k in range(4) { draw.circle(P(42 + k * 13, 676), radius: 5 * u, fill: ink, stroke: none) }
  // 碗：棋盘格
  bowlout(130, 648, 80, 62, taper: 0.68)
  rimb(130, 650, 80, th: 7)
  for i in range(4) { for j in range(2) {
    if calc.even(i + j) {
      draw.rect(P(138 + i * 16, 664 + j * 14), P(152 + i * 16, 676 + j * 14), fill: ink, stroke: none)
    }
  } }
  grp(80, 732, "乌拜德晚期")

  // ================= 第 4 组：Red, White and Black =================
  // 碗 1：横带 + 黑块（右下留残）
  bowlout(330, 556, 84, 122, taper: 0.84)
  rimb(330, 558, 84, th: 6)
  for k in range(3) { draw.line(P(338, 574 + k * 8), P(406, 574 + k * 8), stroke: ln2) }
  draw.rect(P(334, 602), P(410, 630), fill: ink, stroke: none)
  // 碗 2：星纹 + 黑色带
  bowlout(460, 556, 118, 120, taper: 0.84)
  rimb(460, 558, 118, th: 6)
  // 五角星
  for k in range(5) {
    let a = (k * 144 - 90) * 1deg
    let x = 518 + 22 * calc.cos(a)
    let y = 592 + 22 * calc.sin(a)
    let a2 = ((k + 1) * 144 - 90) * 1deg
    draw.line(P(x, y), P(518 + 22 * calc.cos(a2), 592 + 22 * calc.sin(a2)), stroke: ln)
  }
  draw.rect(P(508, 578), P(528, 612), fill: ink, stroke: none)
  draw.rect(P(464, 618), P(574, 646), fill: ink, stroke: none)
  // 残破底边
  draw.line(P(470, 648), P(500, 668), P(546, 664), P(570, 646), stroke: ln)
  grp(451, 732, "红, 白 与 黑")
})
