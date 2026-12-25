// =====================================================================
// 图 11.2 —— 债券存量与储蓄在 T′ 前的递增路径
// 原图：pipeline_typst/macro/figures/fig11_2.png（1334×823 px）
// 红色曲线从 b0 / s0 加速上升，在 T′ 时刻达到峰值（竖直点线标出）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 823 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)

#let bond-curve = ((493,212),(530,208),(570,203),(610,194),(650,175),(678,148),(696,102))
#let sav-curve = ((493,582),(530,578),(570,573),(610,563),(650,544),(678,517),(696,474))

#context canvas({
  draw.rect(P(0, 0), P(1334, 823), fill: white, stroke: none)

  // ---------- 上：债券 ----------
  draw.line(P(493, 343), P(493, 25), stroke: 0.7pt)
  draw.line(P(487, 36), P(493, 24), P(499, 36), close: true, fill: black, stroke: none)
  draw.line(P(493, 343), P(802, 343), stroke: 0.7pt)
  draw.line(P(792, 338), P(805, 343), P(792, 348), close: true, fill: black, stroke: none)
  draw.content(P(425, 35), text(size: 11pt, style: "italic")[债券], anchor: "center")
  draw.content(P(465, 215), text(size: 10pt)[#text(style: "italic")[b]#sub[0]], anchor: "center")
  draw.content(P(813, 343), text(size: 10pt, style: "italic")[t], anchor: "center")
  draw.content(P(693, 360), text(size: 10pt)[#text(style: "italic")[T]#super[′]], anchor: "center")
  draw.hobby(..bond-curve.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.line(P(696, 102), P(696, 343), stroke: 0.7pt, dash: (1.5pt, 2pt))

  // ---------- 下：储蓄 ----------
  draw.line(P(493, 710), P(802, 710), stroke: 0.7pt)
  draw.line(P(792, 705), P(805, 710), P(792, 715), close: true, fill: black, stroke: none)
  draw.line(P(493, 710), P(493, 392), stroke: 0.7pt)
  draw.line(P(487, 404), P(493, 391), P(499, 404), close: true, fill: black, stroke: none)
  draw.content(P(425, 405), text(size: 11pt, style: "italic")[储蓄], anchor: "center")
  draw.content(P(465, 585), text(size: 10pt)[#text(style: "italic")[s]#sub[0]], anchor: "center")
  draw.content(P(813, 710), text(size: 10pt, style: "italic")[t], anchor: "center")
  draw.content(P(693, 727), text(size: 10pt)[#text(style: "italic")[T]#super[′]], anchor: "center")
  draw.hobby(..sav-curve.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.line(P(696, 474), P(696, 710), stroke: 0.7pt, dash: (1.5pt, 2pt))
})
