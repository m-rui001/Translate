// 图 9.1：HAT 催化乙酰辅酶 A（Acetyl-CoA）将乙酰基转移至赖氨酸 ε-氨基
// 化学结构用 typed-smiles 绘制（CoA 骨架与氨基酸骨架）；文字与颜色按原图。
#set page(width: 13cm, height: (13 * 811 / 1402) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1402
#let H = 811
#let u = 13 / W
#let L = 0.13
#let P(x, y) = (x * u / L, -y * u / L)
#let ink = rgb("#1a1a1a")
#let blue = rgb("#3a6ab0")
#let blue-t = rgb("#4a7ab8")

// 乙酰辅酶 A / 辅酶 A SMILES
#let smi-acoa = "CC(=O)SCCNC(=O)CCNC(=O)[C@H](O)C(C)(C)COP(=O)(O)OP(=O)(O)OC[C@H]1O[C@@H](n2cnc3c(N)ncnc32)[C@H](O)[C@@H]1OP(=O)(O)O"
#let smi-coa = "SCCNC(=O)CCNC(=O)[C@H](O)C(C)(C)COP(=O)(O)OP(=O)(O)OC[C@H]1O[C@@H](n2cnc3c(N)ncnc32)[C@H](O)[C@@H]1OP(=O)(O)O"

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部两个大分子
  smiles-cetz(smi-acoa, origin: P(300, 150), color: false, font-size: 4pt, bond-stroke: 0.55pt)
  smiles-cetz(smi-coa, origin: P(1080, 150), color: false, font-size: 4pt, bond-stroke: 0.55pt)
  draw.content(P(300, 390), text(size: 9.5pt, weight: "bold", fill: blue, "乙酰辅酶 A"), anchor: "center")
  draw.content(P(1050, 390), text(size: 9.5pt, weight: "bold", "辅酶 A"), anchor: "center")

  // 乙酰基转移弧形箭头（蓝色）
  draw.bezier(P(640, 290), P(825, 275), P(660, 390), P(790, 390),
    stroke: (paint: blue-t, thickness: 4.4pt), mark: (end: "stealth", scale: 1.8, fill: blue-t))
  // HATs 椭圆
  draw.circle(P(752, 418), radius: (92 * u / L, 42 * u / L), fill: rgb("#b8d0e8"), stroke: 1.4pt + rgb("#7a9ab8"))
  draw.content(P(752, 418), text(size: 9.5pt, "HATs"), anchor: "center")
  // 黑色主反应箭头
  draw.line(P(640, 357), P(838, 357), stroke: (paint: ink, thickness: 2.8pt), mark: (end: "stealth", scale: 1.2, fill: ink))

  // 下方两个赖氨酸结构
  smiles-cetz("[NH3+]CCCCC(N)C(=O)O", origin: P(470, 600), color: false, font-size: 4.6pt, bond-stroke: 0.65pt)
  draw.content(P(470, 755), text(size: 10pt, "赖氨酸"), anchor: "center")
  // 乙酰化赖氨酸：乙酰基部分用蓝色标注（分别画 CH3CO 文字在结构上方）
  smiles-cetz("CC(=O)NCCCCC(N)C(=O)O", origin: P(1000, 600), color: false, font-size: 4.6pt, bond-stroke: 0.65pt)
  draw.content(P(1000, 755), text(size: 10pt, weight: "bold", fill: blue, "乙酰化赖氨酸"), anchor: "center")
  // 原图蓝色标注：CH3 / CO（乙酰基）
  draw.content(P(900, 565), text(size: 9.5pt, weight: "bold", fill: blue, "CH"), anchor: "center")
  draw.content(P(922, 577), text(size: 6.4pt, weight: "bold", fill: blue, "3"), anchor: "center")
  draw.content(P(900, 612), text(size: 9.5pt, weight: "bold", fill: blue, "CO"), anchor: "center")
})
