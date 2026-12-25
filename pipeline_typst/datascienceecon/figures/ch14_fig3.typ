// 图 14.3 IN 分量的可视化（Gephi 生成，权重≥1% 的连接）
// 原图 1200×407；按原图布局示意近似重绘各国家/地区颜色簇的放射箭头网络与右侧图例。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1200
#let H = 407
#let wcm = 14.4
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(40)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9pt, lang: "en")
#let legend = (
  ("NO", "22.72%", rgb("#c28bd0")),
  ("CN", "14.34%", rgb("#6cc03a")),
  ("IT", "13.2%", rgb("#4db8d4")),
  ("DE", "7.36%", rgb("#3f3f3f")),
  ("ES", "6.6%", rgb("#f08a24")),
  ("FR", "4.82%", rgb("#e8506e")),
  ("WW", "4.57%", rgb("#1a9e8f")),
  ("BE", "2.79%", rgb("#2b3f9e")),
  ("SI", "2.03%", rgb("#f2c800")),
  ("IN", "1.9%", rgb("#b04a9e")),
  ("GB", "1.9%", rgb("#6fa8d6")),
)
// 箭头（线段 + 三角头）
#let arw(a, b, col, w: 1.0pt) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  if d < 1 { return }
  let ux = dx / d
  let uy = dy / d
  let L = calc.min(9, d * 0.5)
  let bx = b.at(0) - ux * L
  let by = b.at(1) - uy * L
  draw.line(P(a.at(0), a.at(1)), P(bx, by), stroke: w + col)
  let px = -uy * L * 0.42
  let py = ux * L * 0.42
  draw.line(P(bx + px, by + py), P(b.at(0), b.at(1)), P(bx - px, by - py), stroke: w + col, fill: col, close: true)
}
// 放射状星形簇：中心 hub 圆 + 周围 8 个节点与箭头
#let cluster(cx, cy, r, col, n: 9, hub: 7) = {
  draw.circle(P(cx, cy), radius: hub * u * 1cm, fill: col, stroke: 0.5pt + ink)
  for k in range(n) {
    let a = k * 360deg / n + 17deg
    let rr = r * (0.55 + 0.35 * calc.rem(k * 7 + 3, 5) / 5)
    let x = cx + rr * calc.cos(a)
    let y = cy + rr * calc.sin(a)
    let rx = cx + (rr + 14 + 10 * calc.rem(k * 3, 4)) * calc.cos(a)
    let ry = cy + (rr + 14 + 10 * calc.rem(k * 3, 4)) * calc.sin(a)
    arw((cx, cy), (x, y), col, w: 1.1pt)
    draw.circle(P(x, y), radius: 2.3 * u * 1cm, fill: col, stroke: none)
    arw((x, y), (rx, ry), col, w: 1.0pt)
  }
}
#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)
  // 浅灰背景连接（示意跨簇弱连接）
  let gray = luma(190)
  for i in range(18) {
    let x0 = 120 + 460 * calc.rem(i * 37, 61) / 61
    let y0 = 90 + 250 * calc.rem(i * 23, 47) / 47
    let x1 = x0 + 60 + 100 * calc.rem(i * 13, 19) / 19
    let y1 = y0 - 20 + 60 * calc.rem(i * 11, 17) / 17
    arw((x0, y0), (x1, y1), gray, w: 0.7pt)
  }
  // 各颜色簇（示意位置）
  cluster(165, 285, 75, rgb("#c28bd0"), n: 10, hub: 8)     // NO
  cluster(300, 235, 62, rgb("#c28bd0"), n: 8, hub: 6)      // NO 次簇
  cluster(272, 180, 55, rgb("#4db8d4"), n: 8, hub: 5)      // IT
  cluster(235, 105, 46, rgb("#6fa8d6"), n: 7, hub: 4)      // GB
  cluster(408, 195, 70, rgb("#3f3f3f"), n: 10, hub: 8)     // DE
  cluster(470, 128, 48, rgb("#2b3f9e"), n: 7, hub: 4)      // BE
  cluster(505, 250, 55, rgb("#f08a24"), n: 7, hub: 5)      // ES
  cluster(585, 78, 52, rgb("#e8506e"), n: 7, hub: 4)       // FR
  cluster(430, 330, 42, rgb("#f2c800"), n: 5, hub: 3)      // SI
  cluster(780, 205, 58, rgb("#b04a9e"), n: 6, hub: 4)      // IN
  cluster(818, 235, 130, rgb("#6cc03a"), n: 16, hub: 10)   // CN
  cluster(650, 150, 40, rgb("#1a9e8f"), n: 4, hub: 3)      // WW
  // 图例
  draw.rect(P(992, 140), P(1172, 388), fill: white, stroke: 0.7pt + luma(200))
  for (i, (code, pct, col)) in legend.enumerate() {
    let yy = 158 + 21.5 * i
    draw.rect(P(1002, yy - 8), P(1020, yy + 8), fill: col, stroke: none)
    draw.content(P(1027, yy), text(size: 9.5pt)[#code], anchor: "west")
    draw.content(P(1167, yy), text(size: 9.5pt)[(#pct)], anchor: "east")
  }
})
