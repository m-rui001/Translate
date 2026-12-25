// 图 15.23：矩形声腔的物理长度 L（左）与含端部修正的有效长度 L_eff（右）
#set page(width: 14cm, height: 2.34cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 14pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1118
#let H = 187
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let grayh = luma(170)

// 尺寸标注：两端竖线 + 带箭头的水平线 + 中间文字
#let dim(x0, x1, y, lab) = {
  draw.line(P(x0, y), P(x0, y - 22), stroke: 1.6pt + ink)
  draw.line(P(x1, y), P(x1, y - 22), stroke: 1.6pt + ink)
  draw.line(P(x0, y), P((x0 + x1) / 2 - 34, y), stroke: 1.4pt + ink)
  draw.line(P((x0 + x1) / 2 + 34, y), P(x1, y), stroke: 1.4pt + ink)
  draw.line(P(x0, y), P(x0 + 16, y - 6), stroke: 1.4pt + ink)
  draw.line(P(x0, y), P(x0 + 16, y + 6), stroke: 1.4pt + ink)
  draw.line(P(x1, y), P(x1 - 16, y - 6), stroke: 1.4pt + ink)
  draw.line(P(x1, y), P(x1 - 16, y + 6), stroke: 1.4pt + ink)
  draw.content(P((x0 + x1) / 2, y), anchor: "center", text(size: 17pt, fill: ink)[#lab])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左图：物理长度 L
  draw.rect(P(8, 5), P(506, 120), stroke: 3.5pt + ink)
  draw.rect(P(12, 74), P(38, 112), fill: grayh, stroke: 1.4pt + ink)
  dim(8, 506, 158, [L])
  // 右图：有效长度 L_eff
  draw.rect(P(600, 5), P(1110, 120), stroke: 3.5pt + ink)
  draw.rect(P(600, 8), P(616, 118), fill: grayh, stroke: 1.4pt + ink)
  dim(600, 1110, 158, [L$sub["eff"]$])
})
