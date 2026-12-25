// =====================================================================
// 图 27.2 —— 生产者国与进口国的补贴判定矩阵（价格水平与成本）
// 原图：fig_27_27_2.png（878×500? 实际约 878×500）
// 纵轴：End user price level；两条水平虚线：International market price
// 与 Production cost (LMRC)；两列：Producer country / Importing country。
// 灰色区域标记为 Subsidy。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 878
#let H0 = 500
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 关键几何
#let ax = 140      // 纵轴 x
#let x-mid = 495   // 两列分界
#let x-right = 860
#let y-top = 55
#let y-mkt = 183   // International market price
#let y-cost = 320  // Production cost (LMRC)
#let y-bot = 450

#let c-grey = rgb("#EFEFEF")
#let dash-st = (paint: luma(90), thickness: 0.9pt, dash: "dashed")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 灰色补贴区域：右列中段 + 两列底段
  draw.rect(P(x-mid, y-mkt), P(x-right, y-cost), fill: c-grey, stroke: none)
  draw.rect(P(ax, y-cost), P(x-right, y-bot), fill: c-grey, stroke: none)

  // 水平虚线
  draw.line(P(ax, y-mkt), P(x-right, y-mkt), stroke: dash-st)
  draw.line(P(ax, y-cost), P(x-right, y-cost), stroke: dash-st)
  // 竖直虚线
  draw.line(P(x-mid, y-top), P(x-mid, y-bot), stroke: dash-st)
  draw.line(P(x-right, y-top), P(x-right, y-bot), stroke: dash-st)

  // 坐标轴（纵轴带向上箭头）
  draw.line(P(ax, y-bot), P(ax, y-top), stroke: (paint: black, thickness: 1pt))
  draw.line(P(ax - 5, y-top + 8), P(ax, y-top - 4), P(ax + 5, y-top + 8), close: true, fill: black, stroke: none)
  draw.line(P(ax, y-bot), P(x-right, y-bot), stroke: (paint: black, thickness: 1pt))

  // 轴标题（左上方两行）
  txt(155, 14, "终端用户", size: 10pt, anchor: "west")
  txt(155, 32, "价格水平", size: 10pt, anchor: "west")

  // 左侧水平线标签
  txt(132, 168, "国际市场价格", size: 9pt, anchor: "east")
  txt(132, 305, "生产成本", size: 9pt, anchor: "east")
  txt(132, 322, "（长期边际成本）", size: 7.2pt, anchor: "east")

  // 单元格文字
  let c1 = 318
  let c2 = 677
  txt(c1, 118, "无补贴", size: 10pt)
  txt(c2, 118, "无补贴", size: 10pt)
  txt(c1, 250, "无补贴，但有机会成本", size: 10pt)
  txt(c2, 250, "补贴", size: 10pt)
  txt(c1, 385, "补贴", size: 10pt)
  txt(c2, 385, "补贴", size: 10pt)

  // 底部列标签
  txt(c1, 478, "生产国", size: 10pt)
  txt(c2, 478, "进口国", size: 10pt)
})
