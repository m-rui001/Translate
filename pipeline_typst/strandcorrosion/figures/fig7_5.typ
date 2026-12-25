// 图 7.5 试验加载布置（单位：mm）：a 示意图；b 照片（灰阶示意）
#set page(width: 15cm, height: 10.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 10.6)

  // ---------- (a) 加载示意图 ----------
  let X = 1.1
  let W = 12.8
  let Y = 5.15
  let H = 0.68
  rect((X, Y), (X + W, Y + H), fill: rgb("#d8f0e2"), stroke: 0.75pt + ink)
  // 混凝土骨料点
  for i in range(60) {
    dot(X + 0.2 + calc.rem(i, 30) * 0.42, Y + 0.16 + calc.floor(i / 30) * 0.34 + 0.06 * calc.sin(i), r: 0.022, fill: luma(95))
  }
  // 钢绞线
  line((X - 0.28, Y + H * 0.45), (X + W + 0.28, Y + H * 0.45), stroke: 0.85pt + ink, dash: "dashed")
  rect((X - 0.35, Y + H * 0.45 - 0.12), (X - 0.1, Y + H * 0.45 + 0.12), fill: luma(160), stroke: 0.5pt + ink)
  rect((X + W + 0.1, Y + H * 0.45 - 0.12), (X + W + 0.35, Y + H * 0.45 + 0.12), fill: luma(160), stroke: 0.5pt + ink)
  // 支座（三角）
  for xx in (X + 0.8, X + W - 0.8) {
    poly(((xx - 0.22, Y - 0.28), (xx + 0.22, Y - 0.28), (xx, Y)), fill: white, col: blue, th: 0.7pt, close: true)
  }
  lbl(X + 1.25, Y - 0.45, [支座点], size: 6.4pt)
  lbl(X + W - 1.9, Y - 0.45, [支座点], size: 6.4pt)
  // 分配梁（蓝色钢框架）
  let sx = X + 4.1
  let sw = 4.6
  line((sx, Y + H + 0.55), (sx + sw, Y + H + 0.55), stroke: 1.6pt + blue)
  line((sx, Y + H + 0.18), (sx + sw, Y + H + 0.18), stroke: 1.6pt + blue)
  for xx in (sx, sx + sw * 0.33, sx + sw * 0.66, sx + sw) {
    line((xx, Y + H + 0.18), (xx, Y + H + 0.55), stroke: 1.2pt + blue)
  }
  // 分配梁支点
  rect((sx + 0.35, Y + H + 0.09), (sx + 0.75, Y + H + 0.18), fill: luma(170), stroke: 0.45pt + ink)
  rect((sx + sw - 0.75, Y + H + 0.09), (sx + sw - 0.35, Y + H + 0.18), fill: luma(170), stroke: 0.45pt + ink)
  lbl(sx + sw + 0.2, Y + H + 0.42, [钢分配梁], size: 6.6pt)
  // 荷载传感器
  rect((sx + sw / 2 - 0.32, Y + H + 0.55), (sx + sw / 2 + 0.32, Y + H + 0.92), fill: white, stroke: 0.7pt + red)
  rect((sx + sw / 2 - 0.15, Y + H + 0.92), (sx + sw / 2 + 0.15, Y + H + 1.08), fill: white, stroke: 0.7pt + red)
  lbl(sx + sw / 2 + 0.45, Y + H + 0.92, [荷载传感器], size: 6.6pt)
  // 百分表（反力架处）
  for (xx, n) in ((X + 0.8, 1), (sx + 0.55, 2), (sx + sw / 2, 3), (sx + sw - 0.55, 4), (X + W - 0.8, 5)) {
    circle((xx, Y + H + 0.32), radius: 0.12, fill: white, stroke: 0.6pt + ink)
    lbl(xx, Y + H + 0.32, [#n], size: 5.6pt)
    line((xx, Y + H + 0.2), (xx, Y + H), stroke: 0.4pt + ink)
  }
  lbl(sx + sw - 0.55 + 0.35, Y + H + 0.32, [百分表], size: 6.2pt)
  // 尺寸链 200 | 1300 | 1000 | 1300 | 200, 总长 4000
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.42pt + ink)
    line((x1, y - 0.08), (x1, y + 0.08), stroke: 0.42pt + ink)
    line((x2, y - 0.08), (x2, y + 0.08), stroke: 0.42pt + ink)
    lbl((x1 + x2) / 2, y + 0.14, txt, size: 6pt)
  }
  let xa = X
  let xs1 = X + 0.8
  let xs2 = X + W - 0.8
  let xl2 = sx + 0.35
  let xr2 = sx + sw - 0.35
  dim(xa, xs1, 4.0, [200])
  dim(xs1, xl2, 4.0, [1300])
  dim(xl2, xr2, 4.0, [1000])
  dim(xr2, xs2, 4.0, [1300])
  dim(xs2, xa + W, 4.0, [200])
  dim(xa, xa + W, 3.45, [4000])
  lbl(7.5, 2.95, [(a)], size: 9pt)

  // ---------- (b) 试验照片（灰阶示意） ----------
  let py = 0.45
  let ph = 2.35
  rect((0.8, py), (14.2, py + ph), fill: luma(235), stroke: 0.5pt + lgray)
  // 反力架（橙红→灰阶）
  rect((7.0, py + 0.35), (7.55, py + ph), fill: luma(170), stroke: 0.4pt + mgray)
  rect((6.5, py + ph - 0.4), (10.5, py + ph), fill: luma(150), stroke: 0.4pt + mgray)
  // 千斤顶/荷载传感器
  rect((7.2, py + 0.45), (7.9, py + 1.2), fill: luma(205), stroke: 0.45pt + mgray)
  // 分配梁（深色）
  rect((4.5, py + 1.15), (8.6, py + 1.4), fill: luma(95), stroke: 0.4pt + mgray)
  // 梁（白底 + 网格线）
  rect((2.0, py + 0.55), (11.8, py + 1.3), fill: white, stroke: 0.5pt + mgray)
  for i in range(20) { line((2.05 + i * 0.49, py + 0.58), (2.05 + i * 0.49, py + 1.27), stroke: 0.25pt + luma(190)) }
  for j in range(4) { line((2.05, py + 0.62 + j * 0.17), (11.75, py + 0.62 + j * 0.17), stroke: 0.25pt + luma(190)) }
  // 支座
  rect((1.5, py + 0.35), (2.1, py + 0.58), fill: luma(175), stroke: 0.4pt + mgray)
  rect((11.6, py + 0.2), (14.0, py + 0.58), fill: luma(180), stroke: 0.4pt + mgray)
  // 百分表
  circle((11.6, py + 1.45), radius: 0.11, fill: white, stroke: 0.5pt + mgray)
  // 文字标注（原图为红色）
  lbl(2.2, py + 2.12, [反力架], size: 6.4pt, fill: red)
  line((4.6, py + 2.08), (7.1, py + 1.7), stroke: 0.45pt + red)
  lbl(5.2, py + 1.88, [钢分配梁], size: 6.2pt, fill: red)
  lbl(1.3, py + 1.6, [荷载传感器], size: 6.4pt, fill: red)
  line((2.2, py + 1.55), (3.4, py + 1.3), stroke: 0.45pt + red)
  lbl(10.3, py + 1.7, [百分表], size: 6.4pt, fill: red)
  line((10.75, py + 1.62), (11.55, py + 1.52), stroke: 0.45pt + red)
  lbl(1.3, py + 0.1, [支座点], size: 6.4pt, fill: red)
  lbl(6.0, py + 0.1, [预应力混凝土梁], size: 6.4pt, fill: red)
  lbl(7.5, 0.0, [(b)], size: 9pt)
})
