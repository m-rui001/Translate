// 图 6.15 试件局部锈蚀位置（单位：mm）：腐蚀槽布置与试件照片（灰阶示意）
#set page(width: 15cm, height: 3.59cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 3.59)

  // ---------- 梁与腐蚀槽 ----------
  let X = 0.7
  let W = 11.0
  let Y = 1.0
  let H = 1.25
  rect((X, Y), (X + W, Y + H), fill: luma(248), stroke: 0.7pt + ink)
  // 局部锈蚀槽（梁中部）
  rect((X + 2.6, Y - 0.05), (X + 2.6 + 5.1, Y + H + 0.05), fill: rgb("#d8ecf8"), stroke: 0.6pt + blue)
  for i in range(10) {
    let xx = X + 2.8 + i * 0.5
    line((xx, Y + 0.25), (xx + 0.1, Y + 0.55), stroke: 0.45pt + blue)
  }
  // 两端不锈蚀段（斜线填充）
  for i in range(8) {
    line((X + 0.25 + i * 0.28, Y + 0.1), (X + 0.4 + i * 0.28, Y + H - 0.1), stroke: 0.35pt + luma(150))
    line((X + 8.1 + i * 0.32, Y + 0.1), (X + 8.25 + i * 0.32, Y + H - 0.1), stroke: 0.35pt + luma(150))
  }
  // 钢绞线
  line((X - 0.2, Y + H * 0.45), (X + W, Y + H * 0.45), stroke: 1.0pt + ink, dash: "dashed")
  // 尺寸 500 与 50/150
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.45pt + ink)
    line((x1, y - 0.08), (x1, y + 0.08), stroke: 0.45pt + ink)
    line((x2, y - 0.08), (x2, y + 0.08), stroke: 0.45pt + ink)
    lbl((x1 + x2) / 2, y + 0.14, txt, size: 6pt)
  }
  dim(X + 2.6, X + 7.7, Y - 0.55, [500])
  dim(X - 0.0, X + 2.6, Y + H + 0.45, [50])
  dim(X, X + W, Y + H + 0.9, [1550])
  // 标注
  line((X + 5.15, Y + H + 0.05), (X + 5.15, Y + H + 0.55), stroke: 0.45pt + ink)
  lbl(X + 5.15, Y + H + 0.7, [腐蚀槽], size: 6.2pt)
  lbl(X + 1.15, Y + H + 0.7, [不锈蚀段], size: 6.2pt)
  lbl(X + 9.65, Y + H + 0.7, [不锈蚀段], size: 6.2pt)
  // 右下角小图：腐蚀槽照片（灰阶示意）
  rect((12.25, 0.45), (14.75, 2.95), fill: luma(242), stroke: 0.5pt + lgray)
  // 槽体
  rect((12.45, 0.65), (14.5, 1.7), fill: luma(210), stroke: 0.4pt + gray)
  for i in range(5) {
    rect((12.55 + i * 0.38, 0.85), (12.8 + i * 0.38, 1.75), fill: luma(185), stroke: 0.35pt + mgray)
  }
  rect((12.5, 2.0), (13.6, 2.65), fill: luma(225), stroke: 0.4pt + mgray)
  lbl(13.5, 0.25, [试验照片（示意）], size: 5.6pt)
})
