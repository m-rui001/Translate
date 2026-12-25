// 图 2.5 凸集 S 的边界（蓝色曲线）呈碗形
#set page(width: 12.4cm, height: 5.85cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 763
#let Hpx = 360
#let u = 12.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cFill = rgb("#7ec8dc")
  let cBlue = rgb("#1f4fa8")

  // 碗形边界曲线（从左端点经 p* 向右下延伸）
  let curve = (
    (55, 18), (95, 48), (140, 82), (180, 122), (200, 150), (225, 178),
    (265, 198), (320, 214), (390, 232), (470, 250), (550, 264),
    (630, 274), (690, 281), (720, 284),
  )
  // 填充曲线上方区域
  let pts = ((55, 18), (720, 18), (720, 284))
  for p in curve { pts.push(p) }
  let pp = ()
  for p in pts { pp.push(P(p.at(0), p.at(1))) }
  draw.line(..pp, close: true, fill: cFill, stroke: none)
  // 蓝色边界曲线
  let cp = ()
  for p in curve { cp.push(P(p.at(0), p.at(1))) }
  draw.line(..cp, stroke: (paint: cBlue, thickness: 1.8pt))

  // 坐标轴（虚线）
  arr(200, 320, 200, 22, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(215, 28, [$t$], size: 16pt)
  arr(200, 320, 745, 320, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(750, 322, [$v$], size: 16pt)

  // p* 点
  circ(200, 150, 5, fill: purple, stroke-color: purple, thick: 1pt)
  lbl(160, 150, [$p^*$], size: 17pt)
  arr(190, 158, 95, 152, color: ink, thick: 0.9pt, scale: 0.28)

  // 说明文字
  lbl(560, 300, [碗形], size: 13pt)
})
