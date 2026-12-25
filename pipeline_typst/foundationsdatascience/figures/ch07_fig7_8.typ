// 图 7.8：矩阵 A、其 2 维表示 V 与对应的二簇散点图
#set page(width: 17cm, height: 3.11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1911.0
#let PH = 349.0
#let u = 17cm / PW
#let P(x, y) = (x * u, -y * u)

// 圆括号
#let paren(x, y0, y1, bulge, stroke: 2.0pt) = {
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

  // A =
  draw.content(P(40, 160), anchor: "center", text(size: 20pt)[$A =$])
  paren(115, 55, 315, 18)
  paren(420, 55, 315, -18)
  let arows = ("11100", "11100", "11100", "00011", "00011")
  for (r, row) in arows.enumerate() {
    for c in range(row.len()) {
      draw.content(P(165 + c * 52, 65 + r * 50), anchor: "center", text(size: 15pt)[#row.at(c)])
    }
  }

  // V =
  draw.content(P(495, 160), anchor: "center", text(size: 20pt)[$V =$])
  paren(560, 55, 315, 18)
  paren(665, 55, 315, -18)
  let vrows = ("10", "10", "10", "01", "01")
  for (r, row) in vrows.enumerate() {
    for c in range(row.len()) {
      draw.content(P(595 + c * 42, 65 + r * 50), anchor: "center", text(size: 15pt)[#row.at(c)])
    }
  }
  // 两组行的小椭圆圈（上三行、下两行）
  let ring(cx, cy, rx, ry) = {
    let pts = range(0, 49).map(i => {
      let t = i / 48 * 2 * calc.pi
      P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
    })
    draw.line(..pts, close: true, stroke: 1.2pt)
  }
  ring(612, 115, 55, 75)
  ring(612, 215, 55, 65)

  // 到散点图的箭头
  draw.line(P(710, 85), P(785, 120), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(710, 265), P(900, 290), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))

  // 散点图坐标轴
  draw.line(P(795, 45), P(795, 295), stroke: 1.1pt)
  draw.line(P(795, 285), P(1030, 285), stroke: 1.1pt)
  draw.circle(P(795, 135), radius: 13 * u, fill: black)
  draw.circle(P(1010, 290), radius: 13 * u, fill: black)

  // 右侧两个圆内的点簇
  ring(1250, 150, 200, 110)
  for p in ((1225, 120), (1260, 125), (1285, 160), (1260, 180)) {
    draw.circle(P(..p), radius: 9 * u, fill: black)
  }
  draw.line(P(1285, 170), P(1285, 240), P(1450, 240), stroke: 1.2pt)
  ring(1470, 265, 150, 85)
  for p in ((1445, 255), (1470, 250), (1495, 270), (1510, 280)) {
    draw.circle(P(..p), radius: 9 * u, fill: black)
  }
})
