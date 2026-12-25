// ============================================================
// 图 4.4 荟萃分析功能的概念概述（效应量类型 → meta 函数树）
// 原图：ch04_ch04-0126_0_meta_flow_sep.png（1060×848）
// 自上而下：Effect Size Data → Uncalculated / Precalculated → 类型 → 函数 → Further Analysis。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1060
#let H = 848
#let k = kit(W, H, wcm: 12.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let pl = k.pl

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

// 节点：中心 (x,y)、宽 w、高 h、文字
#let node(x, y, w, h, label, fs: 6.5pt) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: st(ink, 0.7pt))
  txt(x, y, label, size: fs)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 连线（先画线、后盖白底节点） ----------------
  // 顶层 → 第二层
  ln((640, 52), (460, 184))
  ln((720, 52), (900, 184))
  // Uncalculated → continuous / binary
  ln((400, 204), (210, 332))
  ln((440, 204), (575, 332))
  // Precalculated → continuous / binary
  ln((935, 204), (912, 332))
  ln((945, 204), (978, 332))
  // continuous → Mean / SMD / Correlation
  ln((180, 352), (67, 480))
  ln((180, 352), (182, 471))
  ln((180, 352), (297, 480))
  // binary → Rate / Proportion / IRR / Odds Ratio / Risk Ratio
  ln((600, 352), (430, 480))
  ln((600, 352), (510, 480))
  ln((603, 352), (603, 471))
  ln((610, 352), (685, 480))
  ln((620, 352), (785, 480))
  // 函数节点接至底部
  for x in (67, 182, 297, 420, 518, 603, 741, 940) { ln((x, 651), (x, 785)) }
  // 第三层 → 函数节点
  ln((67, 500), (67, 631))
  ln((182, 509), (182, 631))
  ln((297, 500), (297, 631))
  ln((420, 500), (420, 631))
  ln((518, 500), (518, 631))
  ln((603, 509), (603, 631))
  ln((695, 500), (741, 631))
  ln((790, 500), (741, 631))
  // metagen 上游（Log-transform）
  pl(((902, 352), (902, 550), (940, 631)))
  ln((986, 352), (986, 490))
  txt(972, 490, [Log-transform], size: 7pt, anchor: "west")

  // ---------------- 节点 ----------------
  node(680, 42, 104, 22, [Effect Size Data])
  node(420, 194, 102, 22, [Uncalculated])
  node(940, 194, 102, 22, [Precalculated])
  node(180, 342, 80, 22, [continuous])
  node(600, 342, 58, 22, [binary])
  node(902, 342, 80, 22, [continuous])
  node(986, 342, 58, 22, [binary])

  node(67, 490, 50, 22, [Mean])
  node(182, 490, 108, 38, [(Standardized)\ Mean Difference])
  node(297, 490, 80, 22, [Correlation])
  node(420, 490, 48, 22, [Rate])
  node(518, 490, 80, 22, [Proportion])
  node(603, 490, 88, 38, [Incidence\ Rate Ratio])
  node(695, 490, 80, 22, [Odds Ratio])
  node(790, 490, 74, 22, [Risk Ratio])

  node(67, 641, 72, 22, [metamean])
  node(182, 641, 80, 22, [metacont])
  node(297, 641, 72, 22, [metacor])
  node(420, 641, 72, 22, [metarate])
  node(518, 641, 72, 22, [metaprop])
  node(603, 641, 72, 22, [metainc])
  node(741, 641, 72, 22, [metabin])
  node(940, 641, 72, 22, [metagen])

  // ---------------- 底部汇总条 ----------------
  draw.rect(P(40, 785), P(975, 818), fill: white, stroke: st(ink, 0.8pt))
  txt(510, 795, [Further Analysis], size: 7pt)
  txt(510, 809, [forest, eggers.test, influenceAnalysis, metareg, ...], size: 7pt, font: "Courier New")
})
