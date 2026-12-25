// 图：有机胶体表面羧酸基团随 pH 升高给出 H⁺、形成负电荷
// 原图：figures/p202_1.jpg（648×224 px）
// 骨架式用 typed-smiles（SMILES → 骨架式）绘制，其余箭头与文字用 CeTZ。
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 15
#let PW = 648
#let PH = 224
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

// 键长单位：原图 C—C 键 ≈ 36 px
#let bond-px = 36
#let L = bond-px * u
#let P(x, y) = (x / bond-px, -y / bond-px)

#let green = rgb(126, 163, 79)
#let red = rgb(200, 20, 20)
#let blue = rgb(43, 108, 212)

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 三个电离状态：R-C(=O)OH₂⁺ ／ R-C(=O)OH ／ R-C(=O)O⁻
  smiles-cetz("{R}C(=O)[OH2+]", origin: P(215, 100), color: false, font-size: 10pt, bond-stroke: 1.4pt)
  smiles-cetz("{R}C(=O)O", origin: P(365, 100), color: false, font-size: 10pt, bond-stroke: 1.4pt)
  smiles-cetz("{R}C(=O)[O-]", origin: P(530, 100), color: false, font-size: 10pt, bond-stroke: 1.4pt)

  // 可逆电离：双向箭头与 H⁺
  for x in (265, 435) {
    draw.line(P(x - 22, 105), P(x + 22, 105), stroke: 1.4pt + black)
    draw.line(P(x - 22, 105), P(x - 14, 99), stroke: 1.4pt + black)
    draw.line(P(x - 22, 105), P(x - 14, 111), stroke: 1.4pt + black)
    draw.line(P(x + 22, 105), P(x + 14, 99), stroke: 1.4pt + black)
    draw.line(P(x + 22, 105), P(x + 14, 111), stroke: 1.4pt + black)
  }
  // 弯曲的 H⁺ 释放箭头
  for x in (275, 448) {
    draw.line(P(x, 98), P(x + 30, 75), P(x + 52, 48), stroke: 1.4pt + black)
    draw.line(P(x + 52, 48), P(x + 55, 60), stroke: 1.4pt + black)
    draw.line(P(x + 52, 48), P(x + 39, 53), stroke: 1.4pt + black)
  }
  draw.content(P(287, 27), text(size: 13pt, fill: black)[H#super[+]], anchor: "center")
  draw.content(P(463, 27), text(size: 13pt, fill: black)[H#super[+]], anchor: "center")

  // 说明文字
  draw.content(P(85, 42), text(size: 13pt, fill: green)[正电荷], anchor: "center")
  draw.line(P(145, 50), P(190, 92), stroke: 1.2pt + green)
  draw.line(P(190, 92), P(180, 83), stroke: 1.2pt + green)
  draw.line(P(190, 92), P(178, 91), stroke: 1.2pt + green)
  draw.content(P(555, 42), text(size: 13pt, fill: green)[负电荷], anchor: "center")
  draw.line(P(510, 52), P(465, 100), stroke: 1.2pt + green)
  draw.line(P(465, 100), P(471, 88), stroke: 1.2pt + green)
  draw.line(P(465, 100), P(478, 94), stroke: 1.2pt + green)
  draw.content(P(170, 185), text(size: 13pt, fill: red, weight: "bold")[低pH值], anchor: "center")
  draw.content(P(520, 185), text(size: 13pt, fill: blue, weight: "bold")[高pH值], anchor: "center")
  draw.content(P(330, 205), text(size: 13pt, fill: green)[不带电的], anchor: "center")
  draw.line(P(330, 190), P(340, 160), stroke: 1.2pt + green)
  draw.line(P(340, 160), P(333, 171), stroke: 1.2pt + green)
  draw.line(P(340, 160), P(346, 172), stroke: 1.2pt + green)
})
