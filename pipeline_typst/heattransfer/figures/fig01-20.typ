// =====================================================================
// 图 1.20 —— 带内热源/对流边界的平壁导热与对流组合
// 原图：figures/fig01-20.png（675×302 px）
// 标注：k = 2 W/m·K，h = 3 W/m²K，T∞ = 100°C
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let Hpx = 302
#let u = W / 675
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(675, 302), fill: white, stroke: none)

  // 剖面线填充的壁体区域（矩形）
  let x0 = 185
  let x1 = 460
  let y0 = 60
  let y1 = 275
  // 斜线填充
  for i in range(-4, 17) {
    let xa = x0 + i * 30
    let xb = xa + (y1 - y0)
    // 裁剪到矩形内
    let xstart = calc.max(x0, xa)
    let ystart = y0 + (xstart - xa)
    let xend = calc.min(x1, xb)
    let yend = y0 + (xend - xa)
    if xend > xstart {
      draw.line(P(xstart, ystart), P(xend, yend), stroke: 1.2pt)
    }
  }
  // 上下边线
  draw.line(P(x0, y0), P(x1, y0), stroke: 2.2pt)
  draw.line(P(x0, y1), P(x1, y1), stroke: 2.2pt)
  // 左右表面（粗竖线）
  draw.line(P(x0, y0), P(x0, y1), stroke: 4.5pt)
  draw.line(P(x1, y0), P(x1, y1), stroke: 4.5pt)

  // 壁内热导率文字（白底小框）
  draw.rect(P(x0 + 18, y0 + 15), P(x1 - 20, y0 + 55), fill: white, stroke: none)
  draw.content(P(x0 + 130, y0 + 35), text(size: fs(26))[$k = 2 thin W \\/ m dot K$], anchor: "center")

  // 左侧温度引出点与引线
  draw.circle(P(x0, 155), radius: 8 * u * 1cm, fill: black, stroke: none)
  draw.line(P(x0 - 8, 155), P(115, 190), stroke: 1.6pt)
  draw.content(P(110, 190), text(size: fs(26))[$T_infinity = 100 °"C"$], anchor: "east")

  // 右侧对流系数（竖排）
  draw.content(P(x1 + 30, 170), rotate(-90deg, reflow: true, text(size: fs(26))[$overline(h) = 3 thin W \\/ m^2 K$]), anchor: "center")
})
