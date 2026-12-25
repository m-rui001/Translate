// =====================================================================
// 图 7.5  决策节点 / 标签节点构成的布尔判定树
// 原图：fig_7_5.png（932×511 px）。v1: s1∨s2；v2: s1∧s4；v3: s2∨¬s3；
// 叶 v4: Data is Feasibel（原图拼写）；叶 v5: Data is Infeasibel。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 932
#let H = 511
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let blue = rgb("#166b95")
#let green = rgb("#149b78")

#canvas({
  draw.rect(P(0, 0), P(932, 511), fill: white, stroke: none)
  let node(cx, cy, r, t, col, fs: 13pt) = {
    draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
    draw.content(P(cx, cy), text(size: fs, fill: white, t), anchor: "center")
  }
  let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.9pt + luma(60), mark: (end: ">", fill: luma(60), scale: 0.42))
  // 内部决策节点
  node(296, 112, 40, [$v_1$], blue)
  node(190, 264, 40, [$v_2$], blue)
  node(356, 264, 40, [$v_3$], blue)
  // 叶节点
  node(114, 404, 40, [$v_4$], green)
  node(436, 404, 40, [$v_5$], green)
  // 顶部输入说明与公式
  draw.content(P(284, 42), text(size: 13pt)[Input Data $s_1, s_2, s_3, s_4$], anchor: "center")
  draw.content(P(366, 112), text(size: 12pt)[$s_1 or s_2$], anchor: "west")
  draw.content(P(144, 252), text(size: 11pt)[$s_1 and s_4$], anchor: "east")
  draw.content(P(426, 260), text(size: 12pt)[$s_2 or not s_3$], anchor: "west")
  // 边
  arr(268, 150, 206, 224)
  arr(324, 150, 344, 224)
  arr(166, 302, 128, 364)
  arr(356, 302, 178, 366)
  arr(214, 302, 360, 366)
  arr(380, 302, 420, 364)
  // 叶标签
  draw.content(P(108, 476), text(size: 13pt)[数据可行], anchor: "center")
  draw.content(P(434, 476), text(size: 13pt)[数据不可行], anchor: "center")
  // 图例框
  draw.rect(P(498, 128), P(930, 204), fill: white, stroke: 1.1pt + black)
  draw.circle(P(528, 166), radius: 12 * u, fill: blue, stroke: none)
  draw.content(P(552, 166), text(size: 11pt)[决策节点], anchor: "west")
  draw.circle(P(748, 166), radius: 12 * u, fill: green, stroke: none)
  draw.content(P(772, 166), text(size: 11pt)[标签节点], anchor: "west")
})
