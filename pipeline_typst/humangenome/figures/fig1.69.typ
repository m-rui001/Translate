// 图 1.69 —— 胞嘧啶甲基化与突变的化学结构：C → 5mC → T
// 原图 1660×1303；分子结构用 typed-smiles 绘制（含无甲基对照）
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz
#import "_kit.typ": kit, ink, st
#let W = 1660
#let H = 1303
#let wcm = 11.0
#let bp = 120
#let u = wcm / W
#let P(x, y) = (x / bp, -y / bp)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas(length: bp * u * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#d9382b")
  let tx(x, y, t, size: 6.4pt, fill: ink, weight: "regular") = draw.content(P(x, y), anchor: "center", text(size: size, fill: fill, weight: weight, t))
  // 三个阶段分子（左：胞嘧啶；中：5-甲基胞嘧啶；右：胸腺嘧啶）
  smiles-cetz("Nc1cc[nH]c(=O)n1", origin: P(330, 620), color: false, font-size: 10pt, bond-stroke: 1.8pt)
  smiles-cetz("NC1=NC(=O)NC=C1C", origin: P(830, 620), color: false, font-size: 10pt, bond-stroke: 1.8pt)
  smiles-cetz("Cc1c[nH]c(=O)[nH]c1=O", origin: P(1330, 620), color: false, font-size: 10pt, bond-stroke: 1.8pt)
  tx(330, 300, "CYTOSINE", size: 8.6pt, weight: "bold")
  tx(830, 300, "5-METHYL-CYTOSINE", size: 8.6pt, weight: "bold")
  tx(1330, 300, "THYMINE", size: 8.6pt, weight: "bold")
  tx(180, 390, "(unmethylated)", size: 6pt, fill: rgb("#666666"))
  tx(120, 760, "CH₃", size: 8.6pt, fill: red)
  tx(220, 760, "CH₃", size: 8.6pt, fill: red)
  // 箭头
  draw.line(P(520, 620), P(650, 620), stroke: st(rgb("#222222"), 2.6pt), mark: (end: "stealth", scale: 0.7, fill: rgb("#222222")))
  tx(585, 720, "METHYLATION", size: 6.4pt, fill: red)
  draw.line(P(1020, 620), P(1150, 620), stroke: st(rgb("#222222"), 2.6pt), mark: (end: "stealth", scale: 0.7, fill: rgb("#222222")))
  tx(1085, 720, "DEAMINATION", size: 6.4pt, fill: red)
  // 底部注释
  tx(830, 1050, "5-methylcytosine deaminates spontaneously to thymine", size: 7.8pt, fill: rgb("#333333"))
  tx(830, 1140, "(a C→T mutation on the coding strand; G→A on the other strand)", size: 6.4pt, fill: rgb("#666666"))
})
