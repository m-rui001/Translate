// 图 8.2 加载试验示意图（单位：mm）：四点弯曲、荷载传感器、分配梁与位移计
#set page(width: 15.6cm, height: 5.0cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15.6, 5.0)
  let X = 0.9
  let W = 13.6
  let Y = 2.75
  let H = 0.5
  // 梁
  rect((X, Y), (X + W, Y + H), fill: white, stroke: 0.7pt + ink)
  line((X - 0.3, Y + H * 0.45), (X + W + 0.3, Y + H * 0.45), stroke: 0.8pt + ink)
  // 支座（两端，三角）
  poly(((X, Y - 0.28), (X + 0.5, Y - 0.28), (X + 0.25, Y)), fill: luma(235), col: ink, th: 0.6pt, close: true)
  poly(((X + W, Y - 0.28), (X + W - 0.5, Y - 0.28), (X + W - 0.25, Y)), fill: luma(235), col: ink, th: 0.6pt, close: true)
  // 分配梁（蓝色）
  let sx = X + 3.6
  let sw = 3.2
  line((sx, Y + H + 0.52), (sx + sw, Y + H + 0.52), stroke: 1.8pt + blue)
  for xx in (sx, sx + sw * 0.25, sx + sw * 0.5, sx + sw * 0.75, sx + sw) {
    line((xx, Y + H + 0.18), (xx, Y + H + 0.52), stroke: 1.1pt + blue)
  }
  line((sx, Y + H + 0.18), (sx + sw, Y + H + 0.18), stroke: 1.1pt + blue)
  // 滚轴支座（分配梁下）
  for xx in (sx + 0.15, sx + sw - 0.35) {
    rect((xx, Y + H + 0.08), (xx + 0.2, Y + H + 0.18), fill: luma(200), stroke: 0.45pt + ink)
  }
  // 荷载传感器
  rect((sx + sw / 2 - 0.3, Y + H + 0.52), (sx + sw / 2 + 0.3, Y + H + 0.95), fill: white, stroke: 0.7pt + ink)
  rect((sx + sw / 2 - 0.5, Y + H + 0.95), (sx + sw / 2 + 0.5, Y + H + 1.15), fill: luma(235), stroke: 0.65pt + ink)
  lbl(sx + sw / 2 + 0.65, Y + H + 0.95, [荷载传感器], size: 6.8pt)
  lbl(sx + sw + 0.2, Y + H + 0.42, [钢分配梁], size: 6.8pt)
  // 测点：电阻应变片（梁顶/底）与电子位移计
  for (xx, n) in ((X + 0.25, 1), (X + 3.6, 2), (sx + sw / 2, 3), (sx + sw, 4), (X + W - 0.25, 5)) {
    circle((xx, Y + H + 0.1), radius: 0.09, fill: white, stroke: 0.45pt + ink)
    lbl(xx, Y + H + 0.1, [#n], size: 5pt)
  }
  // 底部电子位移计
  for (xx) in (X + 0.25, X + 3.6, sx + sw / 2, sx + sw, X + W - 0.25) {
    rect((xx - 0.08, Y - 0.55), (xx + 0.08, Y - 0.28), fill: luma(215), stroke: 0.45pt + ink)
    line((xx, Y - 0.28), (xx, Y), stroke: 0.4pt + ink)
  }
  lbl(X + W - 4.3, Y - 0.85, [电子数显位移计], size: 6.4pt)
  lbl(X + 0.2, Y - 1.0, [应变片], size: 6.4pt)
  line((X + 1.2, Y - 0.95), (X + 3.6, Y + H + 0.1), stroke: 0.4pt + red)
  // 尺寸：100 | 600 | 600 | 600 | 100 (总 2000)
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.42pt + ink)
    line((x1, y - 0.07), (x1, y + 0.07), stroke: 0.42pt + ink)
    line((x2, y - 0.07), (x2, y + 0.07), stroke: 0.42pt + ink)
    lbl((x1 + x2) / 2, y + 0.12, txt, size: 5.8pt)
  }
  let xs = (X, X + 1.2, X + 4.5, X + 8.6, X + W)
  dim(xs.at(0), xs.at(1), 1.35, [100])
  dim(xs.at(1), X + 4.1, 1.35, [600])
  dim(X + 4.1, X + 7.5, 1.35, [600])
  dim(X + 7.5, xs.at(4), 1.35, [600])
  dim(xs.at(4), xs.at(4), 1.35, [100])
  // 左侧小尺寸 50/100
  lbl(X - 0.35, 0.55, [100], size: 5.6pt)
  lbl(X + 2.45, 2.2, [600], size: 5.8pt)
  // 下方说明
  lbl(7.8, 0.35, [四点弯曲加载装置（梁长 2000）], size: 6.6pt)
})
