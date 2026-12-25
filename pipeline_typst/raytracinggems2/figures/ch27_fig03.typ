// ============================================================
// 图 27-3：光线与包围盒、圆柱体求交示意（849×347 像素）
// 左侧白线框立方体（一面橙色半透明），中间黄色射线（带箭头）穿过，
// 右侧为浅蓝圆柱体（顶面椭圆）。
// ============================================================
#set page(width: 849pt, height: 347pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let ellipse(pos, radius: (1, 1), fill: none, stroke: none) = {
  let (cx, cy) = pos
  let (rx, ry) = radius
  let pts = ()
  for i in range(40) {
    let a = i * 9deg
    pts.push((cx + calc.cos(a) * rx, cy + calc.sin(a) * ry))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
#let orange = rgb(245, 195, 120)
#let lblue = rgb(150, 205, 235)
#let dblue = rgb(80, 150, 190)
#let yellow = rgb(235, 205, 70)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 347), fill: white, stroke: none)

  // ---------- 左侧：线框立方体 ----------
  // 前面（正方形）
  let fx = 330; let fy = 110; let fs = 130
  // 前面橙色半透明面
  draw.rect(P(fx, fy), P(fx + fs, fy + fs), fill: orange.transparentize(25%), stroke: 1.5pt + black)
  // 后面偏移 (dx,dy)
  let ox = 46; let oy = -34
  draw.rect(P(fx + ox, fy + oy), P(fx + ox + fs, fy + oy + fs), fill: none, stroke: 1.5pt + black)
  // 连接四角
  for (cx, cy) in ((fx, fy), (fx + fs, fy), (fx + fs, fy + fs), (fx, fy + fs)) {
    draw.line(P(cx, cy), P(cx + ox, cy + oy), stroke: 1.5pt + black)
  }

  // ---------- 右侧：浅蓝圆柱 ----------
  let cx = 695; let cy0 = 110; let cy1 = 308; let rx = 68; let ry = 20
  // 侧面矩形（近似）
  draw.rect(P(cx - rx, cy0), P(cx + rx, cy1), fill: lblue, stroke: none)
  // 顶面/底面椭圆
  ellipse(P(cx, cy0), radius: (rx, ry), fill: rgb(190, 225, 240), stroke: 1.4pt + dblue)
  ellipse(P(cx, cy1), radius: (rx, ry), fill: lblue, stroke: none)
  // 侧面轮廓
  draw.line(P(cx - rx, cy0), P(cx - rx, cy1), stroke: 1.4pt + dblue)
  draw.line(P(cx + rx, cy0), P(cx + rx, cy1), stroke: 1.4pt + dblue)
  draw.bezier(P(cx - rx, cy1), P(cx + rx, cy1), P(cx - rx, cy1 + 2 * ry), P(cx + rx, cy1 + 2 * ry), stroke: 1.4pt + dblue)

  // ---------- 黄色射线 ----------
  // 从左下穿入立方体，穿出后指向圆柱
  draw.line(P(52, 208), P(360, 250), stroke: 1.8pt + yellow)
  // 入/出点之间的线段（穿过包围盒）
  draw.line(P(360, 250), P(500, 250), stroke: 4pt + yellow.transparentize(30%))
  draw.line(P(360, 250), P(612, 250), stroke: 1.8pt + yellow, mark: (end: "stealth", scale: 0.6, fill: yellow))
  // 左端箭头（朝向盒）
  draw.line(P(140, 222), P(120, 214), stroke: 1.8pt + yellow)
  draw.line(P(140, 222), P(126, 232), stroke: 1.8pt + yellow)

  draw.line(P(14, 330), P(836, 330), stroke: 4pt + rgb(0, 71, 49))
})
