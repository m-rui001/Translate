// =====================================================================
// 图 14.5  随机森林投票：多棵决策树对输入参数向量给出 Stable/Unstable，
// 经 Averaging 汇总为最终 Stable
// 原图：fig_14_5.png（932×399 px）。树为 3 层二叉树，节点按蓝/橙/深橙/浅蓝
// 着色；底部为投票汇总框与 Averaging 渐变条。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 932
#let H = 399
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let c-blue = rgb("#67b8e8")
#let c-orange = rgb("#f08a24")
#let c-dorange = rgb("#c96a10")
#let c-lblue = rgb("#a8d8f0")
#let c-cream = rgb("#f7d8b0")

// 树的节点配色（按层与位置）
// 树绘制：根 (cx,52)，第二层 (cx±60, 116)，叶 4 个 (cx±88/±32, 180)
#let tree(cx, root-col, c1, c2, leaf-cols) = {
  let l1 = ((cx - 62, 116), (cx + 62, 116))
  let l2 = ((cx - 96, 180), (cx - 32, 180), (cx + 32, 180), (cx + 96, 180))
  // 连线
  for p in l1 {
    draw.line(P(cx, 52), P(p.at(0), p.at(1)), stroke: 0.8pt + luma(120))
  }
  for (i, p) in l1.enumerate() {
    draw.line(P(p.at(0), p.at(1)), P(l2.at(i * 2).at(0), l2.at(i * 2).at(1)), stroke: 0.8pt + luma(120))
    draw.line(P(p.at(0), p.at(1)), P(l2.at(i * 2 + 1).at(0), l2.at(i * 2 + 1).at(1)), stroke: 0.8pt + luma(120))
  }
  // 节点方块
  let sq(x, y, col, s: 15) = draw.rect(P(x - s, y - s), P(x + s, y + s), fill: col, stroke: none, radius: 2pt)
  sq(cx, 52, root-col, s: 14)
  sq(l1.at(0).at(0), l1.at(0).at(1), c1, s: 12)
  sq(l1.at(1).at(0), l1.at(1).at(1), c2, s: 12)
  for (i, p) in l2.enumerate() {
    sq(p.at(0), p.at(1), leaf-cols.at(i), s: 11)
  }
  // 指示随机初始化的弯箭头（原图左上角黑色弧线）
  draw.line(P(cx - 14, 46), P(cx - 32, 62), P(cx - 40, 96), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.45))
}

#canvas({
  draw.rect(P(0, 0), P(932, 399), fill: white, stroke: none)
  // 顶部输入参数向量
  draw.rect(P(360, 4), P(572, 36), fill: rgb("#f2f2f2"), stroke: none)
  draw.content(P(466, 20), text(size: 12pt)[输入参数向量], anchor: "center")
  // 分叉箭头
  draw.line(P(466, 36), P(190, 56), stroke: 1.4pt + black, mark: (end: ">", fill: black, scale: 0.6))
  draw.line(P(466, 36), P(466, 70), stroke: 1.4pt + black, mark: (end: ">", fill: black, scale: 0.6))
  draw.line(P(466, 36), P(764, 56), stroke: 1.4pt + black, mark: (end: ">", fill: black, scale: 0.6))
  // 树 1
  tree(128, c-blue, c-orange, c-lblue,
    (c-orange, c-dorange, c-orange, c-lblue))
  // 树 2
  tree(466, c-orange, c-cream, c-cream,
    (c-orange, c-blue, c-orange, c-orange))
  // 省略号
  draw.content(P(640, 128), text(size: 20pt, weight: "bold")[...], anchor: "center")
  // 树 n
  tree(790, c-lblue, c-orange, c-orange,
    (c-orange, c-blue, c-orange, c-lblue))
  // 树下方标签与投票
  draw.content(P(140, 232), text(size: 12pt, fill: luma(130))[树 1], anchor: "center")
  draw.line(P(140, 242), P(140, 262), stroke: 1pt + luma(130), mark: (end: ">", fill: luma(130), scale: 0.4))
  draw.content(P(140, 284), text(size: 13pt, weight: "bold", fill: rgb("#1f6fb5"))[稳定], anchor: "center")
  draw.content(P(466, 232), text(size: 12pt, fill: luma(130))[树 2], anchor: "center")
  draw.line(P(466, 242), P(466, 262), stroke: 1pt + luma(130), mark: (end: ">", fill: luma(130), scale: 0.4))
  draw.content(P(466, 284), text(size: 13pt, weight: "bold", fill: rgb("#e87b1a"))[不稳定], anchor: "center")
  draw.content(P(806, 232), text(size: 12pt, fill: luma(130))[树 n], anchor: "center")
  draw.line(P(806, 242), P(806, 262), stroke: 1pt + luma(130), mark: (end: ">", fill: luma(130), scale: 0.4))
  draw.content(P(806, 284), text(size: 13pt, weight: "bold", fill: rgb("#1f6fb5"))[稳定], anchor: "center")
  // 汇总箭头
  draw.line(P(146, 302), P(146, 356), P(360, 356), stroke: 1.4pt + black, mark: (end: ">", fill: black, scale: 0.6))
  draw.line(P(800, 302), P(800, 356), P(570, 356), stroke: 1.4pt + black, mark: (end: ">", fill: black, scale: 0.6))
  // Averaging 渐变条（左橙 → 右蓝）
  let n = 30
  for k in range(n) {
    let t = k / (n - 1)
    let col = rgb((96% * (1 - t) + 86% * t), (72% * (1 - t) + 52% * t), (44% * (1 - t) + 24% * t))
    draw.rect(P(360 + k * 6.4, 336), P(360 + (k + 1) * 6.4, 376), fill: col, stroke: none)
  }
  draw.content(P(466, 356), text(size: 13pt, fill: white, weight: "bold")[平均], anchor: "center")
  // 向下箭头与最终结果
  draw.line(P(466, 378), P(466, 392), stroke: 3pt + rgb("#1f5f8a"), mark: (end: ">", fill: rgb("#1f5f8a"), scale: 1.0))
  draw.rect(P(390, 388), P(542, 420), fill: rgb("#cfe8f7"), stroke: none)
  draw.content(P(466, 404), text(size: 13pt, weight: "bold", fill: rgb("#1f5f8a"))[稳定], anchor: "center")
})
