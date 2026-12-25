// 图 12.2：从局域假真空的逃逸路径是翻转态势空间中的鞍点
#set page(width: 11cm, height: (11 * 537 / 537) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 537
#let H = 537
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 二维鞍点势能等高线（定性顺时针/逆时针四瓣）
  let cx = 270
  let cy = 270
  for k in range(1, 7) {
    let r = 38 * k
    let pts = ()
    for j in range(0, 49) {
      let th = j / 48 * 2 * calc.pi
      let rr = r * (1 + 0.15 * calc.sin(2 * th))
      pts.push(P(cx + rr * calc.cos(th), cy - rr * 0.92 * calc.sin(th)))
    }
    draw.line(..pts, close: true, stroke: (paint: if k <= 2 { rgb("#2e7d32") } else if k <= 4 { rgb("#888888") } else { rgb("#d4a017") }, thickness: 0.9pt, dash: if k == 3 { "dashed" } else { none }))
  }
  // 渐变底色（绿色左下、黄色右上）
  draw.rect(P(40, 40), P(500, 500), fill: rgb("#f4f7ee"), stroke: none)
  for k in range(1, 7) {
    let r = 38 * k
    let pts = ()
    for j in range(0, 49) {
      let th = j / 48 * 2 * calc.pi
      let rr = r * (1 + 0.15 * calc.sin(2 * th))
      pts.push(P(cx + rr * calc.cos(th), cy - rr * 0.92 * calc.sin(th)))
    }
    draw.line(..pts, close: true, stroke: (paint: if k <= 2 { rgb("#2e7d32") } else if k <= 4 { rgb("#888888") } else { rgb("#d4a017") }, thickness: 0.9pt, dash: if k == 3 { "dashed" } else { none }))
  }
  // 两条对角虚线（翻转态势空间的逃逸路径）
  draw.line(P(cx - 175, cy + 150), P(cx + 175, cy - 150), stroke: (paint: ink, thickness: 1pt, dash: "dashed"))
  draw.line(P(cx - 175, cy - 150), P(cx + 175, cy + 150), stroke: (paint: ink, thickness: 1pt, dash: "dashed"))
  draw.circle(P(cx, cy), radius: 3 * u, fill: ink)
  draw.content(P(cx + 10, cy + 18), anchor: "west", text(size: 10pt)[saddle])
  draw.content(P(80, 400), text(size: 12pt)[FALSE VACUUM])
  draw.content(P(320, 100), text(size: 12pt)[TRUE VACUUM])
  draw.content(P(40, 20), text(size: 12pt)[$phi$])
  draw.content(P(285, 230), anchor: "west", text(size: 12pt)[$psi$])
  // 逃逸路径箭头
  draw.catmull(P(130, 430), P(180, 400), P(240, 350), P(260, 300), P(270, 275), stroke: 1.4pt + red, mark: (end: (symbol: ">", fill: red)))
})
