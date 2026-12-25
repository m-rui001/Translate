// 图 3.2：多孔电极颗粒内的裂纹/孔隙网络示意（无文字）
// 11 个浅蓝圆形颗粒被绘图区矩形裁剪，每个颗粒内部有随机取向的黑色弯曲裂纹网络。
// 原图 844 × 438 px（绘图区 x 42..728，y 45..393，四周为白边）
#set page(width: 11cm, height: 11 * 438 / 844 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 844
#let H = 438
#let CW = 11
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue-l = rgb("#bcd6ed")
#let c-blue-s = rgb("#6ea6ce")

// 绘图区矩形（圆与裂纹仅在此范围内可见）
#let x0 = 42
#let y0 = 45
#let x1 = 728
#let y1 = 393

// 颗粒列表（x, y, r；由原图逐圆量取，含越出绘图区被裁剪的圆）
#let circles = (
  (159, 52, 58), (683, 74, 58), (437, 108, 58), (286.5, 151.5, 85.5),
  (583.5, 179, 85.5), (128.5, 185.5, 65.5), (429, 267, 75),
  (721.5, 302.5, 85.5), (284.5, 313.5, 65.5), (122.5, 339.5, 85.5),
  (557.5, 398.5, 85.5),
)

// 确定性伪随机数（0..1）
#let _h(n) = calc.fract(calc.sin(n * 12.9898 + 78.233) * 43758.5453)

// 在圆内画一条带波动的黑色裂纹折线
#let _crack(cx, cy, r, j) = {
  let ang = (j * 61 + _h(cx * 0.3 + cy * 0.7 + j * 5) * 48) * 1deg
  let off = (_h(cx + cy * 2 + j * 13) - 0.5) * 0.52 * r
  let half = r * 0.70
  let phase = _h(cx * 2 + cy + j * 3) * 6.28
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  let pts = ()
  for k in range(5) {
    let t = -1 + k * 0.5
    let along = t * half * (0.85 + 0.15 * _h(cx + j * 7 + k))
    let perp = off + calc.sin((t + 1) * 3.9 + phase) * r * 0.11
    let px = cx + along * ca - perp * sa
    let py = cy + along * sa + perp * ca
    pts.push(P(px, py))
  }
  draw.line(..pts, stroke: 1.3pt + c-ink)
}

// 画一个颗粒及其内部裂纹网络
#let _grain(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: c-blue-l, stroke: 1.15pt + c-blue-s)
  for j in range(4) {
    _crack(cx, cy, r, j)
  }
  // 几条短分支
  for j in range(2) {
    let ang = _h(cx + j * 17 + cy) * 360 * 1deg
    let rad = 0.25 * r
    let bx = cx + calc.cos(ang) * rad
    let by = cy + calc.sin(ang) * rad
    let ln = 0.38 * r
    let dir = _h(cx * 3 + cy + j * 9) * 360 * 1deg
    let pts = (
      P(bx, by),
      P(bx + calc.cos(dir) * ln * 0.5 + 4, by + calc.sin(dir) * ln * 0.5),
      P(bx + calc.cos(dir + 15deg) * ln, by + calc.sin(dir + 15deg) * ln),
    )
    draw.line(..pts, stroke: 1.3pt + c-ink)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for (cx, cy, r) in circles {
    _grain(cx, cy, r)
  }

  // 用白色遮去绘图区外的部分（按原图裁剪）
  draw.rect(P(0, 0), P(x0, H), fill: white, stroke: none)
  draw.rect(P(x1, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(x0, 0), P(x1, y0), fill: white, stroke: none)
  draw.rect(P(x0, y1), P(x1, H), fill: white, stroke: none)
})
