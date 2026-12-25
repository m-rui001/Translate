// ============================================================
// 图 48-6：SmoothBias = 0.5 的粗糙度映射曲线（849×538 像素）
// 横轴 Roughness IN、纵轴 Roughness OUT；曲线为 S 形平滑偏置。
// ============================================================
#set page(width: 849pt, height: 538pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(30, 100, 170)

#let curve(t) = {
  // SmoothBias(t, 0.5)：2t² (t<0.5) 或 1-2(1-t)²
  if t < 0.5 { 2 * t * t } else { 1 - 2 * (1 - t) * (1 - t) }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 538), fill: white, stroke: none)
  let x0 = 202
  let x1 = 716
  let y0 = 440
  let y1 = 42
  // 网格
  for i in range(6) {
    let t = i / 5
    let x = x0 + (x1 - x0) * t
    let y = y0 - (y0 - y1) * t
    draw.line(P(x, y0), P(x, y1), stroke: 0.9pt + rgb(200, 200, 200))
    draw.line(P(x0, y), P(x1, y), stroke: 0.9pt + rgb(200, 200, 200))
    draw.line(P(x, y0), P(x, y0 + 7), stroke: 1.2pt + black)
    draw.line(P(x0 - 7, y), P(x0, y), stroke: 1.2pt + black)
    draw.content(P(x, y0 + 16), anchor: "center", text(size: 15pt)[#t])
    draw.content(P(x0 - 12, y), anchor: "east", text(size: 15pt)[#t])
  }
  // 边框与曲线
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: 1.2pt + black)
  let pts = ()
  for i in range(121) {
    let t = i / 120
    let v = curve(t)
    pts.push(P(x0 + (x1 - x0) * t, y0 - (y0 - y1) * v))
  }
  draw.line(..pts, stroke: 2.6pt + blue)
  // 标题与轴标
  draw.content(P((x0 + x1) / 2, 24), anchor: "center", text(size: 18pt)[SmoothBias = 0.5])
  draw.content(P((x0 + x1) / 2, 505), anchor: "center", text(size: 18pt)[粗糙度输入])
  draw.content(P(126, (y0 + y1) / 2), anchor: "center", rotate(-90deg, reflow: true, text(size: 18pt)[粗糙度输出]))
  // 底部绿色分隔线
  draw.line(P(16, 525), P(832, 525), stroke: 4pt + rgb(0, 71, 49))
})
