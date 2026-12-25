// =====================================================================
// 图 11.32 —— Sarrez：装饰青铜烧杯（Amelirad 与 Razmpoush 2015：图 5）
// 原图：figures/fig_11.32.jpg（804×457）
// 说明：左为杯身装饰展开线描（翼狮/斯芬克斯与人物，上下饰带为连珠/涡纹带）；
//       中为烧杯照片（灰褐金属质感示意）与器底圆形照片（放射花纹）；
//       右为杯形剖面/轮廓图（含上下饰带位置）与底视花纹（16 瓣蔷薇花），
//       附 3 cm 比例尺。照片为简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 804
#let H = 457
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let metal = rgb("#8f8574")
#let metald = rgb("#5e584c")
#let metalt = rgb("#b3a88f")

#let pl(pts, th: 0.7pt, col: ink, close: false, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill)
}
#let poly(pts, fill, col: none, th: 0.7pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if col == none { draw.line(close: true, ..arr, fill: fill, stroke: none) }
  else { draw.line(close: true, ..arr, fill: fill, stroke: (paint: col, thickness: th)) }
}
#let ell(x, y, rx, ry, th: 0.7pt, fill: white) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: fill, stroke: (paint: ink, thickness: th))
}
// 连珠/涡纹饰带（横带内重复小圆）
#let beadband(x0, x1, y, h: 12) = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(x0, y + h), P(x1, y + h), stroke: (paint: ink, thickness: 1.0pt))
  let n = int((x1 - x0) / 9)
  for i in range(n) {
    draw.circle(P(x0 + 5 + i * 9, y + h / 2), radius: 2.4 * L, stroke: (paint: ink, thickness: 0.7pt))
  }
}
// 椭圆纹饰带（涡卷）
#let scrollband(x0, x1, y, h: 12) = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(x0, y + h), P(x1, y + h), stroke: (paint: ink, thickness: 1.0pt))
  for i in range(int((x1 - x0) / 12)) {
    let cx = x0 + 8 + i * 12
    draw.circle(P(cx, y + h / 2), radius: 4 * L, stroke: (paint: ink, thickness: 0.7pt))
    draw.circle(P(cx, y + h / 2), radius: 1.6 * L, fill: ink, stroke: none)
  }
}
// 翼狮（斯芬克斯）：cx, cy 躯干中心，face 朝向
#let sphinx(cx, cy, s: 1, face: 1) = {
  ell(cx, cy, 50 * s, 18 * s, th: 0.8pt)
  // 头（人首，冠）
  ell(cx + face * 56 * s, cy - 26 * s, 12 * s, 14 * s, th: 0.8pt)
  pl(((cx + face * 46 * s, cy - 38 * s), (cx + face * 56 * s, cy - 54 * s), (cx + face * 66 * s, cy - 38 * s)), th: 0.8pt, close: true, fill: white)
  // 鬃/发
  pl(((cx + face * 46 * s, cy - 24 * s), (cx + face * 36 * s, cy - 12 * s), (cx + face * 44 * s, cy - 4 * s), (cx + face * 58 * s, cy - 10 * s)), th: 0.7pt, close: true, fill: ink)
  // 翼（上举，羽纹）
  pl(((cx - face * 6 * s, cy - 16 * s), (cx - face * 30 * s, cy - 62 * s), (cx - face * 62 * s, cy - 48 * s), (cx - face * 40 * s, cy - 12 * s)), th: 0.8pt, close: true, fill: white)
  for i in range(5) {
    draw.line(P(cx - face * 10 * s - face * i * 8 * s, cy - 18 * s - i * 3 * s), P(cx - face * 16 * s - face * i * 8 * s, cy - 54 * s + i * 4 * s), stroke: (paint: ink, thickness: 0.6pt))
  }
  // 前肢（向前抬）
  draw.line(P(cx + face * 30 * s, cy + 10 * s), P(cx + face * 62 * s, cy + 16 * s), stroke: (paint: ink, thickness: 1.8pt))
  draw.line(P(cx + face * 28 * s, cy + 8 * s), P(cx + face * 40 * s, cy + 38 * s), stroke: (paint: ink, thickness: 1.8pt))
  // 后肢（坐/立）
  draw.line(P(cx - face * 34 * s, cy + 10 * s), P(cx - face * 44 * s, cy + 44 * s), stroke: (paint: ink, thickness: 1.8pt))
  draw.line(P(cx - face * 26 * s, cy + 12 * s), P(cx - face * 30 * s, cy + 44 * s), stroke: (paint: ink, thickness: 1.8pt))
  // 尾（上卷）
  pl(((cx - face * 48 * s, cy - 8 * s), (cx - face * 70 * s, cy - 26 * s), (cx - face * 62 * s, cy - 42 * s)), th: 0.9pt)
}
// 直立人物（英雄/牵兽者）
#let hero(x, by, h: 110) = {
  let hy = by - h
  pl(((x - 12, hy + 30), (x + 12, hy + 30), (x + 16, by), (x - 16, by)), th: 0.8pt, close: true, fill: white)
  ell(x, hy + 14, 9, 11, th: 0.8pt)
  pl(((x - 9, hy + 8), (x, hy - 4), (x + 9, hy + 8), (x + 8, hy + 16), (x - 8, hy + 16)), th: 0.8pt, close: true, fill: white)
  // 短裙（流苏）
  for i in range(5) { draw.line(P(x - 10 + i * 5, by - 20), P(x - 11 + i * 5, by - 2), stroke: (paint: ink, thickness: 0.6pt)) }
  // 双臂（一臂持物）
  draw.line(P(x + 10, hy + 36), P(x + 34, hy + 20), stroke: (paint: ink, thickness: 1.3pt))
  draw.line(P(x - 10, hy + 36), P(x - 26, by - 30), stroke: (paint: ink, thickness: 1.3pt))
  // 长杖
  draw.line(P(x + 36, hy + 4), P(x + 36, by), stroke: (paint: ink, thickness: 1.3pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左：装饰展开线描 ====================
  // 上缘饰带（连珠）
  beadband(16, 452, 30, h: 14)
  scrollband(16, 452, 56, h: 16)
  // 主场景：左侧翼狮（朝右）+ 中右人物与第二只翼狮（朝左）
  sphinx(132, 306, s: 1.15, face: 1)
  hero(264, 392, h: 120)
  sphinx(350, 306, s: 1.1, face: -1)
  // 翼狮脚下的地面线
  draw.line(P(16, 392), P(452, 392), stroke: (paint: ink, thickness: 1.0pt))
  // 下缘饰带（连珠 + 涡纹）
  scrollband(16, 452, 404, h: 14)
  beadband(16, 452, 428, h: 12)

  // ==================== 中：烧杯照片与器底照片 ====================
  // 杯身（灰褐金属，直壁略收）
  poly(((540, 84), (668, 84), (664, 300), (650, 420), (558, 420), (544, 300)), metal, col: metald, th: 0.8pt)
  // 高光/暗部条带
  poly(((552, 90), (574, 90), (570, 410), (556, 410)), metalt)
  poly(((634, 90), (660, 90), (654, 400), (628, 400)), metald)
  // 口沿
  draw.rect(P(536, 72), P(672, 88), fill: metald, stroke: (paint: metald, thickness: 0.8pt))
  draw.rect(P(540, 80), P(668, 86), fill: metalt, stroke: none)
  // 杯身饰带（浅色横线）
  for yy in (120, 300, 340, 396) {
    draw.line(P(540, yy), P(668, yy), stroke: (paint: metalt, thickness: 1.2pt))
  }
  // 器底圆形照片（放射花纹）
  draw.circle(P(560, 465), radius: 54 * L, fill: metal, stroke: (paint: metald, thickness: 0.8pt))
  for i in range(12) {
    let a = 2 * calc.pi * i / 12
    draw.line(P(560, 465), P(560 + 44 * calc.cos(a), 465 + 44 * calc.sin(a)), stroke: (paint: metald, thickness: 1.0pt))
  }
  draw.circle(P(560, 465), radius: 16 * L, fill: metald, stroke: none)

  // ==================== 右：剖面/轮廓与底视花纹 ====================
  // 杯形轮廓（剖面，带壁厚）
  pl(((700, 76), (790, 76)), th: 1.0pt)
  pl(((700, 76), (704, 200), (712, 320), (722, 400), (768, 400), (778, 320), (786, 200), (790, 76)), th: 1.0pt)
  // 壁厚（内线）
  pl(((706, 86), (710, 200), (718, 318), (728, 390), (762, 390), (772, 318), (780, 200), (784, 86)), th: 0.6pt)
  // 内部饰带位置
  for yy in (120, 140, 300, 320, 380, 396) {
    draw.line(P(706, yy), P(784, yy), stroke: (paint: ink, thickness: 0.6pt))
  }
  // 比例尺 3 cm
  draw.line(P(724, 424), P(808, 424), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(724, 420), P(724, 428), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(808, 420), P(808, 428), stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(712, 424), text(size: 6pt)[0], anchor: "center")
  draw.content(P(816, 424), text(size: 6pt)[3 cm], anchor: "center")
  // 底视蔷薇花纹（16 瓣）
  draw.circle(P(766, 540), radius: 84 * L, stroke: (paint: ink, thickness: 1.0pt))
  for i in range(16) {
    let a = 2 * calc.pi * i / 16
    // 花瓣（椭圆沿径向）
    let px = 766 + 50 * calc.cos(a)
    let py = 540 + 50 * calc.sin(a)
    draw.line(P(766 + 14 * calc.cos(a), 540 + 14 * calc.sin(a)), P(766 + 80 * calc.cos(a), 540 + 80 * calc.sin(a)), stroke: (paint: ink, thickness: 0.8pt))
    // 花瓣两侧弧
    draw.line(P(766 + 30 * calc.cos(a + 0.12), 540 + 30 * calc.sin(a + 0.12)), P(766 + 74 * calc.cos(a + 0.06), 540 + 74 * calc.sin(a + 0.06)), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(766 + 30 * calc.cos(a - 0.12), 540 + 30 * calc.sin(a - 0.12)), P(766 + 74 * calc.cos(a - 0.06), 540 + 74 * calc.sin(a - 0.06)), stroke: (paint: ink, thickness: 0.6pt))
  }
  draw.circle(P(766, 540), radius: 16 * L, stroke: (paint: ink, thickness: 0.9pt))
  draw.circle(P(766, 540), radius: 5 * L, stroke: (paint: ink, thickness: 0.7pt))
  // 小字署名（右下角）
  draw.content(P(790, 444), text(size: 5.4pt, style: "italic")[A. Amelirad], anchor: "center")
})
