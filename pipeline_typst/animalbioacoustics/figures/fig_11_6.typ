// 图 11.6 昆虫在表面产生的三条传播通道：空气声、表面波与固体（压缩）波（环绕发送者的同心点线圆）
#set page(width: 12cm, height: 6.99cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1140
#let H = 664
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let green = rgb("#7ab82a")
#let red = rgb("#d02020")
#let blue = rgb("#2a4fa8")

// 绿色昆虫剪影（俯视，带腿）
#let insect(cx, cy, s: 1.0, rot: 0deg) = {
  // 身体
  let body = ()
  for i in range(0, 20) {
    let a = i * 18deg
    body.push(P(cx + calc.cos(a) * 68 * s, cy + calc.sin(a) * 38 * s))
  }
  draw.line(..body, close: true, fill: green, stroke: 0.9pt + rgb("#4a7a18"))
  // 左/右腿
  for (dx, dy, lx, ly) in ((-50, -18, -70, -48), (-20, -26, -34, -58), (14, -26, 12, -60), (46, -18, 60, -46), (-50, 20, -72, 46), (-18, 26, -30, 56), (16, 26, 18, 58), (46, 20, 58, 44)) {
    draw.line(P(cx + dx * s, cy + dy * s), P(cx + lx * s, cy + ly * s), stroke: 2.4 * s * 1pt + green)
  }
  // 触角
  draw.line(P(cx + 60 * s, cy - 6 * s), P(cx + 84 * s, cy - 22 * s), stroke: 1.4pt + green)
  draw.line(P(cx + 60 * s, cy + 4 * s), P(cx + 86 * s, cy + 14 * s), stroke: 1.4pt + green)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 同心点线圆（以发送者中心为圆心）
  let cx = 470
  let cy = 230
  for r in (150, 230, 310, 390, 470) {
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: (paint: luma(110), thickness: 0.9pt, dash: (2.2pt, 2.2pt)))
  }
  // 红色表面波（贯穿全宽）
  let pts = ()
  for i in range(0, 571) {
    let x = i * 2
    pts.push(P(x, 300 + 6 * calc.sin(x / 22) + 2 * calc.sin(x / 7)))
  }
  draw.line(..pts, stroke: 1.8pt + red)
  // 发送者昆虫
  insect(cx, 238, s: 1.0)
  draw.content(P(cx + 6, 242), anchor: "center", text(size: 10pt, fill: ink)[发送者])
  // 弧线文字（沿圆环）
  draw.content(P(300, 145), anchor: "center", text(size: 9.5pt, fill: blue, rotate(-52deg, reflow: true)[信号的空气传播分量]))
  draw.content(P(250, 365), anchor: "center", text(size: 9.5pt, fill: ink, rotate(-52deg, reflow: true)[信号的固体传播（压缩）分量]))
  // 右侧红色说明
  draw.content(P(740, 320), anchor: "west", text(size: 10pt, fill: red)[信号的表面传播分量])
  // 右下角来源
  draw.content(P(1128, 634), anchor: "east", text(size: 9.5pt, fill: luma(90))[Current Biology])
})
