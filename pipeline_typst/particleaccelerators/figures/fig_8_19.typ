// 图 8.19  同步辐射谱形因子 s(Δ/εR) 与特征宽度 ±√3
// 原图 886×277 px，光滑曲线 + 两条竖直虚线
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 4.38cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 886
#let H = 277
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#2647b8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 轴：横轴 y=200，纵轴 x=200；范围 x∈[-3.5,3.5]，y∈[0,1]
  let ox = 200
  let oy = 200
  let sx = 640 / 7
  let sy = 170
  let xm(v) = ox + v * sx
  let ym(v) = oy - v * sy
  draw.line(P(20, oy), P(860, oy), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.line(P(ox, oy + 5), P(ox, 20), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  // 刻度 ±1,2,3
  for i in range(1, 4) {
    draw.line(P(xm(i), oy), P(xm(i), oy + 8), stroke: 1.0pt)
    draw.content(P(xm(i), oy + 24), anchor: "center", text(size: 11pt)[$#i$])
    draw.line(P(xm(-i), oy), P(xm(-i), oy + 8), stroke: 1.0pt)
    draw.content(P(xm(-i), oy + 24), anchor: "center", text(size: 11pt)[$-#i$])
  }
  // 曲线 s = 1/(1+x²/3)
  let curve = range(0, 301).map(i => {
    let xv = -3.5 + i / 300 * 7
    let yv = 1 / (1 + xv * xv / 3)
    P(xm(xv), ym(yv))
  })
  draw.line(..curve, stroke: (paint: blue, thickness: 2.0pt))
  // 两条竖直虚线 x = ±√3，交点 0.5
  let r3 = calc.sqrt(3)
  draw.line(P(xm(-r3), oy), P(xm(-r3), ym(0.5)), stroke: (paint: blue, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(xm(r3), oy), P(xm(r3), ym(0.5)), stroke: (paint: blue, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(xm(-r3), ym(0.5)), P(xm(r3), ym(0.5)), stroke: (paint: blue, thickness: 1.2pt, dash: "dashed"))
  draw.content(P(xm(-r3), ym(0.5) - 14), anchor: "center", text(size: 11pt)[$1 slash 2$])
  // 标注
  draw.content(P(825, oy - 22), anchor: "center", text(size: 12pt)[$Delta slash epsilon_R$])
  draw.content(P(ox - 14, 50), anchor: "east", text(size: 12pt)[$s$])
  draw.content(P(xm(-r3) - 8, oy - 40), anchor: "east", text(size: 11pt)[$- sqrt(3)$])
  draw.content(P(xm(r3) + 8, oy - 40), anchor: "west", text(size: 11pt)[$+ sqrt(3)$])
})
