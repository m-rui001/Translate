// =====================================================================
// 图 10.5 —— 在静水中被压力包围的物体：控制体表面压力相互抵消
// 原图：figures/fig10.5.png（875×875，仅下部为图 10.5，裁去 y<698）
// 左半为虚线、右半为实线；两侧蓝色箭头表示均匀静压 p0。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 875
#let Y0 = 698
#let H = 177
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, pl, txt, u) = (k.P, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let dash-pat = (7pt, 4pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 物体外形（坐标已减去 Y0：原图 y = 本图 y + 698）
  // 左半虚线（控制体），右半实线（实际物体）
  draw.line(P(348, 62), P(220, 160), stroke: st(ink, 1.5pt, dash: dash-pat))
  draw.line(P(348, 62), P(500, 62), stroke: st(ink, 1.5pt, dash: dash-pat))
  draw.line(P(220, 162), P(500, 162), stroke: st(ink, 1.5pt, dash: dash-pat))
  draw.line(P(500, 62), P(630, 92), stroke: st(ink, 1.5pt))
  draw.line(P(630, 92), P(630, 132), stroke: st(ink, 1.5pt))
  draw.line(P(630, 132), P(500, 162), stroke: st(ink, 1.5pt))

  // 左侧水平压力箭头（沿斜边分布，指向右）
  let left-arrows = (
    (62, 190, 345), (74, 205, 330), (86, 225, 310),
    (100, 235, 295), (114, 250, 280), (128, 255, 270), (142, 270, 255), (154, 285, 240),
  )
  for (yy, x1, x2) in left-arrows {
    arr((x1, yy), (x2, yy), col: wblue, t: 1.2pt, scale: 0.55)
  }
  txt(172, 114, [$p_0$], size: 15pt, fill: wblue)

  // 右侧水平压力箭头（指向左）
  for yy in (92, 110, 124, 138) {
    arr((678, yy), (625, yy), col: wblue, t: 1.2pt, scale: 0.55)
  }
  txt(720, 114, [$p_0$], size: 15pt, fill: wblue)
})
