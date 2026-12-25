// ============================================================
//  图：下肢本体感觉通路（FoN_OER_28-4_Lower-Limb-Proprioceptive-Pathway，1281x~600）
//  胸髓 Clarke 核 → 背侧脊髓小脑束 → 小脑；另一支交叉上行经内侧丘系
//  到丘脑腹后外侧核（VPL）；底部示背根神经节与背角。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  // 中线（虚线）
  draw.line(P(920, 60), P(920, 560), stroke: (paint: gray, thickness: 1.4pt, dash: (4pt, 4pt)))

  // 左侧解剖层级标签
  T(P(120, 185), [脑桥], size: 11.5pt)
  T(P(120, 285), [延髓], size: 11.5pt)
  T(P(120, 455), [胸段], size: 11.5pt)
  T(P(120, 485), [脊髓], size: 11.5pt)

  // ---------- 小脑（顶部左） ----------
  T(P(800, 50), [小脑], size: 11.5pt)
  ARR(P(800, 65), P(800, 100), stroke: 2pt + black, scale: 0.45)
  // VPL 丘脑（顶部右）
  T(P(1050, 80), [VPL], size: 11.5pt)
  T(P(1050, 108), [丘脑], size: 11.5pt)
  ARR(P(1050, 125), P(1050, 165), stroke: 2pt + black, scale: 0.45)
  // 内侧丘系（右上斜线）
  draw.line(P(1030, 300), P(1200, 180), stroke: 2.4pt + black)
  T(P(1110, 250), [内侧], size: 11pt, anchor: "start")
  T(P(1110, 278), [丘系], size: 11pt, anchor: "start")
  draw.line(P(1030, 300), P(1130, 225), stroke: 2pt + black)

  // ---------- 主要通路 ----------
  // 背根神经节与背角的输入（底部左侧）
  draw.line(P(560, 540), P(760, 540), stroke: 2.4pt + rgb("#e08a2e"))
  draw.circle(P(610, 540), radius: 0.07, fill: rgb("#e08a2e"), stroke: none)
  T(P(680, 500), [背根], size: 11pt)
  T(P(680, 528), [神经节], size: 11pt)
  T(P(880, 560), [背侧], size: 11pt)
  T(P(880, 588), [角], size: 11pt)
  // 背角 → Clarke 核（橙色向上）
  draw.line(P(760, 540), P(760, 420), stroke: 2.4pt + rgb("#e08a2e"))
  T(P(680, 420), [克拉克], size: 11pt)
  T(P(680, 448), [核团], size: 11pt)
  // Clarke 核 → 背侧脊髓小脑束（向左上至小脑）
  draw.line(P(760, 420), P(760, 390), P(620, 370), stroke: 2.4pt + black)
  draw.line(P(620, 370), P(610, 110), P(610, 250), P(610, 150), stroke: 2.4pt + black)
  // 到小脑顶部
  ARR(P(610, 110), P(610, 80), stroke: 2.4pt + black, scale: 0.45)
  draw.line(P(610, 110), P(790, 110), stroke: 2.4pt + rgb("#e08a2e"))
  // Clarke 核另一支 → 交叉并上行到 VPL（橙色）
  draw.line(P(760, 450), P(920, 450), stroke: 2.4pt + rgb("#e08a2e"))
  draw.line(P(920, 450), P(1050, 450), stroke: 2.4pt + rgb("#e08a2e"))
  draw.line(P(1050, 450), P(1050, 320), stroke: 2.4pt + rgb("#e08a2e"))
  draw.line(P(1050, 320), P(1050, 180), stroke: 2.4pt + rgb("#e08a2e"))
  ARR(P(1050, 180), P(1050, 160), stroke: 2.4pt + rgb("#e08a2e"), scale: 0.45)

  // 背侧脊髓小脑束标签
  T(P(500, 330), [背侧], size: 11pt, anchor: "end")
  T(P(500, 358), [脊髓小脑], size: 11pt, anchor: "end")
  T(P(500, 386), [束], size: 11pt, anchor: "end")
  ARR(P(505, 340), P(595, 365), stroke: 0.9pt + black, scale: 0.42)
  // 腹侧脊髓小脑束标签
  T(P(1130, 400), [腹侧], size: 11pt, anchor: "start")
  T(P(1130, 428), [脊髓小脑], size: 11pt, anchor: "start")
  T(P(1130, 456), [束], size: 11pt, anchor: "start")
  ARR(P(1125, 410), P(1070, 440), stroke: 0.9pt + black, scale: 0.42)
  // 近薄束核标签
  T(P(900, 300), [近薄束], size: 11pt)
  T(P(900, 328), [核团], size: 11pt)
  // 中线标签
  T(P(950, 575), [中线], size: 11pt, anchor: "start")
})
