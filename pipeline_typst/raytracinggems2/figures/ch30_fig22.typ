// ============================================================
// 图 30-22：当前光线与邻近光线在波浪表面上的命中点估计
//（849×390 像素）。蓝色波纹面上红点标出命中点，黄色虚线为邻接
// 估计，底部为蓝色矩形平面。
// ============================================================
#set page(width: 849pt, height: 390pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(50, 130, 200)
#let red = rgb(210, 60, 50)
#let yellow = rgb(230, 190, 40)

#let wave(y0, amp, phase) = {
  let pts = ()
  for k in range(81) {
    let t = k / 80
    let x = 180 + t * 480
    let y = y0 + amp * calc.sin(t * 4 * 3.14 + phase)
    pts.push((x, -y))
  }
  draw.line(..pts, stroke: 1.8pt + blue)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 390), fill: white, stroke: none)

  // 三条蓝色波纹
  wave(120, 20, 0)
  wave(156, 20, 0.6)
  wave(192, 20, 1.2)

  // 底部蓝色平面线
  draw.line(P(180, 336), P(660, 336), stroke: 2pt + blue)
  draw.line(P(180, 336), P(180, 120), stroke: 2pt + blue)

  // 黄色/橙色入射光线（从上方到表面）
  for (sx, sy, ex, ey) in ((260, 40, 330, 142), (320, 40, 400, 160), (430, 40, 470, 150), (500, 60, 548, 174)) {
    draw.line(P(sx, sy), P(ex, ey), stroke: 1.4pt + yellow, mark: (end: "stealth", scale: 0.5, fill: yellow))
  }
  // 当前光线（红）
  draw.circle(P(400, 150), radius: 5, fill: red, stroke: none)
  draw.content(P(360, 202), anchor: "east", text(size: 12pt)[当前光线])
  // 邻近光线（绿色细）
  draw.line(P(420, 60), P(520, 208), stroke: 1.4pt + rgb(80, 160, 80))
  draw.line(P(360, 56), P(330, 300), stroke: 1.4pt + rgb(80, 160, 80))
  draw.line(P(500, 56), P(470, 270), stroke: 1.4pt + rgb(80, 160, 80))
  draw.content(P(520, 132), anchor: "west", text(size: 12pt)[邻近光线])

  // 命中点估计（黄色虚线连到红点）
  draw.line(P(400, 150), P(410, 290), stroke: (paint: yellow, thickness: 1.4pt, dash: "dashed"))
  draw.line(P(400, 150), P(600, 256), stroke: (paint: yellow, thickness: 1.4pt, dash: "dashed"))
  draw.circle(P(410, 292), radius: 5, fill: red, stroke: none)
  draw.circle(P(600, 258), radius: 5, fill: red, stroke: none)
  // 当前命中点（红线）
  draw.line(P(400, 150), P(486, 336), stroke: 1.4pt + red)
  draw.circle(P(486, 336), radius: 5, fill: red, stroke: none)
  draw.content(P(340, 310), anchor: "east", text(size: 12pt)[当前光线的命中点 T])
  draw.content(P(420, 332), anchor: "center", text(size: 12pt)[当前命中点])
  draw.content(P(614, 236), anchor: "west", text(size: 12pt)[估计的邻近命中点])
  // 估计邻接点连线
  draw.line(P(600, 258), P(486, 336), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))

  draw.line(P(14, 370), P(836, 370), stroke: 4pt + rgb(0, 71, 49))
})
