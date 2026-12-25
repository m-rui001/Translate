// =====================================================================
// 图 5.1 —— 杆中微元段的纵向位移与截面收缩示意
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_1.png（874×376 px）
// 杆截面自左向右变细；x 与 x+dx 两截面分别有位移 ξ(x)、ξ(x+dx)；
// 上侧标宽度 w，右侧标 w-Δw。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 874
#let Hp = 376
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "en")

#let ink = luma(20)
#let st = 1.8pt + ink
#let thin = 1.1pt + ink

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ---------- 变截面杆（左粗右细的梯形） ----------
  draw.line(P(70, 105), P(760, 143), stroke: st)
  draw.line(P(70, 238), P(760, 212), stroke: st)
  draw.line(P(70, 105), P(70, 238), stroke: st)
  draw.line(P(760, 143), P(760, 212), stroke: st)

  // 中间微元段（x 与 x+dx 之间）用虚线边界
  // x 截面（左侧粗端），x+dx 截面（右侧）
  draw.line(P(330, 110), P(330, 232), stroke: (paint: ink, thickness: 1.3pt, dash: (5pt, 3pt)))
  draw.line(P(480, 118), P(480, 226), stroke: (paint: ink, thickness: 1.3pt, dash: (5pt, 3pt)))

  // ---------- 位移标注 ξ(x)、ξ(x+dx)（小箭头在截面左/上方） ----------
  // 左截面处的位移箭头（向右，位于 x 截面上方）
  draw.line(P(300, 76), P(360, 76), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.content(P(290, 68), anchor: "east", text(size: 10.5pt)[ξ(x)])
  // 右截面处的位移箭头（位于 x+dx 截面上方）
  draw.line(P(452, 90), P(512, 90), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.content(P(444, 82), anchor: "east", text(size: 10.5pt)[ξ(x + dx)])

  // ---------- 截面位置标注 x、x+dx（下方） ----------
  draw.line(P(330, 232), P(330, 320), stroke: 0.8pt + ink)
  draw.line(P(480, 226), P(480, 320), stroke: 0.8pt + ink)
  draw.content(P(330, 328), anchor: "north", text(size: 10.5pt, style: "italic")[x])
  draw.content(P(480, 328), anchor: "north", text(size: 10.5pt, style: "italic")[x + dx])

  // ---------- 顶部宽度 w ----------
  draw.line(P(70, 105), P(70, 48), stroke: 0.8pt + ink)
  draw.line(P(330, 110), P(330, 48), stroke: 0.8pt + ink)
  draw.line(P(78, 60), P(322, 60), stroke: thin, mark: (start: "stealth", end: "stealth"))
  draw.content(P(200, 52), anchor: "south", text(size: 10.5pt, style: "italic")[w])

  // ---------- 右侧宽度 w-Δw（竖向尺寸） ----------
  draw.line(P(760, 143), P(806, 143), stroke: 0.8pt + ink)
  draw.line(P(760, 212), P(806, 212), stroke: 0.8pt + ink)
  draw.line(P(792, 149), P(792, 206), stroke: thin, mark: (start: "stealth", end: "stealth"))
  draw.content(P(800, 178), anchor: "west", text(size: 10pt)[w − Δw])
})
