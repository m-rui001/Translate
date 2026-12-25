// =====================================================================
// 图 4.35 —— 现有方法与新方法的流程对比（箭头块流程图）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-35.png（1000×225 px）
// 画面：五个自左向右的箭头形工序块 (i)–(v)：
//   (i) 制作物理模型 + 不确定性；(ii) 测量 + 不确定性；
//   (iii) 无量纲化；(iv) 缩放；(v) 不确定性缩放。
//   上方用虚线括号把 (i)–(iv) 归为“现有方法”，(v) 归为“新方法”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 15 / 1000
#set page(width: 15cm, height: 225 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 块的上/下沿与中点 y
#let ytop = 113
#let ymid = 164
#let ybot = 215
#let depth = 27     // 箭头尖/凹口深度

// 画一个箭头块：xL 为左边界矩形 x，xR 为右边界矩形 x；first 表示左端为平边
#let arrow-block(xL, xR, first: false) = {
  let pts = if first {
    (
      (xL, ytop), (xR, ytop), (xR + depth, ymid), (xR, ybot),
      (xL, ybot),
    )
  } else {
    (
      (xL, ytop), (xR, ytop), (xR + depth, ymid), (xR, ybot),
      (xL, ybot), (xL + depth, ymid),
    )
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.2pt + c-ink)
}

// 文字辅助
#let T(x, y, body, sz) = draw.content(P(x, y), text(size: sz, fill: c-ink, body), anchor: "center")

#canvas({
  draw.rect(P(0, 0), P(1000, 225), fill: white, stroke: none)

  // --- 1. 五个箭头块（左边界 / 右边界矩形 x 由原图量取）---
  let blocks = ((10, 226), (238, 406), (419, 586), (599, 767), (779, 947))
  for (i, (xL, xR)) in blocks.enumerate() {
    arrow-block(xL, xR, first: i == 0)
  }

  // --- 2. 上方“现有方法 / 新方法”虚线括号 ---
  let dot = (paint: c-ink, thickness: 0.9pt, dash: "dotted")
  // 现有方法：横跨 (i)–(iv)，两端向下短竖线
  draw.line(P(16, 44), P(755, 44), stroke: dot)
  draw.line(P(16, 44), P(16, 56), stroke: 0.9pt + c-ink)
  draw.line(P(755, 44), P(755, 56), stroke: 0.9pt + c-ink)
  // 新方法：横跨 (v)
  draw.line(P(770, 44), P(932, 44), stroke: dot)
  draw.line(P(770, 44), P(770, 56), stroke: 0.9pt + c-ink)
  draw.line(P(932, 44), P(932, 56), stroke: 0.9pt + c-ink)
  T(300, 24, [现有方法], 11pt)
  T(858, 24, [新方法], 11pt)

  // --- 3. 罗马数字编号 (i)–(v) ---
  T(89, 98, text(style: "italic")[(i)], 12pt)
  T(275, 98, text(style: "italic")[(ii)], 12pt)
  T(474, 98, text(style: "italic")[(iii)], 12pt)
  T(662, 98, text(style: "italic")[(iv)], 12pt)
  T(840, 98, text(style: "italic")[(v)], 12pt)

  // --- 4. 块内文字 ---
  // (i) 制作 / 物理模型 / + 不确定性（左对齐，x=22）
  draw.content(P(22, 135), text(size: 12pt)[制作], anchor: "west")
  draw.content(P(22, 166), text(size: 12pt)[物理模型], anchor: "west")
  draw.content(P(22, 199), text(size: 12pt)[#("+ 不确定性")], anchor: "west")
  // (ii) 测量 / + / 不确定性（居中于 x=328）
  T(318, 135, [测量], 10pt)
  T(318, 162, [#("+")], 11pt)
  T(318, 199, [不确定性], 12pt)
  // (iii) 无量纲 / 化（居中于 x=505）
  T(505, 165, [无量纲], 10pt)
  T(505, 192, [化], 11pt)
  // (iv) 缩放（居中于 x=684）
  T(684, 164, [缩放], 12pt)
  // (v) 不确定性 / 缩放（居中于 x=864）
  T(862, 142, [不确定性], 12pt)
  T(862, 175, [缩放], 12pt)
})
