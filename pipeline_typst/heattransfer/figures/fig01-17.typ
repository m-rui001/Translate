// =====================================================================
// 图 1.17 —— 两壁面之间为真空时的辐射换热（两侧对流边界）
// 原图：figures/fig01-17.png（850×493 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 493
#let u = W / 850
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(850, 493), fill: white, stroke: none)

  // 左壁（粗竖线）
  draw.line(P(330, 120), P(330, 450), stroke: 5pt)
  // 右壁
  draw.line(P(500, 120), P(500, 450), stroke: 5pt)

  // 两侧温度与真空标注
  draw.content(P(100, 170), text(size: fs(26))[$T_infinity = 100 °"C"$], anchor: "west")
  draw.content(P(360, 160), text(size: fs(26))[真空], anchor: "west")
  draw.content(P(610, 170), text(size: fs(26))[$T_infinity = 20 °"C"$], anchor: "west")

  // 左壁面换热系数（竖排）
  draw.content(P(288, 330), rotate(-90deg, reflow: true, text(size: fs(25))[$overline(h) = 50 thin W \\/ m^2 K$]), anchor: "center")
  // 右壁面换热系数（竖排）
  draw.content(P(545, 330), rotate(-90deg, reflow: true, text(size: fs(25))[$overline(h) = 20 thin W \\/ m^2 K$]), anchor: "center")
})
