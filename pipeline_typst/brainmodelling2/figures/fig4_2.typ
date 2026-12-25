// 图 4.2  （A）理想化三维颅腔几何；（B）由 fTetWild 生成的多域网格
#set page(width: 12cm, height: 6.58cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PXW = 728
#let PXH = 399
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 面板 A：理想化几何
#let panel-a(cx, cy) = {
  // 外层灰色颅腔壳
  draw.circle(P(cx + 5, cy + 6), radius: 122 * u, fill: rgb(150, 150, 150), stroke: none)
  draw.circle(P(cx, cy), radius: 122 * u, fill: rgb(205, 205, 205), stroke: (paint: rgb(120, 120, 120), thickness: 0.8pt))
  draw.circle(P(cx - 35, cy - 40), radius: 70 * u, fill: rgb(230, 230, 230).transparentize(30%), stroke: none)
  // 内层蓝色脑实质（半透明）
  draw.circle(P(cx, cy), radius: 88 * u, fill: rgb(80, 150, 220).transparentize(35%), stroke: (paint: rgb(45, 100, 170), thickness: 0.9pt))
  draw.circle(P(cx - 28, cy - 32), radius: 40 * u, fill: rgb(160, 205, 245).transparentize(55%), stroke: none)
  // 中央脑室（红紫色）+ 导水管
  draw.circle(P(cx, cy + 4), radius: 34 * u, fill: rgb(190, 70, 130).transparentize(15%), stroke: (paint: rgb(130, 30, 80), thickness: 0.9pt))
  draw.line(P(cx - 6, cy + 32), P(cx - 18, cy + 105), stroke: (paint: rgb(210, 45, 70), thickness: 9 * u * 28.3465 * 1pt))
  // 颈部（灰色圆柱 + 蓝色芯）
  draw.line(P(cx - 52, cy + 106), P(cx - 72, cy + 165), P(cx + 30, cy + 172), P(cx + 42, cy + 108), close: true,
    fill: rgb(185, 185, 185), stroke: (paint: rgb(110, 110, 110), thickness: 0.8pt))
  draw.line(P(cx - 18, cy + 106), P(cx - 28, cy + 165), P(cx + 10, cy + 168), P(cx + 14, cy + 108), close: true,
    fill: rgb(90, 155, 220), stroke: none)
}

// 面板 B：四面体网格版本
#let panel-b(cx, cy) = {
  // 外层紫色壳
  draw.circle(P(cx + 5, cy + 6), radius: 122 * u, fill: rgb(120, 80, 170), stroke: none)
  draw.circle(P(cx, cy), radius: 122 * u, fill: rgb(170, 130, 215), stroke: (paint: rgb(90, 50, 140), thickness: 0.8pt))
  // 青色内部网格
  draw.circle(P(cx, cy), radius: 90 * u, fill: rgb(110, 195, 190), stroke: (paint: rgb(40, 110, 115), thickness: 0.9pt))
  // 网格线（随机三角形弦）
  for k in range(16) {
    let a1 = k * 37deg
    let a2 = k * 37deg + 115deg
    let r1 = (25 + calc.rem(k * 13, 60)) * u
    let r2 = (30 + calc.rem(k * 19, 55)) * u
    draw.line(P(cx + r1 * calc.cos(a1), cy + r1 * calc.sin(a1)),
              P(cx + r2 * calc.cos(a2), cy + r2 * calc.sin(a2)),
              stroke: (paint: rgb(35, 105, 110), thickness: 0.45pt))
  }
  // 中央黄色球（脑室）
  draw.circle(P(cx, cy + 4), radius: 34 * u, fill: rgb(240, 205, 70), stroke: (paint: rgb(160, 120, 20), thickness: 0.8pt))
  // 绿色导水管
  draw.line(P(cx - 6, cy + 32), P(cx - 18, cy + 105), stroke: (paint: rgb(50, 170, 80), thickness: 9 * u * 28.3465 * 1pt))
  // 颈部（青色网格 + 黄色芯）
  draw.line(P(cx - 52, cy + 106), P(cx - 72, cy + 165), P(cx + 30, cy + 172), P(cx + 42, cy + 108), close: true,
    fill: rgb(90, 175, 170), stroke: (paint: rgb(30, 100, 105), thickness: 0.8pt))
  for k in range(5) {
    draw.line(P(cx - 50 + k * 12, cy + 108), P(cx - 60 + k * 14, cy + 167), stroke: (paint: rgb(30, 100, 105), thickness: 0.4pt))
    draw.line(P(cx - 55 + k * 13, cy + 120 + k * 8), P(cx + 22 + k * 3, cy + 122 + k * 8), stroke: (paint: rgb(30, 100, 105), thickness: 0.4pt))
  }
  draw.line(P(cx - 18, cy + 106), P(cx - 28, cy + 165), P(cx + 10, cy + 168), P(cx + 14, cy + 108), close: true,
    fill: rgb(240, 210, 80), stroke: none)
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)
  panel-a(180, 185)
  panel-b(545, 185)
  content(P(28, 32), text(size: fs(38), weight: "bold")[A])
  content(P(392, 32), text(size: fs(38), weight: "bold")[B])
})
