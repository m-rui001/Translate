// =====================================================================
//  图 ch11_figa —— 电迁移/电铸的阳极氧化与阴极还原反应式
//  Anode: M -> M^n+ + ne-；Drift；Cathode: M^n+ + ne- -> M
//  原图：figures/ch11_figa.png（504×192）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(504, 192, wcm: 14.0)
#let (P, txt, u) = (kit.P, kit.txt, kit.u)
#set page(width: 14.0cm, height: 192 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")


#context canvas({
  draw.rect(P(0, 0), P(504, 192), fill: white, stroke: none)

  // 第一行：阳极反应 Anode : M -> M^n+ + ne^-
  txt(96, 46, [阳极：], size: 21pt, style: "italic")
  txt(176, 46, [M], size: 21pt, style: "italic")
  txt(240, 46, [→], size: 21pt, style: "italic")
  txt(288, 46, [M], size: 21pt, style: "italic")
  txt(308, 32, [n+], size: 14pt, style: "italic")
  txt(352, 46, [+], size: 20pt, style: "italic")
  txt(388, 46, [ne], size: 21pt, style: "italic")
  txt(430, 32, [−], size: 14pt)

  // 中间：向下漂移箭头与 Drift
  draw.line(P(95, 80), P(95, 138), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.line(P(365, 80), P(365, 138), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(230, 112, [漂移], size: 21pt, style: "italic")

  // 第二行：阴极反应 Cathode : M^n+ + ne^- -> M
  txt(88, 164, [阴极：], size: 21pt, style: "italic")
  txt(178, 164, [M], size: 21pt, style: "italic")
  txt(198, 150, [n+], size: 14pt, style: "italic")
  txt(246, 164, [+], size: 20pt, style: "italic")
  txt(286, 164, [ne], size: 21pt, style: "italic")
  txt(328, 150, [−], size: 14pt)
  txt(368, 164, [→], size: 21pt, style: "italic")
  txt(430, 164, [M], size: 21pt, style: "italic")
})