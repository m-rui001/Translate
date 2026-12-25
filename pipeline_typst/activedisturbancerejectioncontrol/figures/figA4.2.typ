// =====================================================================
// 图 A4.2 —— 基于误差的 ADRC（Error-based ADRC）简化结构框图
// 原图：figures/figA4.2.png（938×280）
// 参考 r 与输出 y 比较得误差 e，经 C_FB(s) 驱动对象 Plant。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 938
#let kit = kit(938, 280, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 280 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cpanel = rgb("#eae2c8")

#context canvas({
  draw.rect(P(0, 0), P(W, 280), fill: white, stroke: none)
  draw.rect(P(128, 8), P(345, 232), fill: cpanel, stroke: none, radius: 14 * u)

  arr((0, 88), (85, 88))
  txt(36, 60, [$r$], size: 13pt)
  draw.circle(P(100, 88), radius: 11 * u, fill: white, stroke: st(ink, 1.1pt))
  txt(118, 112, [$-$], size: 12pt)
  txt(140, 60, [$e$], size: 13pt)
  arr((111, 88), (160, 88))
  draw.rect(P(160, 38), P(330, 142), fill: white, stroke: st(ink, 1.1pt))
  draw.content(P(245, 90), text(size: 13pt, fill: ink)[$C_("FB")(s)$])
  draw.content(P(245, 175), text(size: 12pt, weight: "bold", fill: ink)[基于误差])
  draw.content(P(245, 208), text(size: 14pt, weight: "bold", fill: ink)[ADRC])
  arr((330, 88), (450, 88))
  txt(390, 58, [$u$], size: 13pt)
  draw.rect(P(450, 38), P(605, 142), fill: white, stroke: st(ink, 1.1pt))
  draw.content(P(527, 90), text(size: 12pt, fill: ink)[对象])
  arr((605, 88), (625, 88))
  draw.circle(P(625, 88), radius: 3.4 * u, fill: ink, stroke: none)
  txt(630, 58, [$y$], size: 13pt)
  arr((625, 88), (750, 88))
  // 反馈回路
  pl(((625, 88), (625, 236), (100, 236)))
  arr((100, 236), (100, 99))
})
