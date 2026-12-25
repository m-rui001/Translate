// 图 4.32  磁极中平面上的 Bz 分布云图（T/m），叠加线圈截面与粒子轨道
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 10.80cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 4.5pt)
#let W = 213
#let H = 192
#let u = 12 / W
#let yellow = rgb("#f0d020")
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 原图尺寸 1013x530 → 在 213x192 画布中居中绘制绘图区
  let X(c) = 14 + (c - 150) / 350 * 152
  let Y(v) = 104 - v / 350 * 152
  // 色带背景：以几层色块近似云图（蓝—红—橙—黄渐变）
  draw.rect(P(X(150), Y(150)), P(X(510), Y(-150)), fill: rgb("#3a2a8a"), stroke: none)
  // 上部橙红条带
  for k in range(8) {
    let x0 = X(180 + k * 40)
    let x1 = X(220 + k * 40)
    let col = if k > 5 { rgb("#d07020") } else if k > 3 { rgb("#e0a020") } else { rgb("#c84a20") }
    draw.rect(P(x0, Y(120)), P(x1, Y(40)), fill: col, stroke: none)
  }
  // 中间偏下另一条橙色带
  for k in range(7) {
    draw.rect(P(X(200 + k * 40), Y(20)), P(X(240 + k * 40), Y(-50)), fill: rgb("#d87820"), stroke: none)
  }
  // 底部深蓝带与左端紫蓝
  draw.rect(P(X(150), Y(-90)), P(X(510), Y(-150)), fill: rgb("#3a2a8a"), stroke: none)
  // 绘图框与坐标刻度
  draw.rect(P(X(150), Y(150)), P(X(510), Y(-150)), stroke: 0.5pt, fill: none)
  for k in range(5) {
    let x = X(150 + k * 90)
    draw.line(P(x, Y(-150)), P(x, Y(-158)), stroke: 0.4pt)
    draw.content(P(x, Y(-175)), anchor: "center", text(4pt)[#(150 + k * 90)])
  }
  for k in range(5) {
    let y = Y(-150 + k * 75)
    draw.line(P(X(150), y), P(X(142), y), stroke: 0.4pt)
    draw.content(P(X(128), y), anchor: "center", text(4pt)[#(-150 + k * 75)])
  }
  draw.content(P(X(330), Y(-200)), anchor: "center", text(4.5pt)[$X$ (cm)])
  draw.content(P(X(50), Y(0)), anchor: "center", text(4.5pt, rotate(-90deg)[$Y$ (cm)]))
  // 线圈截面（黑色小方块/虚线矩形）
  draw.rect(P(X(200), Y(60)), P(X(240), Y(20)), stroke: (paint: black, thickness: 0.6pt), fill: white)
  draw.rect(P(X(360), Y(40)), P(X(400), Y(0)), stroke: (paint: black, thickness: 0.6pt), fill: white)
  draw.rect(P(X(430), Y(80)), P(X(470), Y(40)), stroke: (paint: black, thickness: 0.6pt), fill: white)
  // 粒子轨道（白色/蓝色蛇形线）
  let snake = ()
  for k in range(81) {
    let t = k / 80
    let c = 180 + t * 310
    let v = 30 * calc.sin(t * 6 * calc.pi) + 20
    snake.push(P(X(c), Y(v)))
  }
  draw.line(..snake, stroke: (paint: white, thickness: 0.8pt))
  // 标记点与文字
  draw.circle(P(X(330), Y(60)), radius: 1.2 * u, fill: yellow, stroke: none)
  draw.content(P(X(340), Y(70)), anchor: "west", text(4.5pt)[P])
  draw.content(P(X(250), Y(110)), anchor: "center", text(4pt)[闭合轨道 - Zgoubi 3D Magnetic ...])
  // 色标
  draw.rect(P(184, 30), P(196, 122), stroke: 0.4pt, fill: none)
  for k in range(8) {
    let col = (rgb("#3a2a8a"), rgb("#5a2a9a"), rgb("#8a2a98"), rgb("#b02a90"), rgb("#d04070"), rgb("#e07040"), rgb("#e8a020"), rgb("#f0d020")).at(k)
    draw.rect(P(184, 30 + k * 11.5), P(194, 41.5 + k * 11.5), fill: col, stroke: none)
  }
  draw.content(P(198, 30), anchor: "west", text(4pt)[25])
  draw.content(P(198, 122), anchor: "west", text(4pt)[5])
})
