// =====================================================================
// 图 A3.1 —— 含前馈补偿的 ADRC 结构框图（FF + PF + FB 三支路）
// 原图：figures/figA3.1.png（1013×322）
// 输入同时经 C_FF（前馈）与 C_PF（预设滤波）→ C_FB（反馈）→ 对象 Plant；
// 输出 y 反馈到两个比较点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1013
#let kit = kit(1013, 322, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 322 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cpanel = rgb("#eae2c8")
#let blk(x0, y0, x1, y1, body, size: 13pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(ink, 1.1pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, fill: ink, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, 322), fill: white, stroke: none)
  draw.rect(P(8, 8), P(668, 312), fill: cpanel, stroke: none, radius: 14 * u)

  // 输入与分支点
  arr((0, 186), (55, 186))
  draw.circle(P(55, 186), radius: 3.4 * u, fill: ink, stroke: none)
  // 上支路：前馈 C_FF
  pl(((55, 186), (55, 65), (395, 65)))
  arr((380, 65), (395, 65))
  blk(395, 30, 560, 100, [$C_("FF")(s)$])
  // 中支路：C_PF
  arr((55, 186), (105, 186))
  blk(105, 151, 270, 221, [$C_("PF")(s)$])
  arr((270, 186), (329, 186))
  draw.circle(P(340, 186), radius: 11 * u, fill: white, stroke: st(ink, 1.1pt))
  txt(352, 215, [$-$], size: 12pt)
  arr((351, 186), (395, 186))
  blk(395, 151, 560, 221, [$C_("FB")(s)$])
  arr((560, 186), (619, 186))
  draw.circle(P(630, 186), radius: 11 * u, fill: white, stroke: st(ink, 1.1pt))
  txt(618, 215, [$+$], size: 12pt)
  pl(((560, 65), (630, 65), (630, 175)))
  arr((630, 100), (630, 175))
  arr((641, 186), (725, 186))
  txt(690, 162, [$u$], size: 13pt)
  blk(725, 151, 880, 221, [对象], size: 12pt)
  arr((880, 186), (930, 186))
  draw.circle(P(930, 186), radius: 3.4 * u, fill: ink, stroke: none)
  txt(935, 158, [$y$], size: 13pt)
  arr((930, 186), (1008, 186))
  // 反馈回路
  pl(((930, 186), (930, 272), (340, 272)))
  arr((340, 272), (340, 197))
  draw.content(P(72, 275), text(size: 15pt, weight: "bold", fill: ink)[ADRC])
})
