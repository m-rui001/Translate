// 图 7.2 钢绞线断裂位置与应变片布置（单位：mm）：断口放大及应变测点
#set page(width: 15cm, height: 5.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 5.6)

  // ---------- 钢绞线断口与应变片布置 ----------
  let X = 0.9
  let W = 8.8
  let Y = 2.75
  // 钢绞线（7 丝示意：中心丝 + 6 外丝）
  for k in range(6) {
    let a = k * 60deg
    circle((X + 0.5 + k * 1.45, Y + 0.12 + 0.08 * calc.sin(k)), radius: 0.1, fill: luma(205), stroke: 0.45pt + ink)
  }
  line((X, Y + 0.05), (X + W, Y + 0.05), stroke: 1.3pt + ink)
  // 断裂位置（中部 X 标记）
  let fx = X + 3.1
  line((fx - 0.12, Y - 0.12), (fx + 0.12, Y + 0.22), stroke: 0.7pt + red)
  line((fx - 0.12, Y + 0.22), (fx + 0.12, Y - 0.12), stroke: 0.7pt + red)
  // 应变片（等间距短竖线）
  for i in range(25) {
    let xx = X + 0.3 + i * 0.34
    line((xx, Y - 0.14), (xx, Y - 0.32), stroke: 0.5pt + blue)
  }
  lbl(X + 2.2, Y - 0.62, [应变片], size: 6pt, fill: blue)
  // 尺寸：断裂位置至锚固端
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.42pt + ink)
    line((x1, y - 0.08), (x1, y + 0.08), stroke: 0.42pt + ink)
    line((x2, y - 0.08), (x2, y + 0.08), stroke: 0.42pt + ink)
    lbl((x1 + x2) / 2, y + 0.14, txt, size: 5.8pt)
  }
  dim(X, fx, Y + 1.05, [960 / 1450 / 1950])
  // 左端锚固
  rect((X - 0.45, Y - 0.12), (X - 0.2, Y + 0.22), fill: luma(190), stroke: 0.5pt + ink)
  lbl(X - 0.35, Y + 0.45, [锚固端], size: 5.6pt)
  // 断裂区域标记
  lbl(fx, Y + 0.65, [断裂], size: 6pt, fill: red)
  // 右侧：局部放大（断口及两侧二次锚固区）
  let X2 = 10.4
  let W2 = 4.0
  let Y2 = 2.75
  line((X2, Y2), (X2 + W2, Y2), stroke: 1.2pt + ink)
  line((X2 + 2.0 - 0.1, Y2 - 0.15), (X2 + 2.0 + 0.1, Y2 + 0.15), stroke: 0.7pt + red)
  arrow((X2 + 0.3, Y2 + 0.3), (X2 + 1.9, Y2 + 0.3), th: 0.55pt, col: red)
  arrow((X2 + 3.7, Y2 + 0.3), (X2 + 2.1, Y2 + 0.3), th: 0.55pt, col: red)
  lbl(X2 + 2.0, Y2 + 0.55, [二次锚固], size: 6pt)
  rect((X2 + 0.2, Y2 - 0.65), (X2 + 3.8, Y2 - 0.25), fill: rgb("#eef4fa"), stroke: 0.45pt + lblue)
  lbl(X2 + 2.0, Y2 - 0.45, [传递长度区], size: 5.6pt)
  lbl(X2 + 2.0, 1.4, [(局部放大：断口与二次锚固)], size: 6pt)
  // 底部文字
  lbl(5.3, 0.7, [断裂位置与应变片沿钢绞线布置示意], size: 6.4pt)
})
