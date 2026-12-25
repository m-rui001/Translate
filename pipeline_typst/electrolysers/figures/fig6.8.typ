// 图 6.8：球形/圆柱形气泡与壁面的几何关系（高度 h、半径 R、接触区半径 r、润湿角 ϑ）
// 浅蓝色圆为气泡轮廓；底部水平线为壁面；原图 588 × 507 px
#set page(width: 11cm, height: 11 * 507 / 588 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 21pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 588
#let H = 507
#let CW = 11
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-fill = rgb("#bcd6ed")

// 粗线条与实心三角箭头（原图为较粗的实心箭头）
#let _arrow(a, b, thickness: 1.5pt, scale: 1.4) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 气泡主体（略呈竖椭圆）
  draw.circle(P(256.5, 249), radius: (217 * u, 225 * u), fill: c-fill, stroke: none)
  // 壁面以下为白色（气泡被壁面截断）
  draw.rect(P(0, 438), P(W, H), fill: white, stroke: none)

  // 壁面水平线
  draw.line(P(0, 438.5), P(548, 438.5), stroke: 1.5pt + c-ink)

  // 高度 h：自圆顶至壁面的竖直双向箭头
  draw.line(P(256.5, 430), P(256.5, 34), stroke: 1.5pt + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: 1.4),
           end: (symbol: "stealth", fill: c-ink, scale: 1.4)))

  // 水平半径 R：穿过球心的水平线并标注 R
  draw.line(P(40, 231), P(473, 231), stroke: 1.5pt + c-ink)

  // 由圆心指向接触点的半径 R
  draw.line(P(256.5, 231), P(344, 434), stroke: 1.5pt + c-ink)

  // 接触点处的切线（延伸至右上方）
  draw.line(P(336, 441), P(552, 349), stroke: 1.5pt + c-ink)

  // 接触点直角标记：沿 R 方向与切线方向各取一小段
  // 接触点 T = (344, 434)，R 方向单位向量（指向圆心）与切线方向的直角小方块
  let tx = 344
  let ty = 434
  let d = 15
  // 沿切线（指向右上）与沿半径（指向左上/圆心）的单位向量
  let ux1 = 0.925
  let uy1 = -0.381
  let ux2 = -0.404
  let uy2 = -0.915
  let q1 = P(tx + ux1 * d, ty + uy1 * d)
  let q2 = P(tx + (ux1 + ux2) * d, ty + (uy1 + uy2) * d)
  let q3 = P(tx + ux2 * d, ty + uy2 * d)
  draw.line(q1, q2, q3, stroke: 1.2pt + c-ink)

  // 接触区半径 r：壁面上自圆心正下方至接触点的双向箭头
  draw.line(P(256, 438.5), P(343, 438.5), stroke: 1.5pt + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: 1.3),
           end: (symbol: "stealth", fill: c-ink, scale: 1.3)))

  // 文字标注（斜体变量）
  draw.content(P(207, 140), text(size: 22pt, style: "italic")[h], anchor: "center")
  draw.content(P(352, 207), text(size: 22pt, style: "italic")[R], anchor: "center")
  draw.content(P(330, 350), text(size: 22pt, style: "italic")[R], anchor: "center")
  draw.content(P(279, 382), text(size: 22pt)[$theta.alt$], anchor: "center")
  draw.content(P(462, 407), text(size: 22pt)[$theta.alt$], anchor: "center")
  draw.content(P(283, 466), text(size: 22pt, style: "italic")[r], anchor: "center")
})
