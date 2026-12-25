// ============================================================
// 图 26-4：光源网格、太阳与遮挡折线（849×409 像素）
// 倾斜的 3×3 蓝色 Light 网格位于左下，黄色光线指向右上太阳，
// 右侧有一条红色折线表示遮挡几何。
// ============================================================
#set page(width: 849pt, height: 409pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 10pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(60, 150, 205)
#let yellow = rgb(240, 215, 60)
#let red = rgb(200, 40, 40)

// 太阳：黄色圆 + 12 条射线
#let sun(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r, fill: yellow, stroke: 1.4pt + rgb(200, 170, 20))
  for k in range(12) {
    let a = k * 30deg
    draw.line(P(cx + calc.cos(a) * (r + 8), cy + calc.sin(a) * (r + 8)), P(cx + calc.cos(a) * (r + 26), cy + calc.sin(a) * (r + 26)), stroke: 2.4pt + yellow)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 409), fill: white, stroke: none)

  // 倾斜的 3×3 网格（斜切 + 旋转，用矩阵变换近似）
  let gx = 300; let gy = 185; let cs = 44
  // 行方向 (cos,-sin) 与列方向 (sin,cos)
  let ax = (0.94, -0.34)
  let ay = (0.42, 0.91)
  for r in range(3) {
    for c in range(3) {
      let px = gx + c * cs * ax.at(0) + r * cs * ay.at(0)
      let py = gy + c * cs * ax.at(1) + r * cs * ay.at(1)
      let p0 = P(px, py)
      let p1 = P(px + cs * 0.94 * ax.at(0), py + cs * 0.94 * ax.at(1))
      let p2 = P(px + cs * 0.94 * ax.at(0) + cs * 0.96 * ay.at(0), py + cs * 0.94 * ax.at(1) + cs * 0.96 * ay.at(1))
      let p3 = P(px + cs * 0.96 * ay.at(0), py + cs * 0.96 * ay.at(1))
      draw.line(..(p0, p1, p2, p3), close: true, fill: blue, stroke: 1pt + white)
      draw.content(P(px + cs * 0.5 * (ax.at(0) + ay.at(0)) * 0.9, py + cs * 0.5 * (ax.at(1) + ay.at(1)) * 0.9), anchor: "center", text(size: 9pt, fill: white)[Light])
    }
  }

  // 太阳
  sun(632, 78, 24)
  // 从网格到太阳的黄色光线
  for (sx, sy) in ((420, 210), (445, 240), (470, 200), (410, 255)) {
    draw.line(P(sx, sy), P(598, 102), stroke: 1.4pt + yellow)
  }
  // 红色折线（遮挡体边界）
  draw.line(P(472, 322), P(500, 286), P(492, 228), P(550, 180), P(600, 140), P(560, 72), P(520, 84), stroke: 2pt + red)

  draw.line(P(14, 390), P(836, 390), stroke: 4pt + rgb(0, 71, 49))
})
