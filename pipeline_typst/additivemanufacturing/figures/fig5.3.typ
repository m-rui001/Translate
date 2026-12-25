// =====================================================================
// 图 5.3 —— 左：正交体素网格划分；右：面对齐体素网格划分
// 原图：figures/fig5.3.jpg（610×282）
// 结构：两幅相同的黑色粗曲线（四分之一圆弧），左图以正交方形体素
//       近似（阶梯状灰格+网格线），右图以贴合曲线的四边形网格近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 610
#let H = 282
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let curvest = 2.8pt + rgb("#1a2a1a")
#let cellfill = rgb("#e0e0e0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：正交体素网格 =================
  // 三个竖直矩形列（高度递增）：表示正交体素
  // 列 1（左）：2 格高（底格+上格只到底部？）
  let x1 = 8
  let x2 = 112
  let x3 = 216
  let ybase = 250
  let h1 = 100
  let h2 = 180
  let h3 = 260
  // 列 1
  draw.rect(P(x1, ybase - h1), P(x2, ybase), fill: cellfill, stroke: st(rgb("#8a8a8a"), 0.9pt))
  // 列 2
  draw.rect(P(x2, ybase - h2), P(x3, ybase), fill: cellfill, stroke: st(rgb("#8a8a8a"), 0.9pt))
  // 列 3
  draw.rect(P(x3, ybase - h3), P(x3 + 104, ybase), fill: cellfill, stroke: st(rgb("#8a8a8a"), 0.9pt))
  // 横向格线（把每列分成若干体素）
  for k in range(1, 3) {
    let y = ybase - k * 86
    if y > ybase - h1 { ln((x1, y), (x2, y), stroke: st(rgb("#8a8a8a"), 0.8pt)) }
    if y > ybase - h2 { ln((x2, y), (x3, y), stroke: st(rgb("#8a8a8a"), 0.8pt)) }
    if y > ybase - h3 { ln((x3, y), (x3 + 104, y), stroke: st(rgb("#8a8a8a"), 0.8pt)) }
  }
  // 曲线（从底部 (40,250) 到右上 (320, 10)）
  let curveL = ((38, 250), (60, 210), (86, 176), (120, 142), (160, 110), (204, 82), (252, 54), (296, 30), (318, 12))
  pl(curveL, stroke: curvest)
  // 曲线顶点小点
  circle(318, 12, 3, fill: rgb("#1a2a1a"), stroke: none)

  // ================= 右：面对齐体素网格 =================
  // 右图整体矩形区域（贴体网格近似为沿曲线的四边形带 + 外侧网格）
  // 外边界：矩形 (394,8)-(592,250)；内部按曲线分成若干四边形
  let bx0 = 394
  let bx1 = 592
  let by0 = 10
  let by1 = 250
  // 灰色填充：曲线下方的“实体”区（贴体网格）
  // 右图曲线
  let curveR = ((414, 250), (436, 210), (460, 176), (492, 142), (528, 110), (562, 82), (590, 60), (592, 58))
  // 外侧网格面片：将区域用水平/竖直近似线划分（贴体）
  // 先填充四块（按曲线位置分层的灰面）
  // 用曲线下方多边形填充 + 若干分割线
  let inside = ((394, 250), (394, 194), (474, 194), (474, 140), (532, 140), (532, 94), (592, 94), (592, 250))
  pl(inside, close: true, fill: cellfill, stroke: st(rgb("#8a8a8a"), 0.9pt))
  // 贴体网格竖线 (沿曲线分段)
  // 左侧: 把 394..474 分成 3 列，右侧更细
  // 采用与曲线对齐的斜边界
  // 网格线：外框
  draw.rect(P(394, 10), P(592, 250), fill: none, stroke: st(rgb("#bdbdbd"), 0.8pt))
  // 水平分割线（与曲线相交位置）
  for (y, xa) in ((194, 394), (140, 474), (94, 532)) {
    ln((xa, y), (592, y), stroke: st(rgb("#8a8a8a"), 0.8pt))
  }
  // 竖向分割线（贴体：在每段内垂直）
  ln((446, 194), (446, 250), stroke: st(rgb("#8a8a8a"), 0.8pt))
  ln((504, 140), (504, 250), stroke: st(rgb("#8a8a8a"), 0.8pt))
  ln((552, 94), (552, 250), stroke: st(rgb("#8a8a8a"), 0.8pt))
  // 沿曲线的斜向网格边（贴体）
  pl(((394, 194), (474, 140), (532, 94), (592, 40)), stroke: st(rgb("#8a8a8a"), 0.8pt))
  // 右图曲线（粗黑）
  pl(curveR, stroke: curvest)
  circle(590, 60, 3, fill: rgb("#1a2a1a"), stroke: none)
})
