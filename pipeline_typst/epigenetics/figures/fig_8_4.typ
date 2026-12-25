// 图 8.4：胞苷、5-甲基胞苷、5-氮杂胞苷与 5-氮杂-2'-脱氧胞苷的化学结构
// 化学结构用 typed-smiles 绘制（SMILES → 骨架式）；氮杂环 N 与甲基用红色标注。
#set page(width: 13cm, height: (13 * 541 / 1402) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1402
#let H = 541
#let u = 13 / W
#let L = 0.44                       // 1 canvas 单位 = 0.37 cm（键长按原图缩放）
#let P(x, y) = (x * u / L, -y * u / L)
#let red = rgb("#d82020")

// 四种核苷 SMILES
#let smi-cytidine = "Nc1ccn([C@@H]2O[C@H](CO)[C@@H](O)[C@H]2O)c(=O)n1"
#let smi-5mc = "Cc1cn([C@@H]2O[C@H](CO)[C@@H](O)[C@H]2O)c(=O)nc1N"
#let smi-aza = "Nc1ncn([C@@H]2O[C@H](CO)[C@@H](O)[C@H]2O)c(=O)n1"
#let smi-daza = "Nc1ncn([C@@H]2C[C@H](O)[C@@H](CO)O2)c(=O)n1"

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部名称
  draw.content(P(205, 23), text(size: 8.6pt, "胞苷"), anchor: "center")
  draw.content(P(555, 23), text(size: 8.6pt)[#text(fill: red)[5-甲基]#text(fill: black)[胞苷]], anchor: "center")
  draw.content(P(900, 23), text(size: 8.6pt, "5-氮杂胞苷"), anchor: "center")
  draw.content(P(900, 57), text(size: 8.4pt, "（阿扎胞苷）"), anchor: "center")
  draw.content(P(1235, 23), text(size: 8.2pt, "5-氮杂-2'-脱氧胞苷"), anchor: "center")
  draw.content(P(1245, 57), text(size: 8.4pt, "（地西他滨）"), anchor: "center")

  // 四个结构
  smiles-cetz(smi-cytidine, origin: P(205, 290), color: false, font-size: 7pt, bond-stroke: 1.2pt)
  smiles-cetz(smi-5mc, origin: P(575, 290), color: false, font-size: 7pt, bond-stroke: 1.2pt)
  // 原图中 5 位甲基以红色 H3C 标注（typed-smiles 对端基碳不显示标签）
  draw.content(P(510, 140), text(size: 8pt, fill: red)[H#sub[3]C], anchor: "center")
  smiles-cetz(smi-aza, origin: P(915, 290), color: false, font-size: 7pt, bond-stroke: 1.2pt)
  smiles-cetz(smi-daza, origin: P(1255, 290), color: false, font-size: 7pt, bond-stroke: 1.2pt)
})
