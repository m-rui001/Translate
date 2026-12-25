// =====================================================================
// 图 18.1 —— 债务 d 与赤字路径（T 时刻的跳跃）
// 原图：pipeline_typst/macro/figures/fig18_1.png（1334×929 px）
// 说明：原截图下方带有正文 “Evaluating (18.1) at time T we have” 及公式 (18.29)，
//       属于正文重复内容，本图仅重绘上方的图（高 720 px），已在报告中注明需裁剪。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 20, 20)

#let debt = ((561,274),(600,273),(640,268),(680,258),(710,240),(735,210),(752,185),(763,179))
#let deficit = ((561,512),(600,513),(640,519),(680,530),(710,546),(735,570),(752,605),(760,635),(763,655))

#context canvas({
  draw.rect(P(0, 0), P(1334, 720), fill: white, stroke: none)

  // ---------- 上：Debt ----------
  draw.line(P(561, 340), P(561, 30), stroke: 0.7pt)
  draw.line(P(555, 42), P(561, 28), P(567, 42), close: true, fill: black, stroke: none)
  draw.line(P(561, 340), P(870, 340), stroke: 0.7pt)
  draw.line(P(858, 335), P(871, 340), P(858, 345), close: true, fill: black, stroke: none)
  draw.content(P(518, 33), text(size: 12pt, style: "italic")[债务], anchor: "center")
  draw.content(P(542, 274), text(size: 12pt)[#text(style: "italic")[d]#sub[0]], anchor: "center")
  draw.content(P(880, 340), text(size: 12pt, style: "italic")[t], anchor: "center")
  draw.content(P(763, 357), text(size: 12pt, style: "italic")[T], anchor: "center")
  draw.content(P(763, 392), text(size: 12pt, style: "italic")[T], anchor: "center")

  draw.hobby(..debt.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.line(P(763, 179), P(855, 179), stroke: 1pt + red)
  draw.line(P(763, 179), P(763, 340), stroke: 0.7pt, dash: (1pt, 3pt))

  // ---------- 下：Deficit ----------
  draw.line(P(561, 398), P(870, 398), stroke: 0.7pt)
  draw.line(P(858, 393), P(871, 398), P(858, 403), close: true, fill: black, stroke: none)
  draw.line(P(561, 398), P(561, 718), stroke: 0.7pt)
  draw.line(P(555, 706), P(561, 719), P(567, 706), close: true, fill: black, stroke: none)
  draw.content(P(515, 712), text(size: 12pt, style: "italic")[赤字], anchor: "center")
  draw.content(P(878, 402), text(size: 12pt, style: "italic")[t], anchor: "center")

  draw.hobby(..deficit.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.line(P(763, 398), P(763, 655), stroke: 1pt + red)
  draw.line(P(763, 398), P(855, 398), stroke: 1pt + red)
})
