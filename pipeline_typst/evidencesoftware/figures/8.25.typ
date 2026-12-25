// =====================================================================
// 图 8.25 —— GitHub 合并请求选择与应用相对优先级顺序的冲积图
// 原图：figures/8.25.png（766×765 px）
// 三列（Q.1 选择、Q.2 应用、Q.3 优先级）之间由灰/红色流带连接；
// 右侧为各特征条目。流带布局为近似重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 766
#set page(width: W*1cm, height: 765 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D05555")
#let GY = rgb("#B8B8B8")

#let feats = ("采纳率","响应时间","提交信息","代码质量","测试覆盖","文档","问题描述","复现步骤","补丁大小","评论数","讨论深度","决策时间","标签","优先级","里程碑","分配者","审查者","状态","关闭原因","重开次数","是否合并","是否关闭","是否待定","是否发布")

#context canvas({
  draw.rect(P(0, 0), P(766, 765), fill: white, stroke: none)
  let y0 = 40; let y1 = 700
  // 三列节点条带
  for (x, lab) in ((40, "Q.1\n选择"), (300, "Q.2\n应用"), (560, "Q.3\n优先级")) {
    draw.content(P(x, 22), text(size: 11pt)[#lab], anchor: "center")
    draw.line(P(x, y0), P(x, y1), stroke: 6pt + rgb("#555555"))
  }
  // 流带（贝塞尔带状填充近似）
  for k in range(24) {
    let t = k / 23
    let ys = y0 + 15 + t * (y1 - y0 - 40)
    let ym = y0 + 40 + calc.rem(k * 7 + 5, 20) / 19 * (y1 - y0 - 90)
    let ye = y0 + 10 + calc.rem(k * 11 + 3, 22) / 21 * (y1 - y0 - 30)
    let col = if calc.rem(k, 3) == 0 { RD } else { GY }
    draw.bezier(P(40, ys), P(300, ym), P(120, ys), P(220, ym), stroke: 3.5pt + col)
    draw.bezier(P(300, ym), P(560, ye), P(380, ym), P(480, ye), stroke: 3.5pt + col)
  }
  // 右侧特征标签
  for (k, f) in feats.enumerate() {
    let y = y0 + 8 + k * ((y1 - y0 - 20) / feats.len())
    draw.content(P(585, y), text(size: 7pt)[#f], anchor: "west")
  }
})
