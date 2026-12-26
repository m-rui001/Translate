// =====================================================================
// 图 6.11 —— 稳健设计策略（左列）与稳健设计效果（右列条目）对照表
// 原图：figures/fig06-11.png（787×652）
// 说明：纯文字/框线排版图，保留全部中文条目与项目符号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 787
#let H = 652
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 左列方框（多行居中，10pt 字号对应行距约 24px）
#let lbox(x0, y0, x1, y1, lines, size: 10pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(1pt, black))
  let n = lines.len()
  let lh = size / 1pt * 2.4
  for (i, s) in lines.enumerate() {
    let yy = (y0 + y1) / 2 + (i - (n - 1) / 2) * lh
    draw.content(P((x0 + x1) / 2, yy), text(size: size, lang: "zh", region: "cn")[#s], anchor: "center", padding: 0pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题
  txt(106, 24, [稳健设计], size: 11pt)
  txt(106, 46, [策略], size: 11pt)
  txt(500, 24, [稳健设计效果], size: 11pt)

  // ============ 第 1 组：确保清晰度 ============
  lbox(12, 104, 200, 148, ([确保清晰度],))
  txt(228, 98, [•], size: 9pt)
  txt(252, 98, [力流清晰：降低零部件], size: 9pt, anchor: "west")
  txt(252, 119, [偏差对力流功能的影响], size: 9pt, anchor: "west")
  txt(228, 142, [•], size: 9pt)
  txt(252, 142, [力流功能解耦：降低力流功能之间的相互影响], size: 9pt, anchor: "west")

  // ============ 第 2 组：降低敏感性与暴露扰动 ============
  lbox(12, 186, 200, 288, ([降低敏感性], [与暴露], [扰动]))
  txt(228, 210, [•], size: 9pt)
  txt(252, 210, [减少/消除扰动参数的影响], size: 9pt, anchor: "west")
  txt(228, 234, [•], size: 9pt)
  txt(252, 234, [降低扰动参数的作用], size: 9pt, anchor: "west")

  // ============ 第 3 组：优化过程链不确定性 ============
  lbox(12, 304, 216, 458, ([优化], [不确定性], [在过程链中的], [产生与累积], [过程链]))
  txt(228, 316, [•], size: 9pt)
  txt(252, 316, [过程链简化：通过零部件设计], size: 9pt, anchor: "west")
  txt(252, 337, [简化过程链的复杂性], size: 9pt, anchor: "west")
  txt(228, 362, [•], size: 9pt)
  txt(252, 362, [不敏感过程链：减少累积过程], size: 9pt, anchor: "west")
  txt(252, 383, [偏差对零部件性能的影响], size: 9pt, anchor: "west")
  txt(228, 408, [•], size: 9pt)
  txt(252, 408, [可调过程链：通过过程链中的], size: 9pt, anchor: "west")
  txt(252, 429, [自适应减少累积偏差], size: 9pt, anchor: "west")

  // ============ 第 4 组：降低关键生产/维护/服务过程的不确定性 ============
  lbox(12, 476, 220, 636, ([降低不确定性], [关键的], [生产、], [维护与], [服务过程]))
  txt(228, 492, [•], size: 9pt)
  txt(252, 492, [可监测过程：可检测关键], size: 9pt, anchor: "west")
  txt(252, 513, [零部件偏差], size: 9pt, anchor: "west")
  txt(228, 538, [•], size: 9pt)
  txt(252, 538, [更精确的过程：减少关键], size: 9pt, anchor: "west")
  txt(252, 559, [零部件性能的不确定性], size: 9pt, anchor: "west")
  txt(228, 584, [•], size: 9pt)
  txt(252, 584, [可靠过程：通过……降低出错可能性], size: 9pt, anchor: "west")
  txt(252, 605, [生产人员与用户], size: 9pt, anchor: "west")
})
