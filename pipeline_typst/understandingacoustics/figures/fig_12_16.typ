// 图 12.16 偶极子指向性：左为 r = 0.04|cosθ| 极坐标图，右为三维双球（8 字形）指向性曲面示意
#set page(width: 14cm, height: 11.36cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1118
#let H = 907
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)

// 渐变球体（水平蓝–白–橙渐变 + 经纬网格）
#let ball(cx, cy, r, ry: 0) = {
  let n = 22
  for k in range(n) {
    let t = k / (n - 1)
    let col = rgb(int(calc.round(70 + 180*t)), int(calc.round(90 + 80*t)), int(calc.round(190 + -80*t)))
    let dx = -r + 2 * r * t
    let hh = calc.sqrt(calc.max(0, r * r - dx * dx))
    let wq = 2 * r / n
    draw.line(P(cx + dx - wq / 2, cy), P(cx + dx + wq / 2, cy), stroke: (2 * hh) * u * 1cm + col)
  }
  // 轮廓与经纬线
  draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: 0.9pt + ink)
  for k in range(1, 8) {
    let dx = -r + 2 * r * k / 8
    let hh = calc.sqrt(calc.max(0, r * r - dx * dx))
    draw.line(P(cx + dx, cy - hh), P(cx + dx, cy + hh), stroke: 0.55pt + ink)
  }
  for k in range(1, 5) {
    let dy = -r + 2 * r * k / 5
    let hw = calc.sqrt(calc.max(0, r * r - dy * dy))
    draw.line(P(cx - hw, cy + dy), P(cx + hw, cy + dy), stroke: 0.55pt + ink)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：极坐标图 =====
  let cx = 226
  let cy = 445
  let sc = 9250 // 1 单位 → 像素
  draw.line(P(15, cy), P(445, cy), stroke: 0.9pt + ink)
  draw.line(P(cx, 10), P(cx, 895), stroke: 0.9pt + ink)
  // 刻度与标签
  for v in (-0.02, -0.01, 0, 0.01, 0.02) {
    draw.line(P(cx + v * sc, cy), P(cx + v * sc, cy - 8), stroke: 0.7pt + ink)
    if v != 0 { draw.content(P(cx + v * sc, cy + 22), anchor: "center", text(size: 9.5pt)[#v]) }
  }
  for v in (-0.04, -0.02, 0.02, 0.04) {
    draw.line(P(cx, cy - v * sc), P(cx + 8, cy - v * sc), stroke: 0.7pt + ink)
    draw.content(P(cx + 30, cy - v * sc), anchor: "center", text(size: 9.5pt)[#v])
  }
  // r = 0.04|cosθ|：上下两个相切圆
  draw.circle(P(cx, cy - 0.02 * sc), radius: 0.02 * sc * u, stroke: 1pt + ink)
  draw.circle(P(cx, cy + 0.02 * sc), radius: 0.02 * sc * u, stroke: 1pt + ink)
  // ===== 右：三维 8 字形曲面 =====
  // 立方体边框
  draw.line(..(P(625, 60), P(1090, 45), P(1090, 870), P(625, 885), P(625, 60)), stroke: 0.8pt + ink)
  draw.line(..(P(625, 60), P(660, 115), P(1040, 105)), stroke: 0.6pt + luma(100))
  draw.line(..(P(1040, 105), P(1040, 830), P(1090, 870)), stroke: 0.6pt + luma(100))
  draw.line(..(P(660, 115), P(660, 820), P(625, 885)), stroke: 0.6pt + luma(100))
  // 顶部/左侧/底部刻度
  for (v, x) in ((-0.02, 700), (0.00, 850), (0.02, 1000)) {
    draw.content(P(x, 34), anchor: "center", text(size: 9pt)[#v])
  }
  for (v, y) in ((0.05, 82), (0.00, 450), (-0.05, 860)) {
    draw.content(P(605, y), anchor: "east", text(size: 9pt)[#v])
  }
  draw.content(P(1010, 830), anchor: "center", text(size: 9pt)[0.00])
  draw.content(P(1065, 878), anchor: "center", text(size: 9pt)[0.05])
  // 上下两个相切球
  ball(845, 285, 188)
  ball(845, 590, 172)
})
