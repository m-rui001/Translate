// 图 9.1  弯曲磁极轮廓：左/中/右三幅（原书 Fig. 2、3、4 扫描图重绘）
// 斜线阴影表示磁轭/磁极截面，10 为束流孔径，11/11' 为极面，12 为外轭
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 4.83cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt)
#let W = 1063
#let H = 367
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)

// 在矩形区域内画 45° 斜线阴影（x+y=c 裁剪到矩形）
#let hatch(x0, y0, x1, y1, step: 11) = {
  let dy = y1 - y0
  let n = int(((x1 - x0) + dy) / step)
  for k in range(n + 1) {
    let c = x0 - dy + k * step
    let xa = calc.max(x0, c - y1)
    let ya = c - xa
    let xb = calc.min(x1, c - y0)
    let yb = c - xb
    if xa < xb { draw.line(P(xa, ya), P(xb, yb), stroke: 0.35pt) }
  }
}

// 单幅磁极面板；variant 区分原书 Fig.2/3/4 的极面细节
#let panel(ox, variant, label) = {
  let x0 = ox + 8
  let x1 = ox + 318
  let y0 = 44
  let y1 = 300
  let xa = ox + 90
  // 外框与左侧回轭
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.7pt), fill: white)
  draw.line(P(xa, y0), P(xa, y1), stroke: (paint: black, thickness: 0.5pt))
  // 磁极区阴影
  hatch(xa, y0, x1, y1)
  // 磁极体内的两个凹槽（白区）：左长槽
  draw.rect(P(ox + 118, 86), P(ox + 192, 282), stroke: (paint: black, thickness: 0.6pt), fill: white)
  // 右槽：上下两段，中间留出圆弧极头
  draw.line(P(ox + 207, 86), P(ox + 272, 86), P(ox + 272, 142), P(ox + 246, 160), P(ox + 214, 160), P(ox + 207, 142), close: true, stroke: (paint: black, thickness: 0.6pt), fill: white)
  draw.line(P(ox + 207, 228), P(ox + 214, 212), P(ox + 246, 212), P(ox + 272, 230), P(ox + 272, 282), P(ox + 207, 282), close: true, stroke: (paint: black, thickness: 0.6pt), fill: white)
  // 孔径（圆"10"）与极头
  draw.circle(P(ox + 196, if variant == 1 { 184 } else { 186 }), radius: 26 * u, stroke: (paint: black, thickness: 0.7pt), fill: white)
  if variant == 2 {
    // Fig.3：孔径左上/下方极面加斜边
    draw.line(P(ox + 207, 152), P(ox + 226, 170), stroke: 0.5pt)
    draw.line(P(ox + 207, 220), P(ox + 226, 202), stroke: 0.5pt)
  }
  if variant == 3 {
    // Fig.4：右槽呈 V 形张开的极面
    draw.line(P(ox + 272, 142), P(ox + 232, 176), stroke: 0.5pt)
    draw.line(P(ox + 272, 228), P(ox + 232, 198), stroke: 0.5pt)
  }
  // 标注 12 / 11 / 10 / 11'
  draw.content(P(ox + 292, 20), anchor: "center", text(6.5pt)[$12$])
  draw.content(P(ox + 245, 118), anchor: "center", text(6.5pt)[$11$])
  draw.content(P(ox + 229, 184), anchor: "west", text(6.5pt)[$10$])
  draw.content(P(ox + 238, 252), anchor: "west", text(6.5pt)[$11'$])
  // 图号（斜体草书风格）
  draw.content(P(ox + 165, 336), anchor: "center", text(9pt, style: "italic")[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(0, 1, [图 2])
  panel(356, 2, [图 3])
  panel(716, 3, [图 4])
})
