// =====================================================================
// 图 22.5 —— 节点定价与输电阻塞两案例（A、B 两节点）
// 原图：fig_22_22_5.png（870×474 px）
// Case 1: No congestion（容量 2000 MW，网损 5%）；
// Case 2: With congestion（容量 20 MW，网损 5%）。
// 每个案例标出 A/B 节点供给侧参数、需求、Dispatch 与 LMP。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 870
#let H0 = 474
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

// 单个案例：y0 为该行顶部基线，参数为竖向偏移
#let case-row(y0, case-label, cap, gridloss, a-disp, a-lmp, b-disp, b-lmp) = {
  // 案例标题（左侧）
  txt(8, y0 + 135, case-label, size: 8.2pt, weight: "bold", anchor: "west")
  // 节点圆
  let ya = y0 + 125
  draw.circle(P(310, ya), radius: 28 * u * 1cm, fill: none, stroke: (paint: black, thickness: 1.2pt))
  txt(310, ya, "A", size: 10pt)
  draw.circle(P(700, ya), radius: 28 * u * 1cm, fill: none, stroke: (paint: black, thickness: 1.2pt))
  txt(700, ya, "B", size: 10pt)
  // 输电线路与箭头
  draw.line(P(338, ya), P(666, ya), stroke: (paint: black, thickness: 1.1pt))
  draw.line(P(655, ya - 5), P(669, ya), P(655, ya + 5), close: true, fill: black, stroke: none)

  // 节点 A 上方参数
  txt(310, y0 + 22, "供给200兆瓦", size: 8pt)
  txt(310, y0 + 40, "短期边际成本=30欧元/兆瓦时", size: 8pt)
  txt(310, y0 + 58, "需求50兆瓦", size: 8pt)
  // 节点 B 上方参数
  txt(700, y0 + 22, "供给200兆瓦", size: 8pt)
  txt(700, y0 + 40, "短期边际成本=40欧元/兆瓦时", size: 8pt)
  txt(700, y0 + 58, "需求100兆瓦", size: 8pt)
  // 线路容量与网损
  txt(505, y0 + 88, "容量：" + cap, size: 8pt)
  txt(505, y0 + 108, "网损：" + gridloss, size: 8pt)
  // 节点下方结果
  txt(310, y0 + 180, "调度" + a-disp, size: 8pt)
  txt(310, y0 + 198, "节点边际电价=" + a-lmp, size: 8pt)
  txt(700, y0 + 180, "调度" + b-disp, size: 8pt)
  txt(700, y0 + 198, "节点边际电价=" + b-lmp, size: 8pt)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // Case 1：无阻塞
  case-row(0, "情形1：无阻塞", "2000兆瓦", "5%", "约155兆瓦", "30欧元/兆瓦时", "=0兆瓦", "约31.6欧元/兆瓦时")
  // Case 2：有阻塞
  case-row(222, "情形2：有阻塞", "20兆瓦", "5%", "=70兆瓦", "30欧元/兆瓦时", "=81兆瓦", "40欧元/兆瓦时")
})
