// 图 6.6 加载试验示意图（四点弯曲加载，测点 1~5 与支座位置）
#set page(width: 15cm, height: 4.16cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 4.16)

  let X = 0.7
  let W = 13.7
  let Y = 1.55
  let H = 0.62
  rect((X, Y), (X + W, Y + H), fill: luma(247), stroke: 0.8pt + ink)
  // 支座（左端与右端）
  poly(((X + 0.5, Y - 0.38), (X + 1.05, Y - 0.38), (X + 0.775, Y)), fill: luma(210), col: ink, th: 0.6pt, close: true)
  poly(((X + W - 0.35, Y - 0.38), (X + W + 0.2, Y - 0.38), (X + W - 0.075, Y)), fill: luma(210), col: ink, th: 0.6pt, close: true)
  lbl(X + 0.78, Y - 0.62, [支座], size: 6.4pt)
  lbl(X + W - 0.08, Y - 0.62, [支座], size: 6.4pt)

  // 分配梁与荷载传感器
  rect((X + 1.95, Y + H + 0.78), (X + 5.85, Y + H + 1.0), fill: luma(220), stroke: 0.65pt + ink)
  rect((X + 3.45, Y + H + 1.0), (X + 4.35, Y + H + 1.38), fill: luma(200), stroke: 0.65pt + ink)
  lbl(X + 3.9, Y + H + 1.62, [荷载传感器], size: 7pt)
  // 加载点
  arrow((X + 2.35, Y + H + 0.78), (X + 2.35, Y + H), th: 0.8pt)
  arrow((X + 5.45, Y + H + 0.78), (X + 5.45, Y + H), th: 0.8pt)

  // 测点 1~5
  let pt(x, n) = {
    circle((x, Y + H + 0.42), radius: 0.13, fill: white, stroke: 0.7pt + ink)
    lbl(x, Y + H + 0.42, [n], size: 6.4pt)
    line((x, Y + H + 0.3), (x, Y + H), stroke: 0.5pt + ink)
  }
  pt(X + 0.78, 1)
  pt(X + 3.9, 2)
  pt(X + 5.45, 3)
  pt(X + 7.0, 4)
  pt(X + 12.15, 5)
  // 位移计（竖向小圆）
  for (x, n) in ((X + 0.78, 1), (X + 12.15, 5)) {
    rect((x - 0.12, Y - 0.75), (x + 0.12, Y - 0.45), fill: luma(200), stroke: 0.5pt + ink)
  }
  // 尺寸链 10|70|130|100
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.45pt + ink)
    line((x1, y - 0.09), (x1, y + 0.09), stroke: 0.45pt + ink)
    line((x2, y - 0.09), (x2, y + 0.09), stroke: 0.45pt + ink)
    lbl((x1 + x2) / 2, y + 0.16, txt, size: 6.2pt)
  }
  // 位置换算：以支座为基准：标距 1=0, 2=70, 3=130, 4=?, 5=?
  dim(X + 0.78, X + 3.9, 0.5, [70])
  dim(X + 3.9, X + 5.45, 0.5, [30])
  dim(X + 5.45, X + 12.15, 0.5, [130])
  // 原图标注：10、70、30、130（单位 cm）
  dim(X + 0.3, X + 0.78, 0.5, [10])
})
