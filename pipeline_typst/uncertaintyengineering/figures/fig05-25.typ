// =====================================================================
// 图 5.25 —— 压坯相对密度三维网格分布：(a) 实验/初始分布，(b) 模拟云图
// 原图：figures/fig05-25.png（772×449）
// 说明：三维块体以线框 + 灰度带示意近似（定性重绘）；
//       右侧为 1.00→0.88 灰度色标与“相对密度 D”标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 772
#let H = 449
#let wcm = 12.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 6.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)

// 三维网格块：dx 为顶部/侧面偏移
#let gridbox(ox, oy, fw, fh, dx, dy, ncol: 16, nrow: 22, shade: none, lines: 0.3pt) = {
  // 三个面：正面 (ox,oy)-(ox+fw,oy+fh)，顶面偏移 (dx,-dy)，右侧面
  let fx0 = ox
  let fy0 = oy + dy
  let fx1 = ox + fw
  let fy1 = oy + dy + fh
  // 顶面
  draw.line(P(fx0, fy0), P(fx0 + dx, fy0 - dy), P(fx1 + dx, fy0 - dy), P(fx1, fy0), close: true,
    fill: if shade == none { rgb("#d9d9d9") } else { shade.at(0) }, stroke: st(lines, rgb("#444444")))
  // 右侧面
  draw.line(P(fx1, fy0), P(fx1 + dx, fy0 - dy), P(fx1 + dx, fy1 - dy), P(fx1, fy1), close: true,
    fill: if shade == none { rgb("#c4c4c4") } else { shade.at(1) }, stroke: st(lines, rgb("#444444")))
  // 正面
  draw.rect(P(fx0, fy0), P(fx1, fy1), fill: if shade == none { rgb("#efefef") } else { shade.at(2) },
    stroke: st(lines, rgb("#444444")))
  // 顶面网格线
  for i in range(1, ncol) {
    let t = i / ncol
    draw.line(P(fx0 + dx * t, fy0 - dy * t), P(fx1 + dx * t, fy0 - dy * t), stroke: st(0.22pt, rgb("#555555")))
  }
  for j in range(1, 5) {
    let t = j / 5
    draw.line(P(fx0 + dx * t, fy0 - dy * t), P(fx1 + dx * t, fy0 - dy * t),
      stroke: st(0.35pt, rgb("#333333")))
  }
  // 正面竖线（略带放射状透视）
  for i in range(1, ncol) {
    let t = i / ncol
    draw.line(P(fx0 + (fx1 - fx0) * t, fy0), P(fx0 + (fx1 - fx0) * t * 0.98, fy1), stroke: st(0.22pt, rgb("#555555")))
  }
  // 正面横线（带一点弧度）
  for j in range(1, nrow) {
    let t = j / nrow
    let yy = fy0 + (fy1 - fy0) * t
    draw.line(P(fx0, yy), P(fx0 + fw * 0.5, yy + 2), P(fx1, yy), stroke: st(0.28pt, rgb("#444444")))
  }
  // 侧面竖线
  for i in range(1, 5) {
    let t = i / 5
    draw.line(P(fx1 + dx * t, fy0 - dy * t), P(fx1 + dx * t, fy1 - dy * t), stroke: st(0.24pt, rgb("#444444")))
  }
  for j in range(1, nrow) {
    let t = j / nrow
    let yy = fy0 + (fy1 - fy0) * t
    draw.line(P(fx1, yy), P(fx1 + dx, yy - dy), stroke: st(0.24pt, rgb("#444444")))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 左图：均匀浅灰网格块 ============
  // 正面自上而下渐暗的密横纹（近似原图）
  draw.line(P(52, 118), P(68, 42), P(236, 42), P(236, 124), close: true, fill: rgb("#e6e6e6"), stroke: none)
  draw.line(P(236, 124), P(304, 66), P(304, 300), P(236, 372), close: true, fill: rgb("#c8c8c8"), stroke: none)
  draw.rect(P(52, 124), P(236, 372), fill: rgb("#efefef"), stroke: none)
  gridbox(52, 118, 184, 254, 68, 82, ncol: 14, nrow: 26, lines: 0.32pt)
  // 正面下半部加深（原始实验图的深纹）
  for j in range(15, 26) {
    let t = j / 26
    let yy = 124 + 248 * t
    draw.line(P(53, yy), P(235, yy + 1), stroke: st(0.9pt, rgb("#8a8a8a")))
  }
  txt(160, 420, [(a)], size: 11pt)

  // ============ (b) 右图：相对密度云带 ============
  // 先用灰度带绘云图区域（正面+顶面+侧面）
  // 顶面（浅）
  draw.line(P(366, 118), P(382, 42), P(548, 42), P(548, 124), close: true, fill: rgb("#ededed"), stroke: none)
  // 顶面局部稍深块
  draw.line(P(400, 118), P(416, 42), P(470, 42), P(470, 118), close: true, fill: rgb("#d0d0d0"), stroke: none)
  // 侧面（较深，自上而下加深）
  draw.line(P(548, 124), P(616, 66), P(616, 250), P(548, 300), close: true, fill: rgb("#8f8f8f"), stroke: none)
  // 正面：水平灰带（由浅到深 + 斜向过渡）
  let ybands = (124, 168, 206, 236, 262, 288, 312, 336, 372)
  let gvals = (238, 226, 208, 182, 150, 118, 88, 62)
  for k in range(8) {
    let ya = ybands.at(k)
    let yb = ybands.at(k + 1)
    let g = gvals.at(k)
    // 带状边界带波浪（左低右高）
    draw.line(P(366, ya), P(440, ya - 8), P(548, ya), P(548, yb), P(440, yb - 8), P(366, yb), close: true,
      fill: rgb(g, g, g), stroke: none)
  }
  gridbox(366, 118, 182, 254, 68, 82, ncol: 14, nrow: 26, shade: none, lines: 0.3pt)
  txt(470, 420, [(b)], size: 11pt)

  // ============ 灰度色标 ============
  let bx0 = 668
  let bx1 = 696
  let by0 = 26
  let by1 = 330
  let ticks = ("1.00", "0.98", "0.96", "0.94", "0.92", "0.90", "0.88")
  for k in range(6) {
    let ya = by0 + k * (by1 - by0) / 6
    let yb = by0 + (k + 1) * (by1 - by0) / 6
    let g = int(34 + (1 - k / 6) * 210)
    draw.rect(P(bx0, ya), P(bx1, yb), fill: rgb(g, g, g), stroke: none)
  }
  draw.rect(P(bx0, by0), P(bx1, by1), fill: none, stroke: st(0.5pt, rgb("#666666")))
  for (k, v) in ticks.enumerate() {
    let yy = by0 + k * (by1 - by0) / 6
    txt(bx1 + 14, yy, v, size: 9pt, anchor: "west")
  }
  txt(684, 372, [相对密度], size: 10.5pt)
  txt(736, 372, [$D$], size: 12pt, style: "italic")
})
