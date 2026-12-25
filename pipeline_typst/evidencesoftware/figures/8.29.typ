// =====================================================================
// 图 8.29 —— 三元图的两种标点辅助方式
// 原图：figures/8.29.png（760×1959 px）
// 上图：在黑色三角网格上，用三条彩色等值线（红/绿/青）读出点 (0.1,0.35,0.55)；
// 下图：紫色三角网格，红“+”为同一点。轴名 x、y、z 标在对应轴所对的顶点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.6
#let u = W / 760
#set page(width: W*1cm, height: 1190 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let PUR = rgb("#8833AA")
#let RD = rgb("#D02020")
#let GRN = rgb("#40C020")
#let CY = rgb("#20C0E0")

#let tri(oy, col: K, gridcol: K, pluscol: RD, guide: false) = {
  let A = (370, oy + 70); let B = (90, oy + 530); let C = (650, oy + 530)
  let (ax, ay) = A; let (bx, by) = B; let (cx, cy) = C
  draw.line(P(ax, ay), P(bx, by), stroke: 1.3pt + col)
  draw.line(P(bx, by), P(cx, cy), stroke: 1.3pt + col)
  draw.line(P(cx, cy), P(ax, ay), stroke: 1.3pt + col)
  for k in range(1, 5) {
    let t = k / 5
    draw.line(P(ax + (bx - ax) * t, ay + (by - ay) * t), P(ax + (cx - ax) * t, ay + (cy - ay) * t), stroke: 0.55pt + gridcol)
    draw.line(P(bx + (ax - bx) * t, by + (ay - by) * t), P(bx + (cx - bx) * t, by + (cy - by) * t), stroke: 0.55pt + gridcol)
    draw.line(P(cx + (ax - cx) * t, cy + (ay - cy) * t), P(cx + (bx - cx) * t, cy + (by - cy) * t), stroke: 0.55pt + gridcol)
  }
  // 顶点处的轴名（z 蓝、x/y 黑）
  draw.content(P(ax, ay - 26), text(size: 12pt, fill: rgb("#00a8e0"))[z], anchor: "center")
  draw.content(P(bx - 24, by + 22), text(size: 12pt, fill: K)[x], anchor: "center")
  draw.content(P(cx + 24, cy + 22), text(size: 12pt, fill: K)[y], anchor: "center")
  // 三边刻度 0.2–0.8
  for k in range(1, 5) {
    let t = k / 5
    let s = (if k == 1 { "0.2" } else if k == 2 { "0.4" } else if k == 3 { "0.6" } else { "0.8" })
    draw.content(P(ax + (bx - ax) * t - 10, ay + (by - ay) * t + 14), text(size: 8pt, fill: gridcol)[#s], anchor: "east")
    draw.content(P(bx + (cx - bx) * t, by + 24), text(size: 8pt, fill: gridcol)[#s], anchor: "center")
    draw.content(P(ax + (cx - ax) * t + 12, ay + (cy - ay) * t + 14), text(size: 8pt, fill: gridcol)[#s], anchor: "west")
  }
  // 目标点（z=0.55, x=0.225, y=0.225）
  let px = 0.55 * ax + 0.225 * bx + 0.225 * cx
  let py = 0.55 * ay + 0.225 * by + 0.225 * cy
  if guide {
    // 青色竖直线（z 轴读数）
    draw.line(P(px, ay), P(px, by), stroke: 1.5pt + CY)
    for (yy, s) in ((ay + 100, "80%"), (ay + 180, "60%"), (ay + 260, "40%"), (ay + 340, "20%")) {
      draw.content(P(px - 12, yy), text(size: 8pt, fill: CY)[#s], anchor: "east")
    }
    // 紫色水平读数线（z=0.2 水平短线）
    draw.line(P(px, ay + 170), P(px + 80, ay + 170), stroke: 1.2pt + PUR)
    draw.line(P(px + 80, ay + 170), P(px + 80, ay + 186), stroke: 1.2pt + PUR)
    draw.content(P(px + 50, ay + 150), text(size: 8pt, fill: RD)[20 %], anchor: "center")
    // 红线：从 x 顶点经目标点延伸到右边
    draw.line(P(bx, by), P(px, py), P(451, oy + 203), stroke: 1.5pt + RD)
    draw.content(P(bx + 40, by - 30), text(size: 8pt, fill: RD)[80 %], anchor: "west")
    draw.content(P(bx + 95, by - 82), text(size: 8pt, fill: RD)[60 %], anchor: "west")
    draw.content(P(bx + 170, by - 148), text(size: 8pt, fill: RD)[40 %], anchor: "west")
    draw.content(P(bx + 235, by - 210), text(size: 8pt, fill: RD)[20 %], anchor: "west")
    // 绿线：从左边经目标点延伸到 y 顶点
    draw.line(P(289, oy + 203), P(px, py), P(cx, cy), stroke: 1.5pt + GRN)
    draw.content(P(px + 30, py + 22), text(size: 8pt, fill: GRN)[40 %], anchor: "west")
    draw.content(P(px + 95, py + 75), text(size: 8pt, fill: GRN)[60 %], anchor: "west")
    draw.content(P(px + 175, py + 132), text(size: 8pt, fill: GRN)[80 %], anchor: "west")
  }
  // 红色“+”标记目标点
  draw.line(P(px - 10, py), P(px + 10, py), stroke: 2.4pt + pluscol)
  draw.line(P(px, py - 10), P(px, py + 10), stroke: 2.4pt + pluscol)
}

#context canvas({
  draw.rect(P(0, 0), P(760, 1190), fill: white, stroke: none)
  tri(0, col: K, gridcol: K, pluscol: RD, guide: true)
  tri(620, col: K, gridcol: PUR, pluscol: RD)
})
