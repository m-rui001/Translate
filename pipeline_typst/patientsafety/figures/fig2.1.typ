// =====================================================================
// 图 2.1 —— 临床风险管理者与患者安全管理者的活动
// 原图：fig2.1.png（612×246 px）
// 绿色底板上两列流程：左（Clinicians line / Clinical risk manager）
// ANTICIPATION → ASSESSMENT → IDENTIFICATION；右（Managerial line /
// Patient safety manager）CONTROL → ANALYSIS → MEASUREMENT；
// 同行之间以白色双向箭头相连。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let PW = 612
#let PH = 246
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-bg = rgb("#76a883")
#let c-ink = rgb("#17251c")

// 向上箭头（白色实心）
#let up-arrow(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2 + 8), stroke: (paint: white, thickness: 2.6pt))
  draw.line(P(x, y2 - 4), P(x - 7, y2 + 12), P(x + 7, y2 + 12), fill: white, stroke: none, close: true)
}
// 水平双向箭头（白色）
#let darrow(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: white, thickness: 2.4pt))
  draw.line(P(x1, y), P(x1 + 14, y - 6), P(x1 + 14, y + 6), fill: white, stroke: none, close: true)
  draw.line(P(x2, y), P(x2 - 14, y - 6), P(x2 - 14, y + 6), fill: white, stroke: none, close: true)
}
// 带下划线的标题词
#let word(cx, y, w, txt) = {
  let t = text(size: 11pt, fill: c-ink)[#txt]
  let wid = measure(t).width
  draw.content(P(cx, y), t, anchor: "center")
  draw.line(P(cx - 82, y + 13), P(cx + 82, y + 13), stroke: (paint: c-ink, thickness: 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: c-bg, stroke: none)

  // ---------- 左列 ----------
  word(128, 40, 0, [ANTICIPATION])
  up-arrow(122, 95, 62)
  word(122, 112, 0, [ASSESSMENT])
  up-arrow(122, 170, 136)
  word(122, 185, 0, [IDENTIFICATION])
  draw.content(P(112, 212), text(size: 9.8pt, fill: white)[Clinicians line], anchor: "center")
  draw.content(P(112, 234), text(size: 9.8pt, fill: white)[Clinical risk manager], anchor: "center")

  // ---------- 右列 ----------
  word(462, 38, 0, [CONTROL])
  up-arrow(462, 92, 58)
  word(462, 110, 0, [ANALYSIS])
  up-arrow(462, 168, 134)
  word(462, 184, 0, [MEASUREMENT])
  draw.content(P(455, 212), text(size: 9.8pt, fill: white)[Managerial line], anchor: "center")
  draw.content(P(455, 234), text(size: 9.8pt, fill: white)[Patient safety manager], anchor: "center")

  // ---------- 水平双向箭头 ----------
  darrow(246, 362, 46)
  darrow(246, 362, 114)
  darrow(246, 362, 186)
})
