// =====================================================================
// 图 5.1 —— 土壤食物网（Soil food web）结构示意
// 原图：figures/fig_5_1.png（681×649 px）
// 地上：针叶树、倒木、根系；地下：细菌、真菌、原生生物（Protists）、
//   线虫（Nematode）、节肢动物（Arthropod）、蚯蚓（Earthworm）、
//   大型动物（Megafauna）；暗红箭头表示取食/能量流动方向。
// 注：生物体为简化矢量示意，标签文字与原图一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 681
#let H = 649
#let u = 12.0 / W
#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let ell(x, y, rx, ry, fill) = draw.circle(P(x, y), radius: ((rx + ry) / 2) * u, fill: fill, stroke: none)

#let poly(..pts, fill: none, stroke: none) = draw.line(..pts, close: true, fill: fill, stroke: stroke)
#let ink = rgb("#222222")
#let arrowc = rgb("#8a1a2a")
#let grn = rgb("#3a6a44")
#let brn = rgb("#6a4a32")
#let blue = rgb("#2a5a9a")
#let red = rgb("#9a2222")

#let T(x, y, body, anchor: "center", size: 8.5pt, fill: ink) = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: "bold", body))
}
#let arrow(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: arrowc, thickness: 2.2pt), mark: (end: "stealth", scale: 0.75, fill: arrowc))
}
// 细菌菌落：多个彩色圆点
#let colony(x, y, col) = {
  for (dx, dy) in ((0,0), (7,-4), (-8,-2), (5,6), (-5,7), (13,3), (-13,4), (2,-10)) {
    draw.circle(P(x + dx, y + dy), radius: 4.2 * u, fill: col, stroke: (paint: white, thickness: 0.4pt))
  }
}
// 线虫：正弦弯曲的粗线
#let worm(x, y, col, amp: 7, len: 48, t: 4pt) = {
  let pts = range(0, 10).map(i => P(x - len / 2 + i * len / 9, y + amp * calc.sin(i * 1.3)))
  draw.catmull(..pts, stroke: (paint: col, thickness: t))
}
// 真菌：红色伞盖 + 菌柄
#let fungus(x, y) = {
  poly(P(x - 22, y + 8), P(x - 12, y - 8), P(x, y - 12), P(x + 12, y - 8), P(x + 22, y + 8), fill: rgb("#7a1a2a"), stroke: none)
  poly(P(x - 3, y + 8), P(x - 2, y + 24), P(x + 3, y + 24), P(x + 4, y + 8), fill: rgb("#d8b0a0"), stroke: none)
  draw.line(P(x - 14, y - 2), P(x, y + 4), P(x + 14, y - 2), stroke: (paint: rgb("#e8c8c0"), thickness: 1pt))
}
// 简化昆虫
#let insect(x, y, col: rgb("#333333"), len: 12, legs: true) = {
  ell(x, y, len * 0.35, len, col)
  draw.circle(P(x, y - len * 1.1), radius: len * 0.3 * u, fill: col, stroke: none)
  if legs {
    for i in (-1, 0, 1) {
      draw.line(P(x - len * 0.3, y + i * len * 0.4), P(x - len * 0.9, y + i * len * 0.5), stroke: (paint: col, thickness: 0.9pt))
      draw.line(P(x + len * 0.3, y + i * len * 0.4), P(x + len * 0.9, y + i * len * 0.5), stroke: (paint: col, thickness: 0.9pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 倒木（左侧） ----------
  poly(P(138, 228), P(175, 205), P(270, 195), P(365, 210), P(385, 235), P(345, 252), P(230, 265), P(150, 252), fill: brn, stroke: (paint: rgb("#3a2a1a"), thickness: 1pt))
  for k in range(4) {
    draw.line(P(165 + k * 45, 220 - k * 3), P(185 + k * 45, 248 - k * 3), stroke: (paint: rgb("#8a7a6a"), thickness: 1.2pt))
  }
  // ---------- 针叶树 ----------
  poly(P(405, 30), P(440, 80), P(425, 82), P(455, 120), P(438, 122), P(465, 165), P(445, 168), P(470, 205), P(455, 208), P(470, 235), P(400, 235), P(410, 205), P(390, 202), P(412, 165), P(392, 162), P(418, 120), P(400, 118), P(430, 80), P(415, 78), fill: grn, stroke: none)
  draw.line(P(432, 232), P(432, 300), stroke: (paint: brn, thickness: 7pt))
  // 根系
  for (dx, dy) in ((-70, 60), (-45, 80), (0, 92), (45, 80), (72, 58), (-100, 65), (100, 62), (-55, 45), (55, 48)) {
    draw.line(P(432, 298), P(432 + dx, 298 + dy), stroke: (paint: rgb("#4a3a2a"), thickness: 4pt))
  }
  // 地面草线
  for k in range(8) {
    draw.line(P(310 + k * 35, 330), P(325 + k * 35, 318), stroke: (paint: rgb("#5a7a4a"), thickness: 1.2pt))
  }

  // ---------- 生物图标 ----------
  // 左：细菌
  T(45, 320, [细菌], size: 8.5pt)
  colony(92, 352, blue)
  // 原生生物（变形虫状灰蓝轮廓）
  poly(P(20, 448), P(36, 432), P(58, 438), P(66, 455), P(56, 472), P(34, 474), P(18, 464), fill: rgb("#8a9aaa"), stroke: none)
  draw.circle(P(40, 452), radius: 8 * u, fill: rgb("#6aa0c8"), stroke: none)
  T(30, 486, [原生生物], size: 8.5pt)
  // 左线虫（红线虫）
  worm(133, 452, red)
  T(125, 480, [线虫], size: 8.5pt)
  // 左真菌
  fungus(232, 332)
  T(290, 322, [真菌], size: 8.5pt)
  // 绿色线虫（左中）
  worm(252, 495, rgb("#3a8a5a"), amp: 5, len: 30)
  T(245, 535, [线虫], size: 8.5pt)
  // 右侧细菌与真菌
  T(370, 372, [细菌], size: 8.5pt)
  colony(420, 372, rgb("#2a5a6a"))
  fungus(515, 332)
  T(465, 322, [真菌], size: 8.5pt)
  // 右上节肢动物
  T(628, 300, [节肢动物], size: 8.5pt)
  insect(640, 338, len: 14)
  // 绿色线虫（右侧）
  worm(610, 392, rgb("#2a7a4a"), amp: 5, len: 34)
  T(630, 422, [线虫], size: 8.5pt)
  // 红色线虫（右下）
  worm(650, 492, red)
  T(640, 520, [线虫], size: 8.5pt)
  // 蚯蚓
  let ew = range(0, 14).map(i => P(410 + i * 8, 450 - 12 * calc.sin(i * 0.55)))
  draw.catmull(..ew, stroke: (paint: rgb("#a06a3a"), thickness: 6pt))
  T(512, 462, [蚯蚓], size: 8.5pt)
  // 中央紫色线虫
  worm(335, 552, rgb("#7a4a8a"), amp: 4, len: 36, t: 5pt)
  T(380, 530, [线虫], size: 8.5pt)
  // 下中甲虫
  T(312, 628, [节肢动物], size: 8.5pt)
  ell(382, 620, 12, 20, rgb("#2a5a3a"))
  draw.line(P(382, 602), P(382, 638), stroke: (paint: ink, thickness: 1pt))
  // 大型动物（鼹鼠状）
  ell(535, 600, 62, 30, rgb("#a89a8a"))
  poly(P(470, 602), P(438, 612), P(470, 618), fill: rgb("#a89a8a"), stroke: none)
  draw.circle(P(468, 605), radius: 3 * u, fill: rgb("#3a3a3a"), stroke: none)
  poly(P(590, 592), P(635, 570), P(600, 606), fill: rgb("#a89a8a"), stroke: none)
  T(560, 648, [大型动物], size: 8.5pt)

  // ---------- 暗红箭头（取食流向） ----------
  arrow((165, 268), (110, 315))
  arrow((120, 248), (148, 300))
  arrow((235, 250), (238, 295))
  arrow((500, 250), (470, 290))
  arrow((465, 290), (420, 335))
  arrow((545, 260), (525, 300))
  arrow((550, 345), (580, 370))
  arrow((540, 360), (470, 420))
  arrow((600, 410), (628, 455))
  arrow((95, 398), (60, 430))
  arrow((100, 396), (128, 425))
  arrow((155, 490), (300, 540))
  arrow((265, 505), (320, 540))
  arrow((465, 480), (505, 560))
  arrow((360, 570), (372, 592))
  arrow((600, 355), (625, 315))
})
