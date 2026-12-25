// 图 5.13 分层介质中的折射：(a) 平面波前在界面处的反射与折射 (b) 五层介质中射线的逐层偏折
#set page(width: 12cm, height: 5.72cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 756
#let H = 360
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let green = rgb("#2a7a3a")
#let blue = rgb("#1f4fb5")
#let red = rgb("#d02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(14, 18), anchor: "west", text(size: 12pt, fill: ink)[a)])
  draw.content(P(566, 18), anchor: "west", text(size: 12pt, fill: ink)[b)])

  // ===== a) 平面波前：反射 + 折射 =====
  let ix = 18
  let iy = 64
  let iw = 500
  let ih = 290
  let yint = 168
  draw.rect(P(ix, yint + 1), P(ix + iw, iy + ih), fill: luma(225), stroke: none)
  draw.rect(P(ix, iy), P(ix + iw, iy + ih), fill: none, stroke: 0.8pt + ink)
  draw.line(P(ix, yint), P(ix + iw, yint), stroke: 1.5pt + ink)
  // 法线
  draw.line(P(230, 40), P(230, 300), stroke: (paint: blue, thickness: 0.8pt, dash: (4pt, 3pt)))
  // 入射波前（绿色斜线）
  for (x, y, h) in ((96, 58, 66), (156, 74, 74), (216, 96, 80), (276, 122, 74), (330, 148, 52)) {
    draw.line(P(x, y), P(x + 28, y + h), stroke: 1.4pt + green)
  }
  // 入射方向箭头（黑）
  draw.line(P(24, 40), P(430, 282), stroke: 1.4pt + ink)
  draw.line(..(P(430, 282), P(412, 280), P(420, 264)), close: true, fill: ink, stroke: none)
  // 反射波前
  for (x, y, h) in ((300, 48, 70), (360, 80, 74), (414, 120, 58)) {
    draw.line(P(x, y), P(x - 26, y + h), stroke: 1.4pt + green)
  }
  // O 点橙色星号
  for k in range(4) {
    let a = k * 45deg
    draw.line(P(214 - calc.cos(a) * 10, yint - calc.sin(a) * 10), P(214 + calc.cos(a) * 10, yint + calc.sin(a) * 10), stroke: 2.2pt + rgb("#e08a1a"))
  }
  // 折射波前
  for (x, y, h) in ((250, 206, 66), (310, 218, 62), (372, 228, 56)) {
    draw.line(P(x, y), P(x + 14, y + h), stroke: 1.4pt + green)
  }
  // 折射方向箭头
  draw.line(P(214, yint), P(360, 300), stroke: 1.4pt + ink)
  draw.line(..(P(360, 300), P(342, 292), P(348, 278)), close: true, fill: ink, stroke: none)
  // 角度弧与标签
  draw.line(P(214, yint), P(150, 120), stroke: 0.8pt + blue)
  draw.line(P(214, yint), P(300, 120), stroke: 0.8pt + blue)
  draw.line(P(214, yint), P(268, 236), stroke: 0.8pt + blue)
  draw.content(P(180, 132), anchor: "east", text(size: 11pt, fill: blue)[θ#sub[i]])
  draw.content(P(246, 148), anchor: "west", text(size: 11pt, fill: blue)[θ#sub[r]])
  draw.content(P(244, 224), anchor: "west", text(size: 11pt, fill: blue)[θ#sub[t]])
  // 文字
  draw.content(P(290, 32), anchor: "west", text(size: 11pt, fill: ink)[介质 1: c1])
  draw.content(P(330, 56), anchor: "west", text(size: 11pt, fill: ink)[入射波线])
  draw.content(P(36, 320), anchor: "west", text(size: 11pt, fill: ink)[介质 2: c2])
  draw.content(P(190, 348), anchor: "west", text(size: 11pt, fill: ink)[折射（透射）波线])
  // 波长标注
  draw.line(P(350, 90), P(420, 78), stroke: 1.0pt + red)
  draw.content(P(384, 102), anchor: "center", text(size: 11pt, fill: red)[λ#sub[i]])
  draw.line(P(410, 238), P(450, 286), stroke: 1.0pt + red)
  draw.content(P(452, 250), anchor: "west", text(size: 11pt, fill: red)[λ#sub[t]])

  // ===== b) 五层介质中的射线 =====
  let bx = 600
  let by = 16
  let bw = 150
  let bh = 330
  let greys = (luma(236), luma(214), luma(190), luma(166), luma(140))
  for i in range(5) {
    let yA = by + i * bh / 5
    draw.rect(P(bx, yA), P(bx + bw, yA + bh / 5), fill: greys.at(i), stroke: none)
    draw.content(P(bx + bw - 14, yA + 26), anchor: "east", text(size: 13pt, style: "italic", fill: ink)[c#(i + 1)])
  }
  draw.rect(P(bx, by), P(bx + bw, by + bh), fill: none, stroke: 0.8pt + ink)
  // 射线折点：逐层斜率变缓
  let ray = ((bx + 18, by), (bx + 44, by + 34), (bx + 78, by + 123), (bx + 110, by + 214), (bx + 141, by + 300), (bx + 156, by + 346))
  draw.line(..ray.map(((x, y)) => P(x, y)), stroke: 1.8pt + ink)
  // 每层界面虚线法线（竖直）
  for i in range(1, 5) {
    let y = by + i * bh / 5
    let x = ray.at(i).at(0)
    draw.line(P(x, y - 26), P(x, y + 20), stroke: (paint: blue, thickness: 0.8pt, dash: (4pt, 3pt)))
  }
  // 射线箭头
  let last = ray.at(5)
  draw.line(..(P(last.at(0), last.at(1)), P(last.at(0) - 10, last.at(1) - 12), P(last.at(0) + 2, last.at(1) - 14)), close: true, fill: ink, stroke: none)
})
