// ============================================================
// 图 49-9：模糊平面与 Poisson 圆盘采样（849×502 像素）
// 平面上的 X0 与旋转的模糊椭圆（8 个红色采样点），
// 法向/切向/双反射方向与 d_GGX；X 为另一表面点。
// ============================================================
#set page(width: 849pt, height: 502pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 16pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gd = rgb(130, 200, 40)
#let red = rgb(200, 30, 50)

// 旋转椭圆采样点
#let ell-pts(cx, cy, rx, ry, ang, n: 36) = {
  let out = ()
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    let x = rx * calc.cos(a); let y = ry * calc.sin(a)
    out.push(P(cx + x * calc.cos(ang) - y * calc.sin(ang), cy + x * calc.sin(ang) + y * calc.cos(ang)))
  }
  out
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 502), fill: white, stroke: none)
  // 平面（平行四边形）
  draw.line(..(P(55, 375), P(235, 245), P(620, 222), P(760, 335)), close: true,
    fill: rgb(235, 235, 235).transparentize(40%), stroke: 1.4pt + black)
  // 模糊平面椭圆
  let ep = ell-pts(390, 305, 40, 110, -0.12)
  draw.line(..ep, close: true, fill: rgb(210, 235, 170).transparentize(80%), stroke: 2pt + gd)
  // 红色 Poisson 采样点（8 个）
  for (dx, dy) in ((-10, -55), (18, -35), (-22, -12), (8, 10), (-14, 38),
    (22, 42), (26, 72), (-8, 86)) {
    draw.circle(P(390 + dx, 305 + dy), radius: 5, fill: red, stroke: none)
  }
  // 平面点 X0
  draw.circle(P(390, 305), radius: 4, fill: black, stroke: none)
  draw.content(P(352, 325), anchor: "east", text(size: 17pt)[$X_0$])
  // n0 法向
  draw.line(P(390, 305), P(390, 150), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.65, fill: black))
  draw.content(P(372, 152), anchor: "east", text(size: 17pt)[$n_0$])
  // b 与 t
  draw.line(P(390, 305), P(422, 118), stroke: 1.8pt + gd, mark: (end: "stealth", scale: 0.65, fill: gd))
  draw.content(P(418, 112), anchor: "west", text(size: 17pt, fill: gd)[b])
  draw.line(P(390, 305), P(466, 330), stroke: 1.8pt + gd, mark: (end: "stealth", scale: 0.65, fill: gd))
  draw.content(P(468, 342), anchor: "west", text(size: 17pt, fill: gd)[t])
  // d_GGX 与反射方向
  draw.line(P(390, 305), P(562, 146), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.65, fill: black))
  draw.content(P(570, 148), anchor: "west", text(size: 17pt)[$d_("GGX")$])
  draw.line(P(390, 305), P(100, 290), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.65, fill: black))
  draw.content(P(40, 270), anchor: "west", text(size: 17pt)[反射 $d_("GGX")$])
  // 点 X 与法向 n
  draw.circle(P(562, 242), radius: 4, fill: black, stroke: none)
  draw.content(P(548, 262), anchor: "east", text(size: 17pt)[$X$])
  draw.line(P(562, 242), P(618, 178), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.65, fill: black))
  draw.content(P(622, 178), anchor: "west", text(size: 17pt)[n])
  // X0–X 连线与延伸虚线
  draw.line(P(390, 305), P(562, 242), stroke: 1.2pt + black)
  draw.line(P(562, 242), P(115, 205), stroke: (paint: black, thickness: 1.2pt, dash: (6pt, 5pt)))
  // 标注引线
  draw.line(P(455, 228), P(510, 110), stroke: 0.9pt + rgb(120, 120, 120))
  // 标题
  draw.content(P(545, 30), anchor: "west", text(size: 17pt)[模糊平面，采用])
  draw.content(P(545, 54), anchor: "west", text(size: 17pt)[泊松盘分布])
  draw.content(P(545, 78), anchor: "west", text(size: 17pt)[（8 个样本）])
  // 底部绿色分隔线
  draw.line(P(16, 480), P(832, 480), stroke: 5pt + rgb(0, 71, 49))
})
