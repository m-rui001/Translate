// =====================================================================
// 图 9.9 —— 微塑料作为污染物的生物载体沿海洋食物链传递
// 原图：figures/fig9.9.jpg（1188×662 px，书内中文版）
// 左上：微塑料显微照片（黑色背景 + 颗粒示意）；左中：物理/化学特性
// 韦恩图；左下：聚合物添加剂、吸附污染物与金属/POPs/有机物/生物膜；
// 中：浮游动物→蟹→鱼→（摄入/转移）→鸟→海豹→鲨鱼；右：生物效应与
// 生物累积两圆及合并，最右为个体/种群尺度与吸收/分配/消除。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let px-w = 1188
#let px-h = 662
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-ink = rgb("#111111")

#let tc(x, y, body, sz: 9pt, fill: c-ink, anchor: "center") = draw.content(P(x, y), anchor: anchor, text(size: sz, fill: fill, body))

// 黑色动物剪影近似（椭圆/多边形组合）
#let blob(cx, cy, rx, ry) = draw.circle(P(cx, cy), radius: (L(rx), L(ry)), fill: rgb("#111111"), stroke: none)
#let tri(a, b, c) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), close: true, fill: rgb("#111111"), stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 左上：微塑料照片框 ----------
  draw.rect(P(95, 28), P(355, 195), fill: rgb("#0b0b0b"), stroke: (paint: rgb("#555555"), thickness: 1pt))
  // 微塑料颗粒（浅棕圆球 + 细小纹理点）
  draw.circle(P(228, 128), radius: L(42), fill: rgb("#d9b27a"), stroke: (paint: rgb("#a67a45"), thickness: 1pt))
  for i in range(26) {
    let a = i * 137deg
    let rr = 6 + calc.rem(i * 7, 32)
    draw.circle(P(228 + rr * calc.cos(a), 128 + rr * calc.sin(a)), radius: L(1.8),
      fill: rgb("#b9884e"), stroke: none)
  }
  tc(222, 52, [微塑料], sz: 10pt, fill: white)
  draw.line(P(275, 172), P(330, 172), stroke: (paint: rgb("#c0392b"), thickness: 2.2pt))

  // ---------- 左侧：物理/化学特性韦恩图 ----------
  draw.circle(P(110, 315), radius: L(112), fill: rgb(150, 170, 215, 160), stroke: (paint: rgb("#4a5fa0"), thickness: 1.4pt))
  draw.circle(P(258, 315), radius: L(112), fill: rgb(70, 110, 180, 150), stroke: (paint: rgb("#274a8c"), thickness: 1.4pt))
  tc(70, 304, [身体的], sz: 10pt)
  tc(70, 336, [特性], sz: 10pt)
  tc(302, 304, [化学], sz: 10pt)
  tc(302, 336, [特性], sz: 10pt, fill: white)
  tc(210, 458, [聚合物添加剂], sz: 10pt)
  tc(210, 492, [吸附污染物], sz: 10pt)

  // 四个彩色小圆
  let mini = (
    (75, 540, rgb("#d9443f"), ([金属],)),
    (148, 540, rgb("#4f5f9c"), ([持久性], [有机污染物], [POPs])),
    (232, 540, rgb("#f2c84b"), ([药物], [有机物])),
    (310, 540, rgb("#7fb96a"), ([生物膜],)),
  )
  for (cx, cy, col, lines) in mini {
    draw.circle(P(cx, cy), radius: L(40), fill: col, stroke: none)
    for i in range(lines.len()) {
      tc(cx, cy + (i - (lines.len() - 1) / 2) * 15, lines.at(i), sz: 5.4pt)
    }
  }

  // ---------- 中间：食物链生物剪影 ----------
  // 浮游动物（桡足类）
  blob(520, 68, 16, 11)
  tri((532, 58), (556, 42), (544, 70))
  tri((532, 76), (556, 96), (542, 78))
  draw.line(P(504, 62), P(490, 50), stroke: (paint: rgb("#111111"), thickness: 1.8pt))
  draw.line(P(532, 68), P(560, 68), stroke: (paint: rgb("#111111"), thickness: 1.6pt))
  // 蟹
  blob(520, 150, 30, 20)
  for s in (-1, 1) {
    draw.line(P(520 + s * 26, 140), P(520 + s * 48, 122), stroke: (paint: rgb("#111111"), thickness: 3.2pt))
    draw.line(P(520 + s * 28, 150), P(520 + s * 52, 150), stroke: (paint: rgb("#111111"), thickness: 3.2pt))
    draw.line(P(520 + s * 26, 160), P(520 + s * 46, 178), stroke: (paint: rgb("#111111"), thickness: 3.2pt))
    draw.line(P(520 + s * 12, 170), P(520 + s * 20, 194), stroke: (paint: rgb("#111111"), thickness: 3.0pt))
  }
  // 鱼
  blob(520, 222, 34, 15)
  tri((552, 222), (590, 198), (590, 246))
  // 蓝色大箭头 摄入/转移
  draw.line(P(400, 292), P(632, 292), stroke: (paint: rgb("#3f6fb5"), thickness: 26pt))
  draw.line(P(630, 264), P(672, 292), P(630, 320), close: true, fill: rgb("#3f6fb5"), stroke: none)
  tc(526, 292, [摄入/转移], sz: 11pt, fill: white)
  // 海鸟
  blob(520, 412, 28, 13)
  tri((544, 412), (596, 384), (594, 416))
  tri((500, 412), (474, 426), (506, 420))
  // 海豹
  blob(520, 482, 42, 19)
  blob(560, 468, 15, 15)
  tri((556, 458), (574, 452), (568, 466))
  tri((478, 482), (456, 496), (488, 490))
  // 鲨鱼
  blob(520, 570, 42, 18)
  tri((548, 562), (586, 542), (582, 574))
  tri((500, 586), (472, 606), (512, 588))
  tri((526, 554), (540, 530), (546, 560))

  // ---------- 右侧：生物效应 / 生物累积 ----------
  draw.circle(P(790, 195), radius: L(172), fill: rgb(124, 184, 60, 225), stroke: (paint: rgb("#4c8a2a"), thickness: 1.4pt))
  draw.circle(P(790, 450), radius: L(172), fill: rgb(170, 190, 160, 190), stroke: (paint: rgb("#7d9270"), thickness: 1.4pt))
  tc(790, 175, [生物效应], sz: 10.5pt)
  tc(790, 320, [合并?], sz: 12pt, fill: white)
  tc(790, 475, [生物累积], sz: 10.5pt)

  // ---------- 最右侧：尺度与过程 ----------
  tc(1100, 180, [个人], sz: 10pt)
  tc(1100, 222, [人口], sz: 10pt)
  draw.line(P(1095, 250), P(1095, 400), stroke: (paint: rgb("#3f6fb5"), thickness: 2.6pt),
    mark: (start: "stealth", end: "stealth"))
  tc(1112, 420, [吸收], sz: 10pt)
  tc(1112, 452, [分配], sz: 10pt)
  tc(1112, 484, [消除], sz: 10pt)
})
