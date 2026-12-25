// =====================================================================
// 图 2.22 —— 方形平板的尺寸与对流换热边界
// 原图：figures/fig02-22.png（1008×918 px）
// 尺寸：100 cm × 100 cm × 10 cm；h̄ = 20 W/m²K；T∞ = 25°C
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 918
#let u = W / 1008
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1008, 918), fill: white, stroke: none)

  // 平板前表面矩形
  let fx0 = 340
  let fx1 = 620
  let fy0 = 225
  let fy1 = 815
  // 后表面（向右上偏移）
  let ox = 235
  let oy = -215

  // 前表面
  draw.rect(P(fx0, fy0), P(fx1, fy1), fill: white, stroke: 2.2pt)
  // 后表面（虚线）
  draw.line(P(fx0 + ox, fy0 + oy), P(fx1 + ox, fy0 + oy), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  draw.line(P(fx1 + ox, fy0 + oy), P(fx1 + ox, fy1 + oy), stroke: 2.2pt)
  draw.line(P(fx0 + ox, fy1 + oy), P(fx1 + ox, fy1 + oy), stroke: 2.2pt)
  draw.line(P(fx0 + ox, fy0 + oy), P(fx0 + ox, fy1 + oy), stroke: 2.2pt)
  // 顶面连接
  draw.line(P(fx0, fy0), P(fx0 + ox, fy0 + oy), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  draw.line(P(fx1, fy0), P(fx1 + ox, fy0 + oy), stroke: 2.2pt)
  // 底面连接
  draw.line(P(fx0, fy1), P(fx0 + ox, fy1 + oy), stroke: 2.2pt)
  draw.line(P(fx1, fy1), P(fx1 + ox, fy1 + oy), stroke: 2.2pt)
  // 左侧隐藏边
  draw.line(P(fx0, fy0), P(fx0, fy1), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))

  // 左下角阴影斜线（局部）
  for i in range(4) {
    draw.line(P(fx0 + 35 + i * 12, fy1 - 120), P(fx0 + 60 + i * 12, fy1 - 20), stroke: 1.2pt)
  }

  // 尺寸标注：厚度 10 cm
  draw.line(P(fx0 - 10, fy1 - 100), P(fx0 + 5, fy1 - 100), stroke: 1.4pt)
  draw.line(P(fx0 - 10, fy1 - 100), P(fx0 + 65, fy1 - 100), stroke: 1.4pt)
  draw.line(P(fx0 + 5, fy1 - 100), P(fx0 + 22, fy1 - 108), stroke: 1.4pt)
  draw.line(P(fx0 + 5, fy1 - 100), P(fx0 + 22, fy1 - 92), stroke: 1.4pt)
  draw.line(P(fx0 - 10, fy1 - 100), P(fx0 + 7, fy1 - 92), stroke: 1.4pt)
  draw.line(P(fx0 - 10, fy1 - 100), P(fx0 + 7, fy1 - 108), stroke: 1.4pt)
  draw.content(P(fx0 + 95, fy1 - 100), text(size: fs(22))[10 cm], anchor: "west")

  // 高度 100 cm（左侧竖直双箭头）
  draw.line(P(270, fy0), P(270, fy1), stroke: 1.6pt)
  draw.line(P(270, fy0), P(262, fy0 + 20), stroke: 1.6pt)
  draw.line(P(270, fy0), P(278, fy0 + 20), stroke: 1.6pt)
  draw.line(P(270, fy1), P(262, fy1 - 20), stroke: 1.6pt)
  draw.line(P(270, fy1), P(278, fy1 - 20), stroke: 1.6pt)
  draw.content(P(210, (fy0 + fy1) / 2), text(size: fs(22))[100 cm], anchor: "center")

  // 深度 100 cm（底部斜向双箭头）
  draw.line(P(fx0 + 10, fy1 + 40), P(fx1 + ox, fy1 + oy + 40), stroke: 1.6pt)
  draw.line(P(fx0 + 10, fy1 + 40), P(fx0 + 10, fy1 - 5), stroke: 1.2pt)
  draw.line(P(fx1 + ox, fy1 + oy + 40), P(fx1 + ox, fy1 + oy - 5), stroke: 1.2pt)
  draw.content(P(760, 680), text(size: fs(22))[100 cm], anchor: "center")

  // 右侧标注
  draw.circle(P(890, 320), radius: 5 * u * 1cm, fill: black, stroke: none)
  draw.line(P(890, 320), P(980, 250), stroke: 1.4pt)
  draw.line(P(980, 250), P(1000, 250), stroke: 1.4pt)
  draw.content(P(760, 250), text(size: fs(23))[$overline(h) = 20 thin "W/m"^2 K$], anchor: "west")
  draw.content(P(880, 565), text(size: fs(22))[$(T_infinity = 25 °"C")$], anchor: "center")
})
