// 图 4.5：端电压 V_cell 随反应区位置 x_d 的变化。
// 端电压 V_cell = V_eq − ΔV − j x_d/κ_d 在放电初期缓慢下降，当反应区接近电极末端 L 时
// 急剧下降到截止电压 V_d 以下。原图 796 × 537 px
#set page(width: 11cm, height: 11 * 537 / 796 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 20pt, lang: "zh", region: "cn")
#set math.equation(numbering: none)
#show math.equation: set text(font: "Times New Roman")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 796
#let H = 537
#let CW = 11
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-lblue = rgb("#bcd6ed")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 坐标轴（带实心箭头） ============
  // 纵轴：自原点向上
  draw.line(P(114.5, 453.5), P(114.5, 72), stroke: 1.6pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.75)))
  // 横轴：自原点向右
  draw.line(P(114.5, 453.5), P(720, 453.5), stroke: 1.6pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.75)))

  // ============ 截止电压参考线与 x_d 位置虚线 ============
  // 水平虚线：V_d
  draw.line(P(128, 225.5), P(621, 225.5), stroke: (paint: c-ink, thickness: 1.0pt, dash: (5pt, 4pt)))
  // 竖直虚线：x_d（反应区到达末端的位置）
  draw.line(P(625.5, 232), P(625.5, 452), stroke: (paint: c-ink, thickness: 1.0pt, dash: (5pt, 4pt)))

  // ============ 端电压曲线（浅蓝粗线）：缓慢下降后陡降 ============
  let vcurve = ((118, 120), (140, 123), (160, 126.5), (180, 130), (200, 133.5),
    (220, 137), (240, 140.5), (260, 144), (280, 147.5), (300, 151),
    (320, 154.5), (340, 158), (360, 162), (380, 165.5), (400, 169),
    (420, 173), (440, 176.5), (460, 180.5), (480, 184), (500, 188),
    (520, 192), (540, 196), (560, 200), (580, 205.5), (600, 213),
    (615, 222), (625, 228), (630, 233), (635, 238.5), (640, 245),
    (645, 252.5), (650, 263), (655, 277.5), (660, 298), (664, 320),
    (668, 348), (670, 364), (672, 384), (674, 402), (676, 414),
    (678, 424), (680, 436), (682, 448))
  draw.line(..vcurve.map(((x, y)) => P(x, y)), stroke: 2.8pt + c-lblue)

  // ============ 文字与公式 ============
  draw.content(P(412, 63), text(size: 21pt)[$upright("V")_"cell" = upright("V")_"eq" - Delta V - j x_d \/ kappa_d$], anchor: "center")
  draw.content(P(67, 224), text(size: 20pt)[$upright("V")_d$], anchor: "center")
  draw.content(P(732, 423), text(size: 20pt)[$x_d$], anchor: "center")
  draw.content(P(105, 484), text(size: 20pt)[$0$], anchor: "center")
  draw.content(P(682, 484), text(size: 20pt)[$L$], anchor: "center")
})
