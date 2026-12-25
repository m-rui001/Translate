// 图 2.17 沙利度胺的对映异构体（R/S，typed-smiles 绘制骨架）
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let w = 11.5
#let hpx = 846
#let u = w / 850
#let h = w * hpx / 850
#let P(x, y) = (x * u, -y * u)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.16pt, lang: "zh", region: "cn", hyphenate: false)

#let bp = 56
#context canvas(length: bp * u * 1cm, {
  draw.rect(P(0, 0), P(850, 846), fill: white, stroke: none)
  draw.content(P(425, 48), anchor: "center", text(size: 54 * u * 28.3465pt, weight: "bold", "沙利度胺的光学异构体"))
  // 上：R 构型
  smiles-cetz("O=C1N(C(=O)c2ccccc21)[C@@H]1CC(=O)NC(=O)C1", origin: (430 / bp, -320 / bp), color: false, font-size: 34 * u * 28.3465pt, bond-stroke: 2pt)
  draw.content(P(575, 345), anchor: "center", text(size: 52 * u * 28.3465pt, weight: "bold", fill: rgb(150, 150, 150), "(R)"))
  // 下：S 构型
  smiles-cetz("O=C1N(C(=O)c2ccccc21)[C@H]1CC(=O)NC(=O)C1", origin: (430 / bp, -650 / bp), color: false, font-size: 34 * u * 28.3465pt, bond-stroke: 2pt)
  draw.content(P(575, 735), anchor: "center", text(size: 52 * u * 28.3465pt, weight: "bold", fill: rgb(150, 150, 150), "(S)"))
})
