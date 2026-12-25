// =====================================================================
// 图 7.59 —— 随面积变化的工艺时间（预热 / 建造 / 冷却）
// 原图：figures/fig7.59.jpg（409×181）
// 结构：左侧向上箭头与时间标注（2–4 h、5–10 h）；中间蓝框矩形
//       上下为暖/冷色窄条，中间白区标 成形。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 409
#let H = 181
#let kit = kit(W, H, wcm: 10.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左侧向上箭头
  ln((90, 172), (90, 30), stroke: st(rgb("#4a6a9a"), 2.0pt))
  pl(((78, 42), (102, 42), (90, 14)), close: true, fill: rgb("#4a6a9a"), stroke: none)
  // 左侧时间标注
  txt(4, 34, [5-10 h], size: 12pt, fill: black, anchor: "west")
  txt(4, 154, [2-4 h], size: 12pt, fill: black, anchor: "west")

  // 中间矩形（蓝边）
  draw.rect(P(108, 14), P(286, 172), fill: white, stroke: 1.4pt + rgb("#4a6a9a"))
  // 顶部冷区（蓝）
  draw.rect(P(110, 16), P(284, 34), fill: rgb("#6a8fc0"), stroke: none)
  // 底部暖区（红）
  draw.rect(P(110, 152), P(284, 170), fill: rgb("#c0402a"), stroke: none)

  // 右侧文字
  txt(296, 26, [冷却], size: 12pt, fill: black, anchor: "west", weight: "bold")
  txt(296, 92, [成形], size: 12pt, fill: black, anchor: "west", weight: "bold")
  txt(296, 160, [预热], size: 12pt, fill: black, anchor: "west", weight: "bold")
})
