// =====================================================================
// 图 15.1 —— 2050 年珊瑚礁水质改善计划中的目标（专栏 15.1）
// 原图：figures/fig15.1.jpg（912×519 px，书内中文版）
// 三条水平色带：Human 方面（浅黄）、土地集水管理（浅橙）、水质量（浅蓝），
// 每条带内为对应的目标框与文字。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let px-w = 912
#let px-h = 519
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-ink = rgb("#2b2b2b")

// 色带
#let band(y1, y2, fill) = draw.rect(P(4, y1), P(px-w - 4, y2), fill: fill, stroke: (paint: rgb("#777777"), thickness: 0.8pt))
// 目标框（白底细黑边）
#let obox(x1, y1, x2, y2, lines, sz: 9pt, dy: 20) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb(255, 255, 255, 200), stroke: (paint: c-ink, thickness: 1.0pt))
  for i in range(lines.len()) {
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2 + (i - (lines.len() - 1) / 2) * dy),
      anchor: "center", text(size: sz, fill: c-ink, lines.at(i)))
  }
}
#let vlab(x, y, s, sz: 11pt) = draw.content(P(x, y), anchor: "center",
  text(size: sz, fill: c-ink, rotate(-90deg, reflow: true, s)))

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 三条色带 ----------
  band(4, 164, rgb("#fbf4cc"))     // Human 方面
  band(168, 342, rgb("#f0c8ae"))   // 土地集水管理
  band(346, 514, rgb("#d6e2ee"))   // 水质量

  // ---------- Human 方面 ----------
  draw.content(P(82, 84), anchor: "center", text(size: 12pt, fill: c-ink)[人类方面])
  obox(166, 58, 825, 126, ([社区和土地管理积极参与改善水质的计划], [水质结果改善]), sz: 10.5pt, dy: 24)

  // ---------- 土地集水管理 ----------
  draw.content(P(58, 242), anchor: "center", text(size: 9.5pt, fill: c-ink)[土地集水区])
  draw.content(P(58, 264), anchor: "center", text(size: 9.5pt, fill: c-ink)[管理])
  obox(122, 202, 276, 308, ([90% 优先区域], [采用最佳], [管理实践]), sz: 8.6pt, dy: 25)
  obox(290, 202, 446, 308, ([城市、工业], [及公共土地的], [管理显示出], [改善趋势]), sz: 8.4pt, dy: 23)
  obox(480, 200, 642, 262, ([河岸带植被], [覆盖增加]), sz: 9.5pt, dy: 24)
  obox(474, 266, 648, 330, ([天然湿地], [无净损失]), sz: 9.5pt, dy: 24)
  obox(676, 198, 884, 310, ([90% 的牧场], [在旱季后期], [地表覆盖], [超过 70%]), sz: 9.2pt, dy: 23)

  // ---------- 水质量 ----------
  draw.content(P(46, 428), anchor: "center", text(size: 12pt, fill: c-ink)[水质])
  obox(106, 378, 274, 478, ([减少 20%], [流域末端], [人为沉积物], [负荷]), sz: 8.4pt, dy: 22)
  obox(290, 378, 458, 478, ([减少 60%], [流域末端], [人为溶解], [无机氮负荷]), sz: 8.4pt, dy: 22)
  obox(476, 378, 648, 478, ([减少 20%], [流域末端], [人为颗粒物], [营养负荷]), sz: 8.4pt, dy: 22)
  obox(670, 378, 886, 482, ([保护至少 99%], [的水生物种], [在流域末端], [免受农药], [有害影响]), sz: 7.9pt, dy: 19)
})
