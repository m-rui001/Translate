// 图 5.11：极限电流密度 j_lim 随 j_lim0/J_c 的变化（式 (5.22) 的解）：
// j_lim = j_lim0 / (1 + (1.6 j_lim0/J_c)^(1/4))^4，在半对数坐标下呈 S 形过渡。
// 原图 897 × 801 px
#set page(width: 10cm, height: 10 * 801 / 897 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, lang: "zh", region: "cn")
#set math.equation(numbering: none)
#show math.equation: set text(font: "Times New Roman")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 897
#let H = 801
#let CW = 10
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-lb = rgb("#bcd6ed")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 坐标框：x 为对数轴 10^-3 … 10^12，y 为 0 … 1 ============
  let x0 = 246.5
  let x1 = 804.5
  let y0 = 635.5
  let y1 = 51.5
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: 1.3pt + c-ink)

  // 横轴：6 个主刻度（每 3 个数量级）与 1 个数量级的次刻度
  for k in range(0, 16) {
    let x = x0 + (x1 - x0) * k / 15
    let len = if calc.rem(k, 3) == 0 { 14 } else { 7 }
    draw.line(P(x, y0), P(x, y0 - len), stroke: 1.0pt + c-ink)
  }
  // 纵轴：0.1 刻度，0.5 处标注
  for k in range(0, 11) {
    let y = y0 - (y0 - y1) * k / 10
    let len = if k == 0 or k == 5 or k == 10 { 14 } else { 7 }
    draw.line(P(x0, y), P(x0 + len, y), stroke: 1.0pt + c-ink)
  }

  // ============ S 形过渡曲线 ============
  let curve = ((248, 631), (290, 630), (330, 628), (370, 616), (410, 572), (450, 478),
    (490, 356), (530, 244), (570, 163), (610, 113), (650, 84), (690, 69),
    (730, 61), (770, 57), (803, 55))
  draw.line(..curve.map(((x, y)) => P(x, y)), stroke: 3.2pt + c-lb)

  // ============ 横轴刻度标签（10 的幂） ============
  for (k, e) in ((0, -3), (3, 0), (6, 3), (9, 6), (12, 9), (15, 12)) {
    let x = x0 + (x1 - x0) * k / 15
    draw.content(P(x, 683), text(size: 18pt)[$10^#e$], anchor: "center")
  }
  // 纵轴数字
  draw.content(P(220, 52), text(size: 20pt)[$1$], anchor: "center")
  draw.content(P(215, 632), text(size: 20pt)[$0$], anchor: "center")
  draw.content(P(190, 342), text(size: 18pt)[$0.5$], anchor: "center")
  // 纵轴标题：j_lim / j_lim0 分式
  draw.content(P(103, 320), text(size: 22pt)[$frac(j_"lim", j_"lim0")$], anchor: "center")
  // 横轴标题
  draw.content(P(520, 742), text(size: 22pt)[$J_c \/ j_"lim0"$], anchor: "center")
})
