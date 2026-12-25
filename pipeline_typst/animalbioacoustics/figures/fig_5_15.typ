// 图 5.15 逆温层/200 m 温度剖面（a）、地面反射声线（b）与风速剖面（c）
#set page(width: 14cm, height: 7.34cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1140
#let H = 598
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grey = luma(120)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(280, 36), anchor: "center", text(size: 11pt, fill: ink)[a.])
  draw.content(P(560, 36), anchor: "center", text(size: 11pt, fill: ink)[b.])
  draw.content(P(1008, 36), anchor: "center", text(size: 11pt, fill: ink)[c.])

  // ===== a) 0..200 m 温度剖面 =====
  let ax0 = 160
  let ax1 = 384
  let ay0 = 70
  let ay1 = 510
  draw.rect(P(ax0, ay0), P(ax1, ay1), fill: white, stroke: 0.8pt + grey)
  let tx(t) = ax0 + (t - 20) / 12 * (ax1 - ax0)
  let ty(h) = ay1 - h / 200 * (ay1 - ay0)
  // 温度随高度：地面 28 降到 22（200 m 处约 21.5）
  let prof = ((28.0, 0), (27.0, 6), (25.8, 14), (24.6, 28), (23.6, 50), (22.8, 90), (22.2, 140), (21.8, 200))
  draw.line(..prof.map(((t, h)) => P(tx(t), ty(h))), stroke: 2.0pt + ink)
  for t in (20, 24, 28) {
    draw.content(P(tx(t), ay1 + 18), anchor: "center", text(size: 9pt, fill: ink)[#t])
  }
  for h in (0, 50, 100, 150, 200) {
    draw.line(P(ax0 - 5, ty(h)), P(ax0, ty(h)), stroke: 0.8pt + ink)
    draw.content(P(ax0 - 10, ty(h)), anchor: "east", text(size: 9pt, fill: ink)[#h])
  }
  draw.content(P((ax0 + ax1) / 2, ay1 + 46), anchor: "center", text(size: 10pt, fill: ink)[温度 [°C]])
  draw.content(P(40, (ay0 + ay1) / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[距地面高度 [m]]))

  // ===== b) 地面反射声线 =====
  let bx0 = 444
  let bx1 = 890
  let by0 = 66
  let by1 = 510
  draw.rect(P(bx0, by0), P(bx1, by1), fill: white, stroke: 0.8pt + grey)
  let dx(d) = bx0 + d / 1500 * (bx1 - bx0)
  let hy(h) = by1 - h / 200 * (by1 - by0)
  // 源点
  draw.circle(P(dx(0), hy(0)), radius: 8 * u, fill: ink, stroke: none)
  // 地面反射的声线：多次上凸弧线
  for (x0, x1, top) in ((0, 300, 150), (300, 520, 130), (520, 760, 110), (760, 980, 90), (980, 1180, 70)) {
    let pts = ()
    for i in range(0, 41) {
      let t = i / 40
      let d = x0 + t * (x1 - x0)
      let h = top * 4 * t * (1 - t)
      pts.push(P(dx(d), hy(h)))
    }
    draw.line(..pts, stroke: 1.5pt + ink)
  }
  draw.content(P(dx(1000), hy(150)), anchor: "center", text(size: 10pt, fill: ink)[极限射线])
  // 轴刻度
  for d in (0, 500, 1000, 1500) {
    draw.content(P(dx(d), by1 + 18), anchor: "center", text(size: 9pt, fill: ink)[#d])
  }
  for h in (0, 50, 100, 150, 200) {
    draw.line(P(bx0 - 5, hy(h)), P(bx0, hy(h)), stroke: 0.8pt + ink)
  }
  draw.content(P((bx0 + bx1) / 2, by1 + 46), anchor: "center", text(size: 10pt, fill: ink)[距离源 [m]])

  // ===== c) 风速剖面 =====
  let cx0 = 950
  let cx1 = 1040
  let cy0 = 66
  let cy1 = 510
  draw.rect(P(cx0, cy0), P(cx1, cy1), fill: white, stroke: 0.8pt + grey)
  let wy(h) = cy1 - h / 200 * (cy1 - cy0)
  for i in range(0, 24) {
    let h = i * 200 / 23
    let y = wy(h)
    let v = 4.0 - 4.2 * calc.pow(h / 200, 1.2) + 0.25 * calc.sin(i * 1.9)
    let xend = cx1 - 8 - calc.max(0, calc.min(4.2, v)) / 4.5 * (cx1 - cx0 - 8)
    draw.line(P(cx1 - 8, y), P(xend, y), stroke: 0.8pt + ink)
    draw.line(..(P(xend, y), P(xend + 10, y - 5), P(xend + 10, y + 5)), close: true, fill: ink, stroke: none)
  }
  for (v, x) in ((4, cx1 - 8 - 4 / 4.5 * (cx1 - cx0 - 8)), (2, cx1 - 8 - 2 / 4.5 * (cx1 - cx0 - 8)), (0, cx1 - 8)) {
    draw.content(P(x, cy1 + 18), anchor: "center", text(size: 9pt, fill: ink)[#v])
  }
  draw.content(P((cx0 + cx1) / 2, cy1 + 46), anchor: "center", text(size: 10pt, fill: ink)[风速 [m/s]])
})
