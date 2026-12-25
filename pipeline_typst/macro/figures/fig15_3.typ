// =====================================================================
// 图 15.3 —— 利率下降对均衡产出与货币存量/价格的影响
// 原图：pipeline_typst/macro/figures/fig15_3.png（1334×438 px）
// 左图：IS–LM（i 与 Y）；右图：IS–LM 的另一种表述（M 与 Y）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 438 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(0, 150, 40)
#let yellow = rgb(235, 175, 20)

#context canvas({
  draw.rect(P(0, 0), P(1334, 438), fill: white, stroke: none)

  // ================= 左图：i–Y =================
  draw.line(P(262, 335), P(262, 22), stroke: 0.7pt)
  draw.line(P(256, 33), P(262, 20), P(268, 33), close: true, fill: black, stroke: none)
  draw.line(P(262, 335), P(640, 335), stroke: 0.7pt)
  draw.line(P(629, 330), P(641, 335), P(629, 340), close: true, fill: black, stroke: none)
  draw.content(P(245, 22), text(size: 12pt, style: "italic")[i], anchor: "center")
  draw.content(P(638, 362), text(size: 12pt, style: "italic")[Y], anchor: "center")

  // IS 曲线（黄色，向右下方）
  let is = ((310,82),(345,140),(375,185),(400,215),(425,240),(455,262),(490,278),(537,285))
  draw.hobby(..is.map(p => P(p.at(0), p.at(1))), stroke: 1pt + yellow)
  draw.content(P(548, 288), text(size: 11pt, style: "italic")[IS], anchor: "center")

  // 两条 LM 水平线
  draw.line(P(262, 208), P(522, 208), stroke: 1pt + green)
  draw.line(P(262, 245), P(522, 245), stroke: 1pt + red)
  draw.content(P(540, 208), text(size: 11pt, style: "italic")[LM], anchor: "center")
  draw.content(P(540, 245), text(size: 11pt, style: "italic")[LM′], anchor: "center")

  // 均衡点 A、B
  draw.circle(P(390, 208), radius: 3.2 * u, fill: black, stroke: none)
  draw.circle(P(430, 245), radius: 3.2 * u, fill: black, stroke: none)
  draw.content(P(395, 188), text(size: 12pt, style: "italic")[A], anchor: "center")
  draw.content(P(445, 232), text(size: 12pt, style: "italic")[B], anchor: "center")
  draw.line(P(390, 208), P(390, 335), stroke: 0.7pt, dash: (2pt, 2pt))
  draw.line(P(430, 245), P(430, 335), stroke: 0.7pt, dash: (2pt, 2pt))
  draw.content(P(390, 352), text(size: 11pt)[#text(style: "italic")[Y]#super[#text("*")]], anchor: "center")
  draw.content(P(432, 352), text(size: 11pt)[#text(style: "italic")[Y]#super[#text("*")]′], anchor: "center")
  draw.content(P(245, 208), text(size: 11pt)[#text(style: "italic")[ī]], anchor: "center")
  draw.content(P(245, 245), text(size: 11pt)[#text(style: "italic")[ī]′], anchor: "center")

  // ================= 右图：M–Y =================
  draw.line(P(651, 335), P(651, 22), stroke: 0.7pt)
  draw.line(P(645, 33), P(651, 20), P(657, 33), close: true, fill: black, stroke: none)
  draw.line(P(651, 335), P(975, 335), stroke: 0.7pt)
  draw.line(P(964, 330), P(976, 335), P(964, 340), close: true, fill: black, stroke: none)
  draw.content(P(634, 22), text(size: 12pt, style: "italic")[M], anchor: "center")
  draw.content(P(975, 362), text(size: 12pt, style: "italic")[Y], anchor: "center")

  // 两条 IS 竖线
  draw.line(P(745, 90), P(745, 335), stroke: 1pt + yellow)
  draw.line(P(798, 90), P(798, 335), stroke: 0.7pt + yellow)
  draw.content(P(735, 62), text(size: 11pt)[#text(style: "italic")[IS]#sub[#text(style: "italic")[ī]]], anchor: "center")
  draw.content(P(822, 62), text(size: 11pt)[#text(style: "italic")[IS]#sub[#text(style: "italic")[ī]′]], anchor: "center")

  // 两条 LM 曲线
  let lm-red = ((700,252),(730,242),(760,228),(780,210),(798,180),(815,150),(835,120),(855,98),(866,88))
  let lm-green = ((710,290),(730,278),(745,265),(770,248),(795,225),(820,198),(845,165),(870,125),(900,92))
  draw.hobby(..lm-red.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.hobby(..lm-green.map(p => P(p.at(0), p.at(1))), stroke: 1pt + green)
  draw.content(P(880, 60), text(size: 11pt, style: "italic")[LM], anchor: "center")
  draw.content(P(906, 98), text(size: 11pt, style: "italic")[LM], anchor: "center")

  // 均衡点 A、B
  draw.circle(P(745, 265), radius: 3.2 * u, fill: black, stroke: none)
  draw.circle(P(798, 180), radius: 3.2 * u, fill: black, stroke: none)
  draw.content(P(755, 245), text(size: 12pt, style: "italic")[A], anchor: "center")
  draw.content(P(808, 160), text(size: 12pt, style: "italic")[B], anchor: "center")
  draw.line(P(651, 180), P(798, 180), stroke: 0.7pt, dash: (2pt, 2pt))
  draw.line(P(651, 265), P(745, 265), stroke: 0.7pt, dash: (2pt, 2pt))
  draw.line(P(745, 265), P(745, 335), stroke: 0.7pt, dash: (2pt, 2pt))
  draw.line(P(798, 180), P(798, 335), stroke: 0.7pt, dash: (2pt, 2pt))
  draw.content(P(648, 180), text(size: 11pt)[#text(style: "italic")[M]#super[#text("*")]′], anchor: "east")
  draw.content(P(648, 265), text(size: 11pt)[#text(style: "italic")[M]#super[#text("*")]], anchor: "east")
  draw.content(P(738, 352), text(size: 11pt)[#text(style: "italic")[Y]#super[#text("*")]], anchor: "center")
  draw.content(P(808, 352), text(size: 11pt)[#text(style: "italic")[Y]#super[#text("*")]′], anchor: "center")
  draw.content(P(860, 262), text(size: 12pt)[#text(style: "italic")[ī]′ < #text(style: "italic")[ī]], anchor: "center")
})
