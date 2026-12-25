// 图 9.3 试件挠度预测示意：梁单元、计算截面、最大挠度位置与支座
#set page(width: 15.0cm, height: 6.0cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 6.0)
  let X = 0.9
  let W = 13.0
  let Y = 2.6
  let H = 1.2
  rect((X, Y), (X + W, Y + H), fill: luma(248), stroke: 0.65pt + ink)
  // 梁分段
  let n = 12
  for i in range(1, n) {
    let xx = X + i * W / n
    line((xx, Y), (xx, Y + H), stroke: 0.35pt + luma(170))
  }
  content((X + 0.35, Y + H + 0.18), anchor: "south", text(size: 5.6pt, "1"))
  content((X + W * 0.42 - 0.35, Y + H + 0.18), anchor: "south", text(size: 5.6pt, "i"))
  content((X + W * 0.75, Y + H + 0.18), anchor: "south", text(size: 5.6pt, "e"))
  // 钢绞线（局部锈蚀段）
  line((X - 0.25, Y + H * 0.42), (X + W + 0.25, Y + H * 0.42), stroke: 1.1pt + ink)
  rect((X + W * 0.34, Y + 0.06), (X + W * 0.66, Y + H - 0.06), fill: rgb("#f7d9ce"), stroke: none)
  rect((X, Y), (X + W, Y + H), stroke: 0.65pt + ink, fill: none)
  // 计算截面（红色竖线）
  line((X + W * 0.42, Y - 0.4), (X + W * 0.42, Y + H + 0.4), stroke: (paint: red, thickness: 0.9pt, dash: "dashed"))
  lbl(X + W * 0.42 - 0.15, Y - 0.55, [计算截面], size: 6.4pt, fill: red, anchor: "east")
  // 最大挠度（向下箭头/虚线）
  let xm = X + W * 0.52
  line((xm, Y), (xm, Y - 0.75), stroke: (paint: blue, thickness: 0.7pt, dash: "dashed"))
  arrow((xm, Y), (xm, Y - 0.75), th: 0.7pt, col: blue)
  lbl(xm + 0.18, Y - 0.95, [最大挠度], size: 6.4pt, fill: blue, anchor: "west")
  // 支座
  for xx in (X, X + W) {
    poly(((xx - 0.3, Y - 0.3), (xx + 0.3, Y - 0.3), (xx, Y)), fill: luma(235), col: ink, th: 0.5pt, close: true)
    lbl(xx, Y - 0.55, if xx == X { [左支座] } else { [右支座] }, size: 6.0pt)
  }
  // 顶部：荷载分布
  arrow((X + W * 0.62, Y + H + 0.9), (X + W * 0.62, Y + H + 0.12), th: 0.7pt)
  arrow((X + W * 0.7, Y + H + 0.9), (X + W * 0.7, Y + H + 0.12), th: 0.7pt)
  lbl(X + W * 0.78, Y + H + 0.65, [$P$], size: 7.0pt, style: "italic")
  // 长度
  lbl(X + W * 0.16, Y + 0.22, [钢绞线], size: 6.0pt)
  lbl(X + W * 0.16, Y + H - 0.32, [混凝土], size: 6.0pt)
})
