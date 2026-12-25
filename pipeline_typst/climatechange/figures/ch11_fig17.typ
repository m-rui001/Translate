// =====================================================================
// 图 11-17 —— 气候干预（ CIS ）决策中的公众、利益相关方与社区
// 原图：figures/ch11_fig17.png（886×884）
// 三层嵌套圆：外层深蓝=公众；中层浅蓝=利益相关方；内层青绿=社区。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 886
#let H = 884
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11.5pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外层：公众
  circle(443, 432, 425, fill: white, stroke: st(rgb("#1f5fa8"), 4.5pt))
  txt(443, 88, [*公众：*可能与 CIS], size: 10.5pt, weight: "bold")
  txt(443, 118, [没有直接联系，但为], size: 10pt)
  txt(443, 148, [民主决策作出贡献。], size: 10pt)
  txt(443, 178, [不同群体可能对 CIS], size: 10pt)
  txt(443, 208, [持不同看法，因此必须], size: 10pt)
  txt(443, 238, [认识到存在多元公众。], size: 10pt)

  // 中层：利益相关方
  circle(443, 565, 290, fill: white, stroke: st(rgb("#4aa3c8"), 4.0pt))
  txt(443, 338, [*利益相关者：*与 CIS 有], size: 9.5pt, weight: "bold")
  txt(443, 366, [直接联系，其决策和行动], size: 9pt)
  txt(443, 394, [可能直接受 CIS 研究、], size: 9pt)
  txt(443, 422, [开发和/或实施的影响；], size: 9pt)
  txt(443, 450, [实施途径包括产业、政府、], size: 9pt)
  txt(443, 478, [慈善机构、非政府组织], size: 9pt)
  txt(443, 506, [或其他组织。], size: 9pt)

  // 内层：社区
  circle(443, 722, 148, fill: white, stroke: st(rgb("#4ab8c0"), 4.0pt))
  txt(443, 668, [*社区：*正在或将], size: 9pt, weight: "bold")
  txt(443, 696, [要直接受具体 CIS], size: 9pt)
  txt(443, 724, [决策影响的人。], size: 9pt)
})
