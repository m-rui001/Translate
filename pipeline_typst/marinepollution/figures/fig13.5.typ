// =====================================================================
// 图 13.5 —— 多氟化前体化合物的示例结构（6:2 FTOH、8:2 FTOH、6:2 FTSA）
// 原图：figures/fig13.5.jpg（912×598 px，书内中文版）
// 未完全氟化的碳链片段（-CH2-CH2-）可被非生物/生物过程修饰。
// 有机骨架一律用 typed-smiles（SMILES → 骨架式）绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 13
#let px-w = 912
#let px-h = 598
#let u = W / px-w

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let B = 28                      // 画布单位对应的原图像素数
#let P(x, y) = (x / B, -y / B)

#let tc(x, y, body, sz: 10pt) = draw.content(P(x, y), anchor: "center",
  text(size: sz, fill: rgb("#222222"), body))

#context canvas(length: (B * u) * 1cm, {
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 6:2 FTOH（左上） ----------
  // HO-CH2-CH2-(CF2)6-F
  smiles-cetz(
    "OCCC(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)F",
    origin: P(230, 120), color: false, font-size: 8pt, bond-stroke: 1.1pt,
    rotation: 24deg, show-h: "skeleton",
  )
  tc(105, 20, [2:2 氟调聚物], sz: 10pt)
  tc(105, 46, [酒精 (6:2 FTOH)], sz: 9pt)

  // ---------- 8:2 FTOH（右上） ----------
  // HO-CH2-CH2-(CF2)8-F
  smiles-cetz(
    "OCCC(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)F",
    origin: P(660, 160), color: false, font-size: 8pt, bond-stroke: 1.1pt,
    rotation: 24deg, show-h: "skeleton",
  )
  tc(755, 212, [8:2氟调聚物], sz: 10pt)
  tc(755, 238, [酒精 (8:2 FTOH)], sz: 9pt)

  // ---------- 6:2 FTSA（左下） ----------
  // HO3S-CH2-CH2-(CF2)6-F
  smiles-cetz(
    "OS(=O)(=O)CCC(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)F",
    origin: P(250, 440), color: false, font-size: 8pt, bond-stroke: 1.1pt,
    rotation: 24deg, show-h: "skeleton",
  )
  tc(465, 505, [6:2氟调聚物], sz: 10pt)
  tc(465, 530, [磺酸盐 (6:2 FTSA)], sz: 9pt)
})
