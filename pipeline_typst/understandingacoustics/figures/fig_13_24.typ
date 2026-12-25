// 图 13.24：扬声器激励矩形波导中的 (0,0) 模与 (0,1) 模（声压符号与波导高度 b）
#set page(width: 14cm, height: 2.60cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1113
#let H = 207
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let blue = rgb("#2f4f8f")

// 单侧（振荡器—放大器—扬声器—波导）绘制
#let chain(xoff, mode) = {
  // 方框振荡器与放大器
  draw.rect(P(xoff + 26, 112), P(xoff + 64, 200), stroke: 2pt + luma(80))
  draw.rect(P(xoff + 104, 108), P(xoff + 142, 200), stroke: 2pt + luma(80))
  draw.line(P(xoff + 64, 156), P(xoff + 104, 156), stroke: 2pt + luma(80))
  draw.content(P(xoff + 46, 46), anchor: "center", text(size: 15pt, fill: ink)[振荡器])
  draw.content(P(xoff + 124, 46), anchor: "center", text(size: 15pt, fill: ink)[放大器])
  // 扬声器连线与四个入射箭头
  draw.line(P(xoff + 142, 150), P(xoff + 176, 150), stroke: 1.6pt + ink)
  for dy in (-32, -12, 10, 30) {
    draw.line(P(xoff + 178, 152), P(xoff + 242, 152 + dy * 1.6), stroke: 1.4pt + ink)
    draw.line(P(xoff + 242, 152 + dy * 1.6), P(xoff + 230, 152 + dy * 1.6 - 4), stroke: 1.4pt + ink)
    draw.line(P(xoff + 242, 152 + dy * 1.6), P(xoff + 230, 152 + dy * 1.6 + 4), stroke: 1.4pt + ink)
  }
  // 波导（透视长方体）
  draw.line(P(xoff + 272, 78), P(xoff + 332, 60), P(xoff + 592, 60), P(xoff + 592, 190), P(xoff + 532, 205), P(xoff + 272, 205), close: true, stroke: 2pt + ink)
  draw.line(P(xoff + 272, 78), P(xoff + 272, 205), stroke: 2pt + ink)
  draw.line(P(xoff + 272, 78), P(xoff + 532, 78), stroke: 2pt + ink)
  draw.line(P(xoff + 532, 78), P(xoff + 532, 205), stroke: 2pt + ink)
  draw.line(P(xoff + 332, 60), P(xoff + 332, 190), stroke: 1.4pt + ink)
  draw.line(P(xoff + 532, 205), P(xoff + 592, 190), stroke: 2pt + ink)
  draw.line(P(xoff + 332, 190), P(xoff + 592, 190), stroke: 1.4pt + ink)
  // 波前虚线弧（模截面）
  for k in range(0, 3) {
    let xb = xoff + 352 + k * 80
    for j in range(0, 8) {
      let y = 70 + j * 16
      draw.line(P(xb + 6 * calc.sin(j * 40deg), y), P(xb + 10 + 6 * calc.sin(j * 40deg), y + 6), stroke: 0.8pt + luma(130))
    }
  }
  // 声压符号
  if mode == "00" {
    draw.content(P(xoff + 346, 124), anchor: "center", text(size: 18pt, fill: ink)[+])
    draw.content(P(xoff + 346, 178), anchor: "center", text(size: 18pt, fill: ink)[+])
    draw.content(P(xoff + 250, 30), anchor: "center", text(size: 20pt, fill: ink)[(0,0) 模态])
  } else {
    for (dx, y) in ((54, 124), (54, 178), (258, 124), (258, 178)) {
      draw.content(P(xoff + 346 + dx, y), anchor: "center", text(size: 18pt, fill: ink, font: "Arial")[+])
      draw.content(P(xoff + 346 + dx, y + 54), anchor: "center", text(size: 18pt, fill: ink, font: "Arial")[-])
    }
    draw.content(P(xoff + 346, 124), anchor: "center", text(size: 18pt, fill: ink)[+])
    draw.content(P(xoff + 346, 178), anchor: "center", text(size: 18pt, fill: ink)[-])
    draw.content(P(xoff + 250, 30), anchor: "center", text(size: 20pt, fill: ink)[(0,1) 模态])
  }
  // 高度 b 尺寸箭头
  draw.line(P(xoff + 606, 86), P(xoff + 606, 182), stroke: 1.4pt + ink)
  draw.line(P(xoff + 606, 86), P(xoff + 599, 100), stroke: 1.4pt + ink)
  draw.line(P(xoff + 606, 86), P(xoff + 613, 100), stroke: 1.4pt + ink)
  draw.line(P(xoff + 606, 182), P(xoff + 599, 168), stroke: 1.4pt + ink)
  draw.line(P(xoff + 606, 182), P(xoff + 613, 168), stroke: 1.4pt + ink)
  draw.content(P(xoff + 624, 138), anchor: "center", text(size: 20pt, style: "italic", fill: ink)[b])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  chain(0, "00")
  chain(570, "01")
  // 右侧带箭头的引线
  draw.line(P(430, 72), P(420, 96), stroke: 1.2pt + ink)
  draw.line(P(430, 72), P(440, 96), stroke: 1.2pt + ink)
})
