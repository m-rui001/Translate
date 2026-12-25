// 图 12.14 两个相干点源 A、B 的同心圆波阵面叠加形成的干涉图案（矩形区域内示意）
#set page(width: 14cm, height: 6.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1118
#let H = 495
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(35)

// 在矩形区域内画以 (cx,cy) 为圆心、半径 r 的圆弧段
#let arcbox(cx, cy, r, x0, y0, x1, y1) = {
  let seg = ()
  for i in range(300) {
    let a = (-88 + 176 * i / 299) * 1deg
    let x = cx + r * calc.cos(a)
    let y = cy + r * calc.sin(a)
    if x >= x0 and x <= x1 and y >= y0 and y <= y1 {
      seg.push(P(x, y))
    } else {
      if seg.len() > 1 { draw.line(..seg, stroke: 0.65pt + ink) }
      seg = ()
    }
  }
  if seg.len() > 1 { draw.line(..seg, stroke: 0.65pt + ink) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 矩形区域
  let bx0 = 320
  let by0 = 25
  let bx1 = 1090
  let by1 = 470
  draw.rect(P(bx0, by0), P(bx1, by1), stroke: 1.2pt + ink)
  // 两个点源 A、B
  let ax = 160
  let ay = 140
  let bx = 160
  let by = 365
  draw.circle(P(ax, ay), radius: 6 * u, fill: ink, stroke: none)
  draw.circle(P(bx, by), radius: 6 * u, fill: ink, stroke: none)
  draw.content(P(ax - 22, ay - 12), anchor: "east", text(size: 12pt, style: "italic")[A])
  draw.content(P(bx - 22, by + 12), anchor: "east", text(size: 12pt, style: "italic")[B])
  // 两族同心圆弧（半径递增）
  for k in range(28) {
    let r = 60 + k * 36
    arcbox(ax, ay, r, bx0, by0, bx1, by1)
    arcbox(bx, by, r, bx0, by0, bx1, by1)
  }
})
