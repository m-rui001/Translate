// ============================================================
// 图 43-3：体积云中的透射率估计与距离采样（1042×322 像素）
// 天空/云渲染用矢量色块示意近似；视线穿过云体，两处绿色采样点
// 向太阳发出透射率估计虚线；下方为 Distance Samples 标注。
// ============================================================
#set page(width: 1042pt, height: 322pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(120, 190, 40)
#let sky0 = rgb(170, 200, 235)
#let sky1 = rgb(225, 235, 248)

// 云朵：多层半透明圆/椭圆近似
#let cloud(cx, cy) = {
  let puff(x, y, r, c, op) = {
    draw.circle(P(x, y), radius: r, fill: c.transparentize(op), stroke: none)
  }
  for (x, y, r, c, op) in (
    (430, 185, 32, rgb(170, 170, 180), 20%), (455, 160, 36, rgb(185, 185, 195), 20%),
    (485, 135, 38, rgb(195, 195, 205), 25%), (520, 115, 36, rgb(205, 205, 215), 25%),
    (555, 118, 34, rgb(200, 200, 210), 25%), (590, 130, 32, rgb(190, 190, 200), 25%),
    (620, 150, 34, rgb(180, 180, 190), 25%), (640, 180, 30, rgb(170, 170, 180), 25%),
  ) { puff(x, y, r, c, op) }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1042, 322), fill: white, stroke: none)
  // 天空背景（上蓝下白渐变）
  for i in range(12) {
    let t = i / 11
    let c = rgb(int(170 + 76 * t), int(200 + 46 * t), int(235 + 12 * t))
    draw.rect(P(160, 36 + i * 19.5), P(980, 36 + (i + 1) * 19.6), fill: c, stroke: none)
  }
  cloud(520, 150)
  // 太阳与光芒
  let sx = 730
  let sy = 62
  draw.circle(P(sx, sy), radius: 17, fill: rgb(245, 155, 30), stroke: none)
  for i in range(12) {
    let a = 2 * calc.pi * i / 12
    draw.line(P(sx + 22 * calc.cos(a), sy + 22 * calc.sin(a)), P(sx + 33 * calc.cos(a), sy + 33 * calc.sin(a)),
      stroke: 2pt + rgb(245, 155, 30))
  }
  // 视线（眼睛图标 → 采样点 → 出射箭头）
  draw.line(..(P(283, 160), P(312, 155), P(302, 170)), close: true, fill: white, stroke: 1.2pt + black)
  draw.line(P(300, 160), P(510, 180), stroke: 1.8pt + black)
  draw.line(P(510, 180), P(585, 180), stroke: 1.8pt + black)
  draw.line(P(585, 180), P(695, 244), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  // 绿色采样点
  draw.circle(P(510, 180), radius: 4.5, fill: green, stroke: none)
  draw.circle(P(585, 180), radius: 4.5, fill: green, stroke: none)
  // 指向太阳的透射率估计虚线
  for (px, py) in ((510, 180), (585, 180)) {
    draw.line(P(px, py), P(sx - 8, sy + 22), stroke: (paint: green, thickness: 1.3pt, dash: (6pt, 4pt)))
  }
  // 标签
  draw.content(P(650, 155), anchor: "west", text(size: 13pt)[透射率估计])
  draw.content(P(476, 232), anchor: "west", text(size: 13pt)[距离样本])
  // 底部绿色分隔线
  draw.line(P(160, 301), P(980, 301), stroke: 5pt + rgb(0, 71, 49))
})
