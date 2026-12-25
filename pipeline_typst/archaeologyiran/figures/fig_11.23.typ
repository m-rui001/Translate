// =====================================================================
// 图 11.23 —— 伊朗西北部及邻近地区的乌拉尔图要塞遗址呈集群状排列
//            （Biscione 和 Dan 2019：图 6；图片由 Roberto Dan 提供）
// 原图：figures/fig_11.23.jpg（572×382）
// 说明：灰度地形底图（示意的山脉排线）上标出：
//       - 深灰湖泊：乌尔米耶湖（中央偏右）与凡湖等；
//       - 斜贯全图的粗黑线（一条分界/路线，自北向南偏东）；
//       - 12 个椭圆集群 I–XII（罗马数字），集群内外有 ▲（三角形）与 ■（方形）
//         两类要塞遗址符号；
//       - 散布于西部的三角形遗址与中部的方形遗址；细灰线为河流与边界。
//       地形与符号位置按原图简化示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 572
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let lake = rgb("#4a4a4a")
#let relief = rgb("#9a9a9a")
#let reliefd = rgb("#6e6e6e")
#let river = rgb("#a8a8a8")
#let dashc = rgb("#555555")

// 折线
#let pl(pts, th: 0.7pt, col: ink, close: false, dash: none) = {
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
// 三角形（▲）
#let tri(x, y, s: 5, col: ink) = {
  poly(((x, y - s), (x + s * 0.9, y + s * 0.75), (x - s * 0.9, y + s * 0.75)), col)
}
// 方形（■）
#let sq(x, y, s: 4.5, col: ink) = {
  draw.rect(P(x - s, y - s), P(x + s, y + s), fill: col, stroke: none)
}
// 椭圆轮廓（集群）
#let ring(cx, cy, rx, ry, th: 1.3pt) = {
  // 用旋转椭圆近似：多段折线
  let pts = ()
  for i in range(40) {
    let a = 2 * calc.pi * i / 40
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pl(pts, th: th, close: true)
}
// 罗马数字标注
#let roman(x, y, s, sz: 7pt) = {
  draw.content(P(x, y), text(size: sz, weight: "bold")[#s], anchor: "center")
}
// 山脉排线（短斜线，确定性分布）
#let reliefarea(x0, y0, x1, y1, n: 120, seed: 1) = {
  for i in range(n) {
    let xx = x0 + calc.rem(i * 37 + seed * 13, int(x1 - x0))
    let yy = y0 + calc.rem(i * 53 + seed * 7, int(y1 - y0))
    let len = 5 + calc.rem(i * 3, 6)
    draw.line(P(xx, yy), P(xx + len, yy - len * 0.7), stroke: (paint: (if calc.rem(i, 3) == 0 { reliefd } else { relief }), thickness: 0.5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 地形底图（山地排线带） ====================
  // 北部与东北部山带
  reliefarea(0, 0, 572, 70, n: 380, seed: 1)
  reliefarea(40, 30, 260, 110, n: 260, seed: 2)
  reliefarea(300, 20, 572, 120, n: 260, seed: 3)
  // 中东南亚美尼亚/扎格罗斯山带（东南向）
  reliefarea(330, 120, 470, 300, n: 220, seed: 4)
  reliefarea(430, 60, 572, 240, n: 220, seed: 5)
  // 中央高原与西部山地
  reliefarea(120, 120, 330, 240, n: 220, seed: 6)
  reliefarea(0, 120, 140, 260, n: 180, seed: 7)
  reliefarea(180, 220, 380, 330, n: 180, seed: 8)
  // 东南山区
  reliefarea(300, 280, 572, 382, n: 220, seed: 9)

  // 河流（细灰线）
  pl(((230, 0), (250, 60), (240, 110), (270, 170), (300, 220), (290, 280), (320, 340), (310, 382)), th: 0.6pt, col: river)
  pl(((80, 0), (90, 60), (140, 110), (160, 150), (210, 170), (240, 220)), th: 0.6pt, col: river)
  pl(((460, 120), (480, 170), (460, 220), (480, 280), (520, 340), (560, 382)), th: 0.6pt, col: river)
  pl(((380, 120), (400, 160), (390, 200), (410, 240)), th: 0.6pt, col: river)
  pl(((30, 150), (70, 190), (110, 200), (150, 240), (160, 300), (190, 340)), th: 0.6pt, col: river)

  // 国界/边界（点划线，简化）
  pl(((500, 30), (540, 80), (548, 140), (520, 200), (490, 250), (500, 310), (470, 360)), th: 0.7pt, col: dashc, dash: (4pt, 2pt))
  pl(((0, 250), (60, 260), (120, 250), (180, 270), (250, 280), (300, 300)), th: 0.7pt, col: dashc, dash: (4pt, 2pt))

  // ==================== 湖泊（深灰） ====================
  // 乌尔米耶湖（中央偏右，南北长）
  poly(((330, 150), (348, 158), (360, 175), (366, 200), (388, 215), (396, 240), (390, 260), (372, 258), (356, 240), (344, 215), (336, 190)), lake)
  // 凡湖（东侧，不规则）
  poly(((548, 200), (562, 206), (570, 228), (566, 252), (552, 258), (542, 242), (544, 220)), lake)
  // 小湖（左中）
  poly(((236, 150), (248, 144), (256, 156), (252, 168), (240, 168)), lake)
  poly(((214, 166), (224, 162), (230, 172), (220, 176)), lake)
  // 塞凡湖（北侧小湖，示意）
  poly(((404, 56), (420, 54), (424, 68), (410, 72)), lake)

  // ==================== 斜贯分界线（粗黑） ====================
  draw.line(P(280, 22), P(405, 296), stroke: (paint: ink, thickness: 2.2pt))

  // ==================== 集群椭圆与编号 ====================
  // II（左上）
  ring(330, 56, 22, 20)
  roman(306, 56, "II")
  // I（右上）
  ring(390, 46, 26, 22)
  roman(424, 58, "I")
  // III
  ring(348, 100, 26, 22)
  roman(312, 104, "III")
  // IV
  ring(360, 130, 28, 20)
  roman(396, 132, "IV")
  // V
  ring(352, 150, 24, 14)
  roman(392, 146, "V")
  // VI
  ring(390, 146, 14, 16)
  roman(412, 154, "VI")
  // XI
  ring(250, 116, 22, 16)
  roman(242, 100, "XI")
  // XII
  ring(284, 132, 14, 14)
  roman(292, 120, "XII")
  // X
  ring(248, 150, 18, 16)
  roman(232, 150, "X")
  // IX
  ring(292, 188, 24, 12)
  roman(286, 204, "IX")
  // VII
  ring(372, 218, 20, 26)
  roman(344, 208, "VII")
  // VIII
  ring(390, 268, 26, 10)
  roman(402, 286, "VIII")

  // ==================== 遗址符号：集群内 ====================
  // II 内：2■ + 1▲
  sq(326, 50); sq(338, 62); tri(330, 68)
  // I 内：2■ + 2▲
  sq(384, 40); sq(396, 52); tri(380, 56); tri(398, 34)
  // III 内：2■ + 2▲
  sq(344, 96); sq(356, 108); tri(340, 110); tri(354, 92)
  // IV 内：2■ + 1▲
  sq(352, 126); sq(366, 132); tri(356, 140)
  // V 内：1■ + 1▲
  sq(346, 148); tri(360, 152)
  // VI 内：1▲
  tri(390, 148)
  // XI 内：2■ + 2▲
  sq(244, 112); sq(258, 118); tri(248, 124); tri(260, 108)
  // XII 内：2■ + 1▲
  sq(280, 128); sq(288, 138); tri(284, 144)
  // X 内：2■ + 2▲（含 L 形聚落块）
  poly(((240, 146), (258, 144), (260, 154), (252, 156), (252, 162), (240, 162)), ink)
  tri(250, 140); tri(262, 150)
  // IX 内：2■ + 2▲
  sq(282, 184); sq(300, 190); tri(290, 192); tri(304, 184)
  // VII 内：2■ + 1▲
  sq(368, 212); sq(376, 224); tri(372, 232)
  // VIII 内：3■ + 1▲
  sq(382, 264); sq(390, 268); sq(398, 266); tri(388, 272)

  // ==================== 散布的三角形（西部与北部） ====================
  for (x, y) in ((28, 176), (40, 162), (50, 180), (66, 128), (80, 152), (96, 178), (104, 166), (120, 180), (132, 164), (144, 178), (156, 168), (170, 146), (188, 118), (150, 196), (210, 140), (224, 132), (204, 66), (236, 100), (182, 60), (160, 50), (350, 76), (470, 180), (456, 300), (420, 320), (320, 340), (40, 110)) {
    tri(x, y, s: 4.2)
  }

  // ==================== 散布的方形（中部与集群之间） ====================
  for (x, y) in ((236, 128), (276, 150), (300, 140), (330, 140), (336, 116), (316, 172), (340, 178), (268, 168), (232, 112), (250, 96), (286, 96), (320, 200), (346, 200), (382, 72), (362, 62)) {
    sq(x, y, s: 3.8)
  }
})
