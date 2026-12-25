// =====================================================================
// 图 9.7 —— 胆固醇(cholesterol)与麦角固醇(ergosterol)的化学结构
//   (甾体骨架；真菌细胞膜含麦角固醇，是两性霉素 B 等抗真菌药的作用靶点)
// 原图：9.7.jpg（936×244）；骨架式用 typed-smiles 生成
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 244
#let wcm = 14.0
#let u = wcm / W
// 画布单位：1 个 CeTZ 长度单位 = L 厘米；一个键长 = 1 单位 ≈ L 厘米
#let L = 0.32
#let P(x, y) = (x * u / L, -y * u / L)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let name(x, y, t) = draw.content(P(x, y), text(size: 10pt, t))

  // ---- 胆固醇：3β-羟基-5-烯胆甾烷（C27H46O）----
  // SMILES：异辛基侧链 + 环戊烷多氢菲母核 + 5,6 双键 + 3 位羟基
  smiles-cetz(
    "CC(C)CCCC(C)C1CCC2C3CC=C4CC(O)CCC4(C)C3CCC12C",
    origin: P(226, 100), color: false, font: "Arial",
    font-size: 9.5pt, bond-stroke: 1.15pt,
  )
  name(232, 234, "胆固醇")

  // ---- 麦角固醇：5,7-二烯 + 侧链 22,23-双键 + 24 位甲基（C28H44O）----
  // SMILES：麦角甾-5,7,22-三烯-3β-醇
  smiles-cetz(
    "CC(C)C(C)C=CC(C)C1CCC2C3=CC=C4CC(O)CCC4(C)C3CCC12C",
    origin: P(690, 100), color: false, font: "Arial",
    font-size: 9.5pt, bond-stroke: 1.15pt,
  )
  name(700, 234, "麦角固醇")
})
