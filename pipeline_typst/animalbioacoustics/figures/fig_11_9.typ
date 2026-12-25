// 图 11.9 生物震动通讯：发送者（蜘蛛）经基质发出表面波，兼有空气声与表面波成分；同种受意与无意接收者
#set page(width: 14cm, height: 5.64cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1140
#let H = 459
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let green = rgb("#7ab82a")
#let red = rgb("#d02020")
#let blue = rgb("#2a4fa8")

// 蜘蛛（俯视）
#let spider(cx, cy, s: 1.0) = {
  // 身体：腹部 + 头胸部
  let body = ()
  for i in range(0, 24) {
    let a = i * 15deg
    body.push(P(cx + calc.cos(a) * 56 * s, cy + calc.sin(a) * 34 * s))
  }
  draw.line(..body, close: true, fill: green, stroke: 0.8pt + rgb("#4a7a18"))
  draw.circle(P(cx + 22 * s, cy - 4 * s), radius: 26 * s * u, fill: green, stroke: 0.8pt + rgb("#4a7a18"))
  // 8 条腿
  let legs = (
    (18, -24, 44, -70, 84, -48), (34, -20, 74, -60, 104, -30),
    (40, 0, 86, -12, 112, 18), (36, 18, 78, 30, 104, 54),
    (-8, -30, 18, -78, 58, -64), (-24, -26, 0, -66, 30, -52),
    (-32, 10, -60, 30, -92, 20), (-22, 26, -40, 62, -58, 52),
  )
  for (x0, y0, x1, y1, x2, y2) in legs {
    draw.line(..(P(cx + x0 * s, cy + y0 * s), P(cx + x1 * s, cy + y1 * s), P(cx + x2 * s, cy + y2 * s)), stroke: 3.2 * s * 1pt + green)
  }
  // 眼
  draw.circle(P(cx + 40 * s, cy - 8 * s), radius: 2.2 * s * u, fill: luma(30), stroke: none)
}

// 小型绿色昆虫（卵形）
#let bug(cx, cy, s: 1.0) = {
  let b = ()
  for i in range(0, 20) {
    let a = i * 18deg
    b.push(P(cx + calc.cos(a) * 44 * s, cy + calc.sin(a) * 24 * s))
  }
  draw.line(..b, close: true, fill: green, stroke: 0.8pt + rgb("#4a7a18"))
  draw.line(P(cx - 30 * s, cy + 16 * s), P(cx - 44 * s, cy + 38 * s), stroke: 2pt + green)
  draw.line(P(cx - 12 * s, cy + 22 * s), P(cx - 20 * s, cy + 44 * s), stroke: 1.5pt + green)
}

// 飞蛾（展开双翅）
#let moth(cx, cy, s: 1.0) = {
  // 左翅
  draw.line(..(P(cx, cy), P(cx - 70 * s, cy - 58 * s), P(cx - 44 * s, cy - 10 * s), P(cx - 58 * s, cy + 16 * s), P(cx, cy + 8 * s)), close: true, fill: green, stroke: 0.7pt + rgb("#4a7a18"))
  // 右翅
  draw.line(..(P(cx, cy), P(cx + 58 * s, cy - 66 * s), P(cx + 36 * s, cy - 16 * s), P(cx + 46 * s, cy + 10 * s), P(cx, cy + 8 * s)), close: true, fill: green, stroke: 0.7pt + rgb("#4a7a18"))
  // 身体
  draw.line(P(cx, cy - 30 * s), P(cx - 4 * s, cy + 34 * s), stroke: 10 * s * 1pt + green)
  // 触角
  draw.line(P(cx + 2 * s, cy - 32 * s), P(cx + 22 * s, cy - 62 * s), stroke: 1.8pt + green)
  draw.line(P(cx - 4 * s, cy - 32 * s), P(cx - 26 * s, cy - 58 * s), stroke: 1.8pt + green)
  // 腿
  for k in range(0, 3) {
    draw.line(P(cx - 4 * s, cy - 6 * s + k * 12 * s), P(cx - 30 * s, cy + 18 * s + k * 10 * s), stroke: 1.6pt + green)
    draw.line(P(cx + 2 * s, cy - 6 * s + k * 12 * s), P(cx + 26 * s, cy + 20 * s + k * 10 * s), stroke: 1.6pt + green)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 同心点线圆弧（空气声成分）
  let cx = 470
  let cy = 360
  for r in (156, 232, 308, 384, 460) {
    let pts = ()
    for i in range(0, 121) {
      let a = (180 + i * 1.5) * 1deg
      let x = cx + calc.cos(a) * r
      let y = cy - calc.sin(a) * r
      if y > 40 { pts.push(P(x, y)) }
    }
    draw.line(..pts, stroke: (paint: luma(105), thickness: 1.0pt, dash: (2.4pt, 2.4pt)))
  }
  // 红色表面波线（左侧平线 + 右段起伏波）
  let pts = ()
  for i in range(0, 320) {
    let x = i * 1.0
    pts.push(P(x, 360 + 5 * calc.sin(x / 16) + 2 * calc.sin(x / 6)))
  }
  draw.line(..pts, stroke: 1.8pt + red)
  // 右半段波（较高能级）
  let pts2 = ()
  for i in range(0, 240) {
    let x = 640 + i * 2
    pts2.push(P(x, 342 + 8 * calc.sin(x / 20) + 3 * calc.sin(x / 8)))
  }
  draw.line(..pts2, stroke: 1.8pt + red)
  // 发送者蜘蛛
  spider(470, 330, s: 1.03)
  draw.content(P(500, 404), anchor: "center", text(size: 10pt, fill: ink)[发送者])
  // 左下：无意震动接收者（小虫）
  bug(160, 314, s: 0.9)
  draw.content(P(120, 404), anchor: "center", text(size: 9.5pt, fill: ink)[非预期])
  draw.content(P(120, 424), anchor: "center", text(size: 9.5pt, fill: ink)[振动接收器])
  // 上方：无意声接收者（飞蛾）
  moth(590, 78, s: 1.0)
  draw.content(P(690, 28), anchor: "west", text(size: 9.5pt, fill: ink)[非预期])
  draw.content(P(690, 48), anchor: "west", text(size: 9.5pt, fill: ink)[声接收器])
  // 右侧：有意震动接收者（蜘蛛）
  spider(760, 236, s: 1.0)
  draw.content(P(810, 118), anchor: "center", text(size: 9.5pt, fill: ink)[预期])
  draw.content(P(810, 138), anchor: "center", text(size: 9.5pt, fill: ink)[振动接收器])
  // 蓝色弧形说明
  draw.content(P(320, 128), anchor: "center", text(size: 10pt, fill: blue, rotate(-32deg, reflow: true)[信号的空气传播分量]))
  // 红色说明
  draw.content(P(850, 294), anchor: "west", text(size: 9pt, fill: red)[基底传播信号])
  draw.content(P(850, 324), anchor: "west", text(size: 9pt, fill: red)[由空气传播分量诱发])
  draw.content(P(790, 388), anchor: "west", text(size: 9pt, fill: red)[信号的基底传播分量])
  // 右下角来源
  draw.content(P(1132, 438), anchor: "east", text(size: 9pt, fill: luma(80))[Current Biology])
})
