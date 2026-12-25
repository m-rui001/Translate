// =====================================================================
// 图 16.4 —— 最低工资 w* 下的劳动力过剩（unemployment）与工人剩余
// 原图：pipeline_typst/macro/figures/fig16_4.png（1334×692 px）
// 阴影矩形（斜线填充）表示 w* 之上的工人剩余；括号标出失业规模。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 692 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(20, 150, 50)
#let yellow = rgb(230, 175, 20)

#let ls = ((535,477),(560,467),(590,450),(620,432),(660,405),(700,375),(730,342),(760,310),(790,280),(820,245),(850,215),(890,180),(920,150),(950,120),(965,108))

#context canvas({
  draw.rect(P(0, 0), P(1334, 692), fill: white, stroke: none)

  // 阴影区中的 45° 斜线
  let x1 = 463
  let x2 = 738
  let y1 = 228
  let y2 = 363
  for k in range(0, 12) {
    // 直线 x + y = c，按 c 递增；求与矩形交段
    let c = x1 + y1 + 15 + k * 26
    let xa = calc.max(x1, c - y2)
    let xb = calc.min(x2, c - y1)
    if xa < xb {
      draw.line(P(xa, c - xa), P(xb, c - xb), stroke: 0.7pt)
    }
  }

  // 坐标轴
  draw.line(P(452, 590), P(452, 30), stroke: 0.7pt)
  draw.line(P(446, 42), P(452, 28), P(458, 42), close: true, fill: black, stroke: none)
  draw.line(P(452, 590), P(1018, 590), stroke: 0.7pt)
  draw.line(P(1006, 585), P(1019, 590), P(1006, 595), close: true, fill: black, stroke: none)
  draw.content(P(435, 35), text(size: 12pt, style: "italic")[w], anchor: "center")
  draw.content(P(1012, 615), text(size: 12pt, style: "italic")[L], anchor: "center")

  // 三条曲线
  draw.hobby(..ls.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.line(P(650, 138), P(970, 450), stroke: 1pt + green)
  draw.line(P(620, 152), P(860, 575), stroke: 1pt + yellow)
  draw.content(P(980, 112), text(size: 12pt)[#text(style: "italic")[L]#super[#text(style: "italic")[s]]], anchor: "center")
  draw.content(P(985, 465), text(size: 12pt)[#text(style: "italic")[L]#super[#text(style: "italic")[d]]], anchor: "center")
  draw.content(P(870, 575), text(size: 12pt, style: "italic")[MI], anchor: "center")

  // 虚线矩形与引导线
  draw.line(P(452, 228), P(880, 228), stroke: 0.8pt, dash: (4pt, 3pt))
  draw.line(P(452, 363), P(738, 363), stroke: 0.8pt, dash: (4pt, 3pt))
  draw.line(P(738, 228), P(738, 590), stroke: 0.8pt, dash: (4pt, 3pt))
  draw.content(P(438, 222), text(size: 12pt)[#text(style: "italic")[w]#super[#text("*")]], anchor: "east")

  // unemployment 括号与文字
  draw.content(P(815, 190), text(size: 12pt, style: "italic")[失业], anchor: "center")
  draw.line(P(738, 214), P(760, 214), stroke: 0.7pt)
  draw.line(P(760, 214), P(786, 208), stroke: 0.7pt)
  draw.line(P(786, 208), P(815, 206), stroke: 0.7pt)
  draw.line(P(845, 206), P(860, 208), stroke: 0.7pt)
  draw.line(P(860, 208), P(878, 214), stroke: 0.7pt)
  draw.line(P(878, 214), P(890, 214), stroke: 0.7pt)

  // 工人剩余标注与箭头
  draw.line(P(390, 300), P(520, 303), stroke: 0.8pt)
  draw.line(P(508, 298), P(524, 304), P(508, 309), close: true, fill: black, stroke: none)
  draw.content(P(395, 312), text(size: 12pt, style: "italic")[工人的], anchor: "center")
  draw.content(P(395, 340), text(size: 12pt, style: "italic")[盈余], anchor: "center")
})
