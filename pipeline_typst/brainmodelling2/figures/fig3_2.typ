// 图 3.2  左：脑周围流体空间；右：仿真中考虑的各种界面
#set page(width: 13cm, height: 7.05cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let PXW = 863
#let PXH = 468
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 脑矢状轮廓（右向）
#let brain = ((-0.92, 0.05), (-0.82, -0.35), (-0.55, -0.62), (-0.12, -0.72), (0.35, -0.66),
  (0.72, -0.45), (0.93, -0.10), (0.88, 0.28), (0.62, 0.55), (0.30, 0.70),
  (0.02, 0.55), (-0.22, 0.66), (-0.55, 0.55), (-0.82, 0.32))
#let map-pts(cx, cy, w, h, pts, sc: 1.0, dx: 0.0, dy: 0.0) = {
  pts.map(p => P(cx + (p.at(0) * sc + dx) * w, cy + (p.at(1) * sc + dy) * h))
}
#let shape(cx, cy, w, h, pts, fill, stroke: none, sc: 1.0, dx: 0.0, dy: 0.0, thick: 0pt) = {
  draw.line(..map-pts(cx, cy, w, h, pts, sc: sc, dx: dx, dy: dy), close: true, fill: fill, stroke: stroke)
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 左：灰色脑表面（多脑回纹理）
  let cx = 200
  let cy = 220
  shape(cx, cy, 155, 155, brain, rgb(180, 180, 180), stroke: (paint: rgb(90, 90, 90), thickness: 0.9pt))
  for k in range(6) {
    let y = cy - 80 + k * 28
    let pk = calc.rem(k, 2)
    draw.line(P(cx - 100 + pk * 20, y), P(cx - 20, y - 16), P(cx + 55, y + 8), P(cx + 110 - pk * 18, y - 4),
      stroke: (paint: rgb(105, 105, 105), thickness: 0.8pt))
  }
  // 脑干/小脑下缘
  draw.line(P(cx - 30, cy + 100), P(cx - 18, cy + 160), P(cx + 28, cy + 162), P(cx + 18, cy + 108), close: true,
    fill: rgb(180, 180, 180), stroke: (paint: rgb(90, 90, 90), thickness: 0.8pt))

  // 右：矢状切片界面示意（不同颜色区域）
  let rx = 585
  let ry = 205
  // 外层（SAS 界面：浅灰）
  shape(rx, ry, 160, 150, brain, rgb(215, 215, 215), stroke: (paint: rgb(90, 90, 90), thickness: 0.9pt))
  // 浅桃色区域
  shape(rx, ry, 160, 150, brain, rgb(245, 205, 175), sc: 0.86)
  // 红色 CP/V 界面（小脑室区域）
  let v = ((-0.35, -0.12), (-0.12, -0.26), (0.12, -0.20), (0.26, 0.0), (0.12, 0.18), (-0.12, 0.20), (-0.32, 0.08))
  shape(rx, ry, 160, 150, v, rgb(220, 70, 60), sc: 1.0)
  // 蓝色 PS 界面（矢状窦出口附近）
  let ps = ((0.30, -0.62), (0.48, -0.66), (0.58, -0.50), (0.42, -0.42))
  shape(rx, ry, 160, 150, ps, rgb(100, 170, 230), sc: 1.0)
  // 青色界面条带
  draw.line(P(rx - 120, ry + 95), P(rx - 90, ry + 145), P(rx - 30, ry + 150), P(rx - 42, ry + 110), close: true,
    fill: rgb(110, 215, 220), stroke: (paint: rgb(60, 130, 140), thickness: 0.7pt))

  // 图例
  content(P(480, 342), anchor: "north-west", text(size: fs(27))[interfaces])
  let leg = (("No-slip", rgb(215, 215, 215)), ("No-slip", rgb(245, 205, 175)),
             ("No-slip", rgb(110, 215, 220)), ("CP/V", rgb(220, 70, 60)), ("PS", rgb(100, 170, 230)))
  for (i, (s, c)) in leg.enumerate() {
    let col = calc.rem(i, 3)
    let row = calc.quo(i, 3)
    let lx = 480 + col * 125
    let ly = 375 + row * 34
    rect(P(lx, ly), P(lx + 26, ly + 20), fill: c, stroke: (paint: rgb(90, 90, 90), thickness: 0.5pt))
    content(P(lx + 32, ly + 10), anchor: "west", text(size: fs(22))[#s])
  }
})
