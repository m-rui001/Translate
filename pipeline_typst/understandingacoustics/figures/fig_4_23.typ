// =====================================================================
// 图 4.23 —— 频率响应渐近线（双对数坐标，CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_23.png（676×418 px）
//
// 横轴为 ωτ_R，纵轴为响应幅值（跨越 1.0E+01 ~ 1.0E-07）。
// 实线：低频以斜率上升后趋于常数平台；虚点线：带通型先升后降的渐近线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 676
#let H = 418
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 2.6pt)
#let thin = stroke(paint: ink, thickness: 1.0pt)
#let dotline = (paint: ink, thickness: 2.2pt, dash: (1.5pt, 4pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  // 横轴（y=58），带右箭头
  draw.line(P(0, 58), P(648, 58), stroke: thin, mark: (end: "stealth", scale: 0.8))
  // 纵轴（x=315），上端箭头
  draw.line(P(315, 418), P(315, 10), stroke: thin, mark: (end: "stealth", scale: 0.8))
  // 轴刻度
  for y in (58, 105, 150, 195, 240, 285, 330, 375) {
    draw.line(P(303, y), P(327, y), stroke: thin)
  }
  for x in (60, 170, 245, 322, 420, 560) {
    draw.line(P(x, 48), P(x, 66), stroke: thin)
  }

  // ---------- 实线：先陡升后水平 ----------
  let solid = ((15, 408), (30, 400), (105, 310), (180, 215), (255, 118), (290, 82), (315, 58), (340, 48), (390, 46), (600, 46))
  draw.line(..solid.map(p => P(p.at(0), p.at(1))), stroke: st)

  // ---------- 虚点线：先升后降 ----------
  let dotted = ((12, 192), (60, 165), (120, 130), (185, 92), (240, 62), (275, 46), (300, 40), (325, 42), (370, 56), (430, 82), (500, 120), (570, 160), (635, 200))
  draw.line(..dotted.map(p => P(p.at(0), p.at(1))), stroke: dotline)

  // ---------- 坐标轴标注 ----------
  // 横轴标题 ωτ_R
  draw.content(P(646, 34), text(size: 11pt, fill: ink, $omega tau_R$), anchor: "center")
  // 横轴刻度标签
  let xl = (
    (60, "1.0E-04"),
    (170, "1.0E-02"),
    (246, "1.0E-01"),
    (322, "1.0E+00"),
    (430, "1.0E+02"),
    (570, "1.0E+04"),
  )
  for (x, s) in xl {
    draw.content(P(x, 76), text(size: 10pt, fill: ink, font: ("Arial",), s), anchor: "center")
  }
  // 纵轴刻度标签
  let yl = (
    (252, 12, "1.0E+01"),
    (252, 88, "1.0E-01"),
    (268, 178, "1.0E-03"),
    (268, 272, "1.0E-05"),
    (268, 358, "1.0E-07"),
  )
  for (x, y, s) in yl {
    draw.content(P(x, y), text(size: 10pt, fill: ink, font: ("Arial",), s), anchor: "center")
  }
})
