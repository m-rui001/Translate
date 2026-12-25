// 图 15.2：具有五个终端节点的回归问题决策树
#import "../fig_common.typ": *
#let W = 1381
#let H = 682
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let node(cx, cy, num, varname, pval) = {
    // 椭圆节点
    draw.circle(P(cx, cy), radius: (23 * u, 21 * u), fill: white, stroke: (paint: black, thickness: 1pt))
    // 节点上方编号小方块
    draw.rect(P(cx - 8, cy - 35), P(cx + 8, cy - 23), fill: white, stroke: (paint: black, thickness: 1pt))
    draw.content(P(cx, cy - 29), text(font: sans-font, size: 5pt, num), anchor: "center", padding: 0pt)
    draw.content(P(cx, cy - 8), text(font: sans-font, size: 5.5pt, varname), anchor: "center", padding: 0pt)
    draw.content(P(cx, cy + 7), text(font: sans-font, size: 4.5pt, pval), anchor: "center", padding: 0pt)
  }
  // 内部节点
  node(268, 32, "1", "X2", "p = 0.009")
  node(540, 152, "3", "X1", "p = 0.018")
  node(812, 278, "5", "X3", "p = 0.15")
  node(1100, 403, "7", "X4", "p = 0.45")
  // 树边与分裂条件标签
  let edge(x1, y1, x2, y2, lab, lx, ly) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 0.9pt))
    draw.content(P(lx, ly), text(font: sans-font, size: 5.5pt, lab), anchor: "center", padding: 0pt)
  }
  edge(250, 53, 100, 487, "\u{2264}7.34", 246, 92)
  edge(310, 46, 520, 132, ">7.34", 405, 88)
  edge(524, 172, 425, 487, "\u{2264}7.24", 520, 212)
  edge(586, 166, 790, 258, ">7.24", 692, 210)
  edge(800, 298, 705, 487, "\u{2264}9.25", 800, 336)
  edge(848, 292, 1078, 380, ">9.25", 972, 334)
  edge(1088, 424, 1000, 487, "\u{2264}9.04", 1036, 458)
  edge(1142, 420, 1200, 487, ">9.04", 1190, 456)
  // 五个终端节点箱线图面板
  let panels = (
    (26.0, 255.0, "节点 2（n = 2）", 6.75, 7.25, 7.05, 6.72, 7.28),
    (307.0, 536.0, "节点 4（n = 3）", 8.35, 8.85, 8.60, 7.90, 9.15),
    (587.0, 817.0, "节点 6（n = 2）", 9.10, 10.05, 9.55, 9.10, 10.05),
    (868.0, 1097.0, "节点 8（n = 3）", 9.85, 10.00, 9.95, 9.60, 10.05),
    (1149.0, 1378.0, "节点 9（n = 2）", 10.05, 10.05, 10.05, 9.95, 10.15),
  )
  for (px0, px1, title, yq1, yq3, ymed, ylo, yhi) in panels {
    let py0 = 487.0
    let py1 = 679.0
    let ymin = 6.45
    let ymax = 10.75
    let ym(v) = py1 - (v - ymin) / (ymax - ymin) * (py1 - py0)
    draw.rect(P(px0, py0), P(px1, py1), fill: white, stroke: (paint: black, thickness: 1pt))
    for t in (7, 8, 9, 10) {
      draw.line(P(px0, ym(t)), P(px0 - 5, ym(t)), stroke: (paint: black, thickness: 0.8pt))
      draw.content(P(px0 - 8, ym(t)), text(font: sans-font, size: 5.5pt, str(t)), anchor: "east", padding: 0pt)
    }
    let cx = (px0 + px1) / 2
    draw.content(P(cx, py0 + 12), text(font: sans-font, size: 5.5pt, title), anchor: "center", padding: 0pt)
    let hw = 66.0
    // 箱线图（灰色填充）
    if yhi > ylo + 0.02 {
      draw.line(P(cx, ym(ylo)), P(cx, ym(yq1)), stroke: (paint: black, thickness: 0.8pt))
      draw.line(P(cx - hw * 0.55, ym(ylo)), P(cx + hw * 0.55, ym(ylo)), stroke: (paint: black, thickness: 0.8pt))
      draw.line(P(cx, ym(yq3)), P(cx, ym(yhi)), stroke: (paint: black, thickness: 0.8pt))
      draw.line(P(cx - hw * 0.55, ym(yhi)), P(cx + hw * 0.55, ym(yhi)), stroke: (paint: black, thickness: 0.8pt))
    }
    if yq3 > yq1 + 0.02 {
      draw.rect(P(cx - hw, ym(yq1)), P(cx + hw, ym(yq3)), fill: rgb("#d9d9d9"), stroke: (paint: black, thickness: 0.9pt))
    }
    draw.line(P(cx - hw, ym(ymed)), P(cx + hw, ym(ymed)), stroke: (paint: black, thickness: 1.8pt))
  }
})
