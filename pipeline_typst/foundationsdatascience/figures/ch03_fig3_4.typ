// 图 3.4：评分矩阵 A = U V（行对应 customers，列对应 movies，中间为 factors）
#set page(width: 16cm, height: 6.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1420.0
#let PH = 598.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

// 高圆括号：bulge>0 向左鼓
#let paren(x, y0, y1, bulge, stroke: 1.8pt) = {
  let ym = (y0 + y1) / 2
  let half = (y1 - y0) / 2
  let pts = range(0, 33).map(i => {
    let y = y0 + (y1 - y0) * i / 32
    let t = (y - ym) / half
    P(x - bulge * (1 - t * t), y)
  })
  draw.line(..pts, stroke: stroke)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 左侧 customers
  draw.content(P(120, 355), anchor: "center", text(size: 16pt)[顾客])

  // A 矩阵
  paren(255, 85, 585, 22)
  paren(635, 85, 585, -22)
  draw.content(P(445, 350), anchor: "center", text(size: 19pt)[$A$])

  // 等号
  draw.content(P(690, 350), anchor: "center", text(size: 18pt)[$=$])

  // U 矩阵与 factors
  paren(735, 85, 585, 22)
  paren(950, 85, 585, -22)
  draw.content(P(840, 40), anchor: "center", text(size: 16pt)[因子])
  draw.content(P(840, 350), anchor: "center", text(size: 19pt)[$U$])

  // V 矩阵与 movies
  paren(1005, 260, 440, 24)
  paren(1395, 260, 440, -24)
  draw.content(P(1200, 195), anchor: "center", text(size: 16pt)[电影])
  draw.content(P(1200, 360), anchor: "center", text(size: 19pt)[$V$])
})
