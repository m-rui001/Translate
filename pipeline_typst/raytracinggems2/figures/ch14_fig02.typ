// ============================================================
// 图 14-2：光传输模型（左：光路径；右：光线分段与 BRDF 采样）
// 相机、表面轮廓与斜线阴影；绿色箭头为构造的光路径，蓝色为光线分段，
// 虚线圆表示 BRDF 采样。坐标沿用原图 850×293 像素。
// ============================================================
#set page(width: 850pt, height: 293pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(150, 190, 35)
#let blue = rgb(35, 95, 175)

// 表面轮廓（地板 + 竖直墙面）与下方斜线阴影
#let surface(x0) = {
  // 地板 y=205，右侧上翻成墙 y=78
  let pts = ()
  for i in range(21) {
    let t = i / 20
    let x = x0 + 40 + 230 * t
    let y = 208 - 6 * t
    pts += (P(x, y),)
  }
  for i in range(21) {
    let t = i / 20
    let x = x0 + 270 + 48 * t
    let y = 202 - 124 * calc.sin(t * calc.pi / 2)
    pts += (P(x, y),)
  }
  for i in range(11) {
    let t = i / 10
    pts += (P(x0 + 318 + 130 * t, 78 - 4 * t),)
  }
  draw.line(..pts, stroke: 4pt + black)
  // 地板斜线阴影
  for k in range(10) {
    let x = x0 + 55 + k * 25
    draw.line(P(x, 208), P(x - 12, 230), stroke: 1.6pt + rgb(110, 110, 110))
  }
  // 墙面斜线阴影
  for k in range(5) {
    let x = x0 + 335 + k * 25
    draw.line(P(x, 80), P(x - 9, 100), stroke: 1.6pt + rgb(110, 110, 110))
  }
}
// 相机图标
#let camera(cx, cy) = {
  draw.line(..(P(cx, cy + 8), P(cx + 22, cy - 10), P(cx + 26, cy + 4)), close: true, fill: rgb(235, 235, 235), stroke: 1.3pt + black)
  draw.content(P(cx + 40, cy - 6), anchor: "center", text(size: 14pt)[相机])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(850, 293), fill: white, stroke: none)

  // ---------------- 左图 ----------------
  surface(20)
  camera(52, 62)
  // 绿色光路径：相机 → 地板 → 墙面 → 相机
  draw.line(P(80, 68), P(272, 170), stroke: 2.4pt + green, mark: (end: "stealth", scale: 0.8, fill: green))
  draw.line(P(272, 170), P(330, 82), stroke: 2.4pt + green, mark: (end: "stealth", scale: 0.8, fill: green))
  draw.line(P(330, 82), P(345, 18), stroke: 2.4pt + green)
  draw.content(P(205, 104), anchor: "center", text(size: 14pt, fill: green)[光路径])
  draw.content(P(414, 128), anchor: "center", text(size: 14pt)[表面])

  // ---------------- 右图 ----------------
  surface(460)
  camera(500, 62)
  // 光线分段（蓝）
  draw.line(P(525, 70), P(606, 176), stroke: 2.2pt + blue, mark: (end: "stealth", scale: 0.7, fill: blue))
  draw.line(P(606, 176), P(722, 110), stroke: 2.2pt + blue, mark: (end: "stealth", scale: 0.7, fill: blue))
  // 构造路径（绿，向上）
  draw.line(P(722, 110), P(752, 8), stroke: 2.4pt + green, mark: (end: "stealth", scale: 0.8, fill: green))
  // BRDF 采样虚线圆
  for c in ((604, 172, 30), (722, 108, 30)) {
    let pts = ()
    for i in range(37) {
      let a = i * 10 * calc.pi / 180
      pts += (P(c.at(0) + c.at(2) * calc.cos(a), c.at(1) + c.at(2) * calc.sin(a)),)
    }
    draw.line(..pts, stroke: (paint: rgb(120, 120, 120), thickness: 1.3pt, dash: "dashed"))
  }
  // 相机处的小圆与采样箭头
  draw.line(P(540, 76), P(588, 138), stroke: 1.8pt + rgb(90, 90, 90), mark: (end: "stealth", scale: 0.6, fill: rgb(90, 90, 90)))
  draw.content(P(600, 110), anchor: "center", text(size: 14pt)[BRDF])
  draw.content(P(710, 40), anchor: "center", text(size: 14pt, fill: blue)[构造路径])
  draw.content(P(642, 76), anchor: "center", text(size: 14pt)[光线分段])
  draw.content(P(536, 124), anchor: "center", text(size: 14pt)[相机])

  draw.line(P(14, 276), P(836, 276), stroke: 4pt + rgb(0, 71, 49))
})
