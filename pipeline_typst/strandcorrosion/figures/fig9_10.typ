// 图 9.10 试件分段：单元划分、滑移区、有效黏结长度与测点布置
#set page(width: 15.0cm, height: 4.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 5.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 4.4)
  let X = 0.9
  let W = 12.6
  let Y = 1.9
  let H = 0.95
  rect((X, Y), (X + W, Y + H), fill: luma(246), stroke: 0.55pt + ink)
  // 单元分段与顶部编号
  let labs = ((0.06, "1"), (0.12, "2"), (0.19, "3"), (0.3, "..n"), (0.38, "i"), (0.52, "e"), (0.66, "f"), (0.8, "n"), (0.93, "g"))
  for (fr, lab) in labs {
    let xx = X + fr * W
    line((xx, Y - 0.1), (xx, Y + H + 0.1), stroke: 0.35pt + luma(150))
    content((xx, Y + H + 0.22), anchor: "south", text(size: 5.2pt, lab))
  }
  // 荷载
  for fr in (0.3, 0.36) {
    let xx = X + fr * W
    arrow((xx, Y + H + 1.25), (xx, Y + H + 0.1), th: 0.6pt)
  }
  lbl(X + 0.33 * W, Y + H + 1.32, "荷载", size: 5.6pt)
  // 钢绞线
  line((X - 0.2, Y + H * 0.42), (X + W + 0.2, Y + H * 0.42), stroke: 1.0pt + ink)
  // 滑移区（蓝色）与有效黏结段（橙色）
  rect((X + 0.36 * W, Y + 0.04), (X + 0.62 * W, Y + H - 0.04), fill: rgb("#dbe8f5"), stroke: (paint: blue, thickness: 0.45pt, dash: "dashed"))
  rect((X, Y + H * 0.35), (X + 0.4 * W, Y + H * 0.55), fill: rgb("#f7d9ce"), stroke: none)
  // 应变片
  for fr in (0.38, 0.52, 0.66) {
    let xx = X + fr * W
    line((xx, Y - 0.05), (xx, Y - 0.25), stroke: 0.5pt + blue)
    circle((xx, Y - 0.3), radius: 0.08, fill: white, stroke: 0.45pt + blue)
  }
  lbl(X + 0.5 * W, Y - 0.62, [应变片], size: 5.4pt, fill: blue)
  // 底部标注
  lbl(X + 0.48 * W, Y - 1.1, [滑移区 $L_s$], size: 5.6pt, fill: blue)
  lbl(X + 0.15 * W, Y - 1.1, [有效黏结长度 $L_e$], size: 5.4pt)
  // 支座
  for xx in (X - 0.1, X + W + 0.1) {
    poly(((xx - 0.3, Y - 0.3), (xx + 0.3, Y - 0.3), (xx, Y)), fill: luma(235), col: ink, th: 0.5pt, close: true)
    lbl(xx, Y - 0.5, [支座点], size: 5.2pt)
  }
  lbl(X + 0.1, Y + H + 0.65, [混凝土], size: 5.4pt)
  lbl(X + 0.05, Y + H * 0.25, [钢绞线], size: 5.4pt)
  // 应力数值标注
  lbl(X + 0.48 * W, Y + H * 0.72, [$f_(p, i)$], size: 5.8pt, style: "italic")
})
