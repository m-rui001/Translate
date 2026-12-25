// 图 2.6 穿过集合 S 中 (0, p*) 的分离超平面
#set page(width: 14cm, height: 6.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 950
#let Hpx = 434
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cFill = rgb("#6ec4da")
  let cBlue = rgb("#1f4fa8")

  // 青色可行域（曲线上方）
  let curve = ((55, 22), (120, 48), (190, 78), (228, 105), (228, 185), (285, 200), (350, 222), (430, 242), (510, 258), (590, 270), (680, 282), (770, 290))
  // 边界曲线从左上到 p*，再继续向右下
  let bcurve = ((55, 22), (120, 48), (175, 95), (210, 150), (228, 185), (290, 200), (350, 220), (430, 240), (510, 258), (590, 270), (680, 282), (770, 290))
  let pts = ((55, 22), (770, 22), (770, 290))
  for p in bcurve { pts.push(p) }
  let pp = ()
  for p in pts { pp.push(P(p.at(0), p.at(1))) }
  draw.line(..pp, close: true, fill: cFill, stroke: none)
  // 气泡边界线
  let cp = ()
  for p in bcurve { cp.push(P(p.at(0), p.at(1))) }
  draw.line(..cp, stroke: (paint: cFill, thickness: 0.5pt))

  // 坐标轴
  arr(228, 350, 228, 8, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(212, 20, [$t$], size: 16pt)
  arr(0, 320, 795, 320, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(802, 320, [$v$], size: 16pt)

  // 超平面直线（穿过 p*）
  arr(15, 45, 510, 392, color: ink, thick: 1.4pt, scale: 0.25)
  // p* 点
  circ(228, 185, 5.5, fill: purple, stroke-color: purple, thick: 1pt)
  lbl(190, 215, [$p^*$], size: 17pt)
  // 法向量 [ν; μ]
  arr(228, 185, 282, 100, color: ink, thick: 1.2pt, scale: 0.3)
  // 直角标记
  poly(((228, 185), (253, 200), (240, 219)), fill: none, stroke-color: ink, thick: 1.0pt, close: false)
  lbl(312, 100, [$mat(delim: "[", nu; mu)$], size: 17pt)

  // 底部方程
  lbl(505, 378, [$mat(delim: "[", nu; mu)^T (mat(delim: "[", v; t) - mat(delim: "[", 0; p^*)) = 0$], size: 15pt, anchor: "west")
})
