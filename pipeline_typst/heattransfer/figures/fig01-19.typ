// =====================================================================
// 图 1.19 —— 多层屏蔽/表面间的辐射网络示意（与图 1.18 相同）
// 原图：figures/fig01-19.png（852×1211 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let Hpx = 1211
#let u = W / 852
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#let shields(xs, ytop, ybot, qy, dots, temps) = {
  for i in range(xs.len()) {
    let x = xs.at(i)
    draw.line(P(x, ytop), P(x, ybot), stroke: 2.4pt)
    draw.content(P(x, ytop - 35), text(size: fs(22))[#(i + 1)], anchor: "center")
  }
  let pts = ()
  let x0 = xs.first()
  let x1 = xs.last()
  for k in range(21) {
    let t = k / 20
    let x = x0 - 40 + t * (x1 - x0 + 140)
    let y = qy + 14 * calc.sin(t * 3.0 * calc.pi)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: 1.8pt)
  draw.content(P(x1 + 115, qy), text(size: fs(20))[$q$], anchor: "west")

  for d in dots {
    let x = xs.at(d.at(0))
    let y = d.at(1)
    draw.circle(P(x, y), radius: 7 * u * 1cm, fill: black, stroke: none)
  }
  for i in range(temps.len()) {
    let xx = temps.at(i).at(0)
    let yy = temps.at(i).at(1)
    let tx = temps.at(i).at(2)
    let ty = temps.at(i).at(3)
    let anchor = temps.at(i).at(4)
    draw.line(P(xx, yy), P(tx, ty), stroke: 1.4pt)
    draw.content(P(tx, ty), text(size: fs(21))[#(temps.at(i).at(5))], anchor: anchor)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(852, 1211), fill: white, stroke: none)

  shields(
    (240, 400, 565), 60, 360, 155,
    ((0, 240), (2, 285)),
    (
      (165, 240, 120, 250, "east", $100°"C"$),
      (585, 285, 650, 190, "west", $0°"C"$),
    ),
  )
  shields(
    (240, 400, 520, 650), 520, 810, 720,
    ((0, 600), (3, 545)),
    (
      (150, 600, 110, 500, "east", $100°"C"$),
      (680, 545, 750, 490, "west", $0°"C"$),
    ),
  )
})
