// =====================================================================
// 图 2.78 —— 负链 RNA 病毒基因组的复制与转录流程：
//             −ssRNA →（RdRP）→ +ssRNA →（宿主核糖体）→ 病毒蛋白
// 原图：2.78.jpg（618×208）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 618
#let H = 208
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let boxbg = rgb("#f4f4f4")
#let boxbd = rgb("#7a7a7a")
#let brown = rgb("#a87a30")
#let blue = rgb("#4a5ab0")

#let box(x0, y0, x1, y1, label) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: boxbg, stroke: st(boxbd, 2pt), radius: 6pt)
  txt((x0 + x1) / 2, (y0 + y1) / 2, label, size: 9.2pt)
}
#let arrow(a, b, col) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, 4pt),
    mark: (end: "triangle", fill: col, scale: 1.8))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 三个方框 ----
  box(18, 20, 118, 86, [−ssRNA])
  box(214, 20, 322, 86, [+ssRNA])
  box(502, 24, 614, 90, [病毒蛋白])

  // ---- 上下两条棕色箭头（RdRP 催化正负链互转）----
  arrow((122, 42), (210, 42), brown)
  arrow((210, 64), (122, 64), brown)
  txt(166, 12, [RdRP], size: 9pt, fill: brown)
  txt(166, 86, [RdRP], size: 9pt, fill: brown)

  // ---- 蓝色箭头（宿主核糖体翻译）----
  arrow((326, 56), (498, 56), blue)
  txt(412, 24, [宿主核糖体], size: 9pt, fill: blue)

  // ---- 底部缩写说明 ----
  txt(310, 126, [RdRP = 病毒 RNA 依赖的 RNA 聚合酶], size: 9pt)
  txt(310, 148, [+ssRNA = 正（+）单链], size: 9pt)
  txt(310, 170, [−ssRNA = 负（−）单链 RNA], size: 9pt)
})
