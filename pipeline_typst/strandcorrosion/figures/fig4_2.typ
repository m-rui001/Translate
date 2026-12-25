// 图 4.2 梁式试件加速锈蚀装置示意（直流电源、腐蚀槽、5% 盐水、不锈钢板、钢绞线）
#set page(width: 15cm, height: 3.88cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 3.88)

  // ---------- 直流电源 ----------
  rect((0.5, 1.45), (2.15, 2.85), fill: luma(245), stroke: 0.8pt + ink)
  lbl(1.32, 2.55, [直流电源], size: 6.6pt)
  circle((0.95, 1.95), radius: 0.1, fill: white, stroke: 0.7pt + ink)
  circle((1.7, 1.95), radius: 0.1, fill: white, stroke: 0.7pt + ink)
  line((0.9, 1.9), (1.0, 2.0), stroke: 0.5pt + ink)
  line((1.65, 1.9), (1.75, 2.0), stroke: 0.5pt + ink)
  // 导线：负极（黑）与正极（红）分别接钢绞线与不锈钢板
  line((0.95, 1.85), (0.95, 1.2), (3.35, 1.2), stroke: 0.7pt + ink)
  line((1.7, 1.85), (2.9, 1.85), (2.9, 1.45), (4.95, 1.45), stroke: 0.7pt + red)

  // ---------- 混凝土梁（斜二测：长条形） ----------
  let X = 3.5
  let W = 8.6
  let Y = 1.95
  let H = 1.35
  let dd = 0.85
  let ee = 0.55
  // 前面
  rect((X, Y), (X + W, Y + H), fill: rgb("#bfe3bf"), stroke: 0.8pt + ink)
  // 顶面
  poly(((X, Y + H), (X + dd, Y + H + ee), (X + W + dd, Y + H + ee), (X + W, Y + H)), fill: rgb("#d3eed3"), col: ink, th: 0.8pt, close: true)
  // 右侧面
  poly(((X + W, Y), (X + W + dd, Y + ee), (X + W + dd, Y + H + ee), (X + W, Y + H)), fill: rgb("#a9d6a9"), col: ink, th: 0.8pt, close: true)
  // 混凝土骨料点（顶面与前面）
  for i in range(28) {
    let gx = X + 0.3 + calc.rem(i * 0.61, W - 0.1)
    let gy = Y + 0.2 + calc.rem(i * 0.37, H - 0.15)
    dot(gx, gy, r: 0.028, fill: luma(70))
  }
  for i in range(12) {
    let gx = X + 0.4 + calc.rem(i * 0.73, W - 0.2)
    dot(gx + dd * 0.5, Y + H + ee * 0.55, r: 0.025, fill: luma(70))
  }

  // ---------- 下部腐蚀槽（T 形截面凹槽，位于梁底部） ----------
  // 槽体：从左端延伸到右侧斜切口
  poly(((X + 0.35, Y - 0.95), (X + W - 0.15, Y - 0.95), (X + W - 0.15, Y + 0.35), (X + 2.55, Y + 0.35), (X + 2.1, Y + 0.12), (X + 1.55, Y + 0.16), (X + 0.75, Y + 0.35), (X + 0.35, Y + 0.35)), fill: white, col: ink, th: 0.75pt, close: true)
  // 槽内 5% 盐水（蓝色）
  poly(((X + 0.95, Y - 0.55), (X + 2.6, Y - 0.55), (X + 2.55, Y + 0.05), (X + 1.9, Y + 0.05), (X + 1.55, Y - 0.12), (X + 1.15, Y + 0.08)), fill: rgb("#8fbce8"), col: rgb("#4a78a8"), th: 0.5pt, close: true)
  // 不锈钢板（槽内竖向）
  rect((X + 2.25, Y - 0.55), (X + 2.4, Y + 0.3), fill: rgb("#888888"), stroke: 0.55pt + ink)
  // 钢绞线（沿梁轴线，水平）
  line((X - 0.55, Y + H * 0.38), (X + W + dd + 0.35, Y + H * 0.38 + ee * 0.4), stroke: 1.1pt + ink)
  rect((X - 0.7, Y + H * 0.38 - 0.08), (X - 0.5, Y + H * 0.38 + 0.08), fill: ink, stroke: none)
  // 顶面切片位置（红线）
  line((X + 4.3, Y + H + ee * 0.5), (X + 4.6, Y + H * 0.55), stroke: 1.6pt + red)

  // ---------- 标注 ----------
  // 顶部尺寸 600 + 600
  line((X, 3.5), (X + 4.45, 3.5), stroke: 0.5pt + ink)
  line((X + 4.45, 3.5), (X + W, 3.5), stroke: 0.5pt + ink)
  for xx in (X, X + 4.45, X + W) { line((xx, 3.42), (xx, 3.58), stroke: 0.5pt + ink) }
  lbl(X + 2.2, 3.72, [600], size: 6.4pt)
  lbl(X + 6.5, 3.72, [600], size: 6.4pt)
  line((X + 4.45, 3.42), (X + 4.3, Y + H + ee), stroke: 0.4pt + ink, dash: "dotted")
  // 切片面
  line((X + 4.55, Y + H + ee + 0.1), (X + 4.9, Y + H + ee + 0.65), stroke: 0.45pt + red)
  lbl(X + 4.95, Y + H + ee + 0.7, [切片面], anchor: "west", size: 6.8pt, fill: red)
  // 腐蚀槽
  lbl(X + 5.9, Y - 0.35, [腐蚀槽], size: 7pt)
  // 5% 盐水
  line((X + 1.8, Y - 0.55), (X + 1.45, Y - 1.15), stroke: 0.4pt + blue)
  lbl(X + 1.25, Y - 1.3, [5% 盐水溶液], anchor: "center", size: 6.8pt, fill: blue)
  // 不锈钢板
  line((X + 2.32, Y - 0.55), (X + 3.1, Y - 1.0), stroke: 0.4pt + ink)
  lbl(X + 3.15, Y - 1.05, [不锈钢板], anchor: "west", size: 6.8pt)
  // 钢绞线与直径标注
  line((X + W + dd + 0.3, Y + H * 0.38 + ee * 0.4), (X + W + dd + 0.9, Y + H * 0.38 + 0.75), stroke: 0.4pt + ink)
  lbl(12.95, 3.55, [φ15.2 mm 钢绞线], size: 6.6pt)
  lbl(13.0, 2.65, [钢绞线], size: 6.6pt)
  line((X + W + dd + 0.35, Y + H * 0.38 + 0.1), (13.35, 2.45), stroke: 0.4pt + ink)
})
