// ============================================================
// 图 2.22：LNG 与管道气到岸成本随运输距离变化示意
// 原图 884×471 px；横轴距离 0–10000 km，纵轴成本 0–6 $/mmbtu
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.53cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 884
#let H = 471

#canvas(length: 16cm / 884, {
  rect(0, 0, W, H, fill: white)
  let nv = rgb("#1f2c5c")
  let cb = rgb("#1f9bd8")
  // 坐标轴：x 0→102px，10000→861px；y 0→406px，6→17px
  let x0 = 102.0
  let x1 = 861.0
  let y0 = 406.0
  let y1 = 17.0
  seg(x0, y0, x1, y0, col: rgb("#c8c8c8"), w: 0.9pt)
  seg(x0, y1, x0, y0, col: rgb("#c8c8c8"), w: 0.9pt)
  // y 轴 0–6，每 1
  for i in range(0, 7) {
    let y = y0 - i * 1 * (y0 - y1) / 6.0
    txt(x0 - 12, y, str(i), size: 7.8pt, fill: ink, anchor: "east")
  }
  // x 轴 0–10000，每 1000
  for i in range(0, 11) {
    let x = x0 + i * 1000 * (x1 - x0) / 10000.0
    txt(x, y0 + 14, str(i * 1000), size: 7.6pt, fill: ink)
  }
  rtxt(28, 200, "美元/百万英热单位", size: 9pt, fill: ink, weight: "bold")
  txt(480, 452, "距离（千米）", size: 10pt, fill: ink, weight: "bold")

  // 坐标换算
  let X(km) = x0 + km * (x1 - x0) / 10000.0
  let Y(v) = y0 - v * (y0 - y1) / 6.0

  // LNG 成本线（浅蓝实线）
  pline(((X(0), Y(3.78)), (X(3000), Y(4.05)), (X(7000), Y(4.52)), (X(10000), Y(4.82))), col: cb, w: 3.2pt)
  // 管道气成本线（深蓝实线）
  pline(((X(0), Y(0.95)), (X(3000), Y(2.46)), (X(7000), Y(4.48)), (X(10000), Y(6.0))), col: nv, w: 2.6pt)
  // 较高管输费情形（灰色虚线）
  pline(((X(0), Y(0.95)), (X(3000), Y(4.05)), (X(4900), Y(5.9))), col: rgb("#bcbcbc"), w: 3.0pt, dash: "dashed")

  // 两个交点空心圆
  circ(X(3000), Y(4.05), 8, fill: white, stroke: cb, sw: 2.6pt)
  circ(X(7000), Y(4.52), 8, fill: white, stroke: cb, sw: 2.6pt)

  // 起点标记：LNG（绿菱形）与原料气成本（红菱形）
  let diamond(x, y, s, col) = {
    draw.line((x - s, -y), (x, -(y - s)), (x + s, -y), (x, -(y + s)), close: true, fill: col, stroke: none)
  }
  diamond(X(0), Y(3.78), 8, rgb("#1a9641"))
  diamond(X(0), Y(0.95), 8, rgb("#c00000"))
  txt(X(0) + 16, Y(3.78) - 6, "LNG", size: 8pt, fill: ink, anchor: "west")
  // 液化与再气化成本竖向箭头
  arrow(X(0) + 2, Y(1.15), X(0) + 2, Y(3.6), col: nv, w: 1.6pt, markscale: 0.35)
  arrow(X(0) + 2, Y(3.6), X(0) + 2, Y(1.15), col: nv, w: 1.6pt, markscale: 0.35)
  rtxt(X(0) - 16, Y(2.35), "液化", size: 7pt, fill: nv, weight: "bold")
  rtxt(X(0) - 33, Y(2.35), "与再气化", size: 7pt, fill: nv, weight: "bold")
  // 原料气成本标注
  arrow(X(0), Y(0.8), X(1200), Y(0.8), col: nv, w: 1.2pt, markscale: 0.32)
  txt(X(450), Y(0.55), "原料气成本", size: 8pt, fill: nv, weight: "bold")

  // 曲线说明文字
  txt(X(2200), Y(4.95), "管输费：1美元/百万英热单位", size: 8pt, fill: nv, weight: "bold", anchor: "west")
  txt(X(7000) + 16, Y(5.25), "管输费：0.5美元/百万英热单位", size: 8pt, fill: nv, weight: "bold", anchor: "west")
  txt(X(7000) + 28, Y(4.15), "长期租船：80,000美元/天", size: 8pt, fill: nv, weight: "bold", anchor: "west")
})
