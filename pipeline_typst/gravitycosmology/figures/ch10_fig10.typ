// 图 10.10：a 体复制流形 M_n（n=4）与 b 非 U(1) 对称情形的体复制流形
#set page(width: 14cm, height: (14 * 217 / 785) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 785
#let H = 217
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ell(cx, cy, rx, ry, col: ink, w: 1pt, dash: none, fill: none) = {
    let st = if dash == none { (paint: col, thickness: w) } else { (paint: col, thickness: w, dash: dash) }
    ellipse-px(P, cx, cy, rx, ry, fill: fill, stroke: st)
  }
  let cyl(cx, y0, y1, rx, ry, col: ink, w: 1.2pt, fill: none, back: true) = {
    if back { draw.line(P(cx - rx, y0), P(cx - rx, y1), stroke: w + col); draw.line(P(cx + rx, y0), P(cx + rx, y1), stroke: w + col) }
    ellipse-px(P, cx, y1, rx, ry, fill: fill, stroke: w + col)
    draw.line(P(cx - rx, y0), P(cx - rx, y1), stroke: w + col)
    draw.line(P(cx + rx, y0), P(cx + rx, y1), stroke: w + col)
    ellipse-px(P, cx, y0, rx, ry, fill: white, stroke: w + col)
  }
  // a：体复制流形 M_n（喇叭口形）
  let horn(x0, x1, cy, rL, rR, n) = {
    // 上下母线
    draw.line(P(x0, cy - 8), P(x1, cy - rR), stroke: 1.2pt + ink)
    draw.line(P(x0, cy + 8), P(x1, cy + rR), stroke: 1.2pt + ink)
    // 左端尖点
    draw.circle(P(x0, cy), radius: 4 * u, fill: ink)
    // 右端椭圆
    ellipse-px(P, x1, cy, 18, rR, fill: white, stroke: 1.2pt + ink)
    // 右端小凸起（n 个）
    for k in range(0, n) {
      let yy = cy - rR + 20 + k * (2 * rR - 40) / (n - 1)
      draw.circle(P(x1 + 8, yy), radius: 6 * u, stroke: 0.8pt + ink)
    }
    // 左侧小凸起（沿母线）
    for k in range(0, n) {
      draw.circle(P(x0 + 40 + k * 18, cy - 8 - k * 10), radius: 4 * u, stroke: 0.7pt + ink)
    }
  }
  horn(70, 300, 110, 5, 85, 4)
  draw.content(P(48, 110), anchor: "east", text(size: 11pt)[$Sigma$])
  draw.content(P(40, 230), text(size: 12pt, weight: "bold")[a])
  // b：更一般的 M_n（带扭曲的喇叭）
  horn(400, 630, 110, 5, 85, 2)
  // 额外的红色/小圈表示扭曲
  for k in range(0, 4) {
    draw.circle(P(470 + k * 26, 105 - k * 9), radius: 4 * u, stroke: 0.8pt + red)
  }
  draw.content(P(375, 110), anchor: "east", text(size: 11pt)[$Sigma$])
  draw.content(P(370, 230), text(size: 12pt, weight: "bold")[b])
  // tau 方向箭头（绿）
  draw.catmull(P(330, 190), P(348, 175), P(352, 145), P(348, 118), stroke: 1.2pt + rgb("#2e7d32"), mark: (end: (symbol: ">", fill: rgb("#2e7d32"))))
  draw.content(P(358, 130), text(size: 10pt, fill: rgb("#2e7d32"))[$tau$])
})
