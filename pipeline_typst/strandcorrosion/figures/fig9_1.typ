// 图 9.1 梁的分段：沿梁长划分单元、灌浆区/未灌浆区、锈蚀位置与支座
#set page(width: 15.0cm, height: 3.1cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 3.1)
  let X = 0.9
  let W = 13.0
  let Y = 1.45
  let H = 0.8
  rect((X, Y), (X + W, Y + H), fill: luma(246), stroke: 0.6pt + ink)
  // 分段竖线
  let n = 12
  for i in range(1, n) {
    let xx = X + i * W / n
    line((xx, Y + 0.04), (xx, Y + H - 0.04), stroke: 0.4pt + luma(140))
    content((xx, Y + H + 0.22), anchor: "south", text(size: 5.6pt, str(i + 1)))
  }
  content((X + 0.25, Y + H + 0.22), anchor: "south", text(size: 5.6pt, "1"))
  // 灌浆/未灌浆段着色
  rect((X, Y), (X + W * 0.42, Y + H), fill: rgb("#cfe8d8"), stroke: none)
  rect((X + W * 0.42, Y), (X + W * 0.58, Y + H), fill: rgb("#f7d9ce"), stroke: none)
  rect((X, Y), (X + W, Y + H), stroke: 0.6pt + ink, fill: none)
  // 钢绞线
  line((X - 0.3, Y + H * 0.42), (X + W + 0.3, Y + H * 0.42), stroke: 1.2pt + ink)
  // 顶部文字
  lbl(X + W * 0.21, Y + H + 0.52, [全灌浆区], size: 6.0pt)
  lbl(X + W * 0.5, Y + H + 0.52, [未灌浆区], size: 6.0pt)
  lbl(X + W * 0.8, Y + H + 0.52, [全灌浆区], size: 6.0pt)
  // 支座
  for xx in (X - 0.1, X + W + 0.1) {
    poly(((xx - 0.35, Y - 0.32), (xx + 0.35, Y - 0.32), (xx, Y)), fill: luma(235), col: ink, th: 0.5pt, close: true)
    lbl(xx, Y - 0.55, [支座点], size: 5.4pt)
  }
  // 锈蚀位置（红箭头）
  arrow((X + W * 0.5, Y - 0.15), (X + W * 0.5, Y + H * 0.42), col: red, th: 0.6pt)
  lbl(X + W * 0.5, Y - 0.55, [锈蚀], size: 5.4pt, fill: red)
  // 底部：单元厚度与局部坐标
  lbl(X + W / 2, 0.45, [梁沿长度方向离散为若干单元], size: 6.2pt)
})
