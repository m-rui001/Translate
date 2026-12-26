// =====================================================================
// 图 6.7 —— 试件分段（4-2-3-1-4）与段间传感元件布置 (a)(b)
// 原图：figures/fig06-07.png（997×236）
// 说明：浅灰底为夹持/间隙区，灰色竖条为传感元件，黑色细竖条为敏感栅；
//       (a) 分段侧面为曲面（凹/凸），(b) 为直边；两幅子图等宽并排。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 997
#let H = 236
#let wcm = 15.0
#let u = wcm / W
// 水平方向按子图比例缩放（局部坐标系宽 574，映射到原图 439px 的面板宽）
#let P(x, y, ox: 0.0, sx: 1.0) = ((ox + x * sx) * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 传感元件（灰竖条 + 黑敏感栅）
#let sensor(cx, y0, y1, ox, sx) = {
  draw.rect(P(cx - 11, y0 + 30, ox: ox, sx: sx), P(cx + 11, y1 - 30, ox: ox, sx: sx), fill: rgb("#b0b0b0"), stroke: none)
  draw.rect(P(cx - 3, y0 + 46, ox: ox, sx: sx), P(cx - 1, y1 - 46, ox: ox, sx: sx), fill: rgb("#333333"), stroke: none)
  draw.rect(P(cx + 1, y0 + 46, ox: ox, sx: sx), P(cx + 3, y1 - 46, ox: ox, sx: sx), fill: rgb("#333333"), stroke: none)
}
// 带曲边的矩形分段：curve = 0 直边，>0 凹/凸
#let segment(x0, x1, y0, y1, curve: 0, label: "1", ox: 0.0, sx: 1.0) = {
  let ym = (y0 + y1) / 2
  let pts = ()
  // 上边
  pts.push((x0, y0))
  pts.push((x1, y0))
  // 右边
  let n = 12
  for i in range(1, n + 1) {
    let t = i / n
    pts.push((x1 + curve * calc.sin(t * 180deg), y0 + (y1 - y0) * t))
  }
  // 下边
  pts.push((x0, y1))
  // 左边
  for i in range(1, n) {
    let t = i / n
    pts.push((x0 + curve * calc.sin(t * 180deg), y1 - (y1 - y0) * t))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1), ox: ox, sx: sx)), close: true, fill: white, stroke: st(1.2pt, black))
  txt(ox + (x0 + x1) / 2 * sx, ym, label, size: 14pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let y0 = 34
  let y1 = 186
  let sx = 0.765

  // ============ (a) 曲边分段 ============
  let oxa = 7.5
  // 底灰间隙带（贯穿整组）
  let gaps = ((74, 118), (204, 252), (336, 378), (458, 486))
  for (gx0, gx1) in gaps {
    draw.rect(P(gx0, y0, ox: oxa, sx: sx), P(gx1, y1, ox: oxa, sx: sx), fill: rgb("#dcdcdc"), stroke: none)
  }
  // 五个分段：4, 2, 3, 1, 4
  let segs = ((14, 96, -20, "4"), (118, 208, 28, "2"), (252, 344, -26, "3"),
    (378, 466, 24, "1"), (486, 560, -22, "4"))
  for (x0, x1, cv, lab) in segs {
    segment(x0, x1, y0, y1, curve: cv / 2, label: lab, ox: oxa, sx: sx)
  }
  // 传感元件
  for (gx0, gx1) in gaps {
    sensor((gx0 + gx1) / 2, y0, y1, oxa, sx)
  }
  // 外框 (a)
  draw.rect(P(2, y0 - 1, ox: oxa, sx: sx), P(576, y1 + 1, ox: oxa, sx: sx), fill: none, stroke: st(1pt, black))
  txt(oxa + 289 * sx, 214, [(a)], size: 13pt)

  // ============ (b) 直边分段 ============
  let oxb = 545.5
  let gapsb = ((74, 118), (204, 252), (336, 378), (458, 486))
  for (gx0, gx1) in gapsb {
    draw.rect(P(gx0, y0, ox: oxb, sx: sx), P(gx1, y1, ox: oxb, sx: sx), fill: rgb("#dcdcdc"), stroke: none)
  }
  let segsb = ((14, 96, "4"), (118, 208, "2"), (252, 344, "3"), (378, 466, "1"), (486, 560, "4"))
  for (x0, x1, lab) in segsb {
    segment(x0, x1, y0, y1, curve: 0, label: lab, ox: oxb, sx: sx)
  }
  for (gx0, gx1) in gapsb {
    sensor((gx0 + gx1) / 2, y0, y1, oxb, sx)
  }
  draw.rect(P(2, y0 - 1, ox: oxb, sx: sx), P(576, y1 + 1, ox: oxb, sx: sx), fill: none, stroke: st(1pt, black))
  txt(oxb + 289 * sx, 214, [(b)], size: 13pt)
})
