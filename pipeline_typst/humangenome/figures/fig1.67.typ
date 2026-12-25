// 图 1.67 —— 转换与颠换：嘌呤 A/G、嘧啶 C/T 之间的碱基替换
// 原图 2086×1563，手绘骨架式；分子结构用 typed-smiles 绘制
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz
#import "_kit.typ": kit, ink, st
#let W = 2086
#let H = 1563
#let wcm = 13.0
#let bp = 95
#let u = wcm / W
#let P(x, y) = (x / bp, -y / bp)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas(length: bp * u * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let pur = rgb("#8e44ad")
  let coral = rgb("#e0623c")
  let mol(smiles, x, y, fs: 15pt) = smiles-cetz(smiles, origin: P(x, y), color: false, font-size: fs, bond-stroke: 2pt)
  // 四个碱基
  mol("Nc1ncnc2[nH]cnc12", 690, 420)
  mol("Nc1nc2[nH]cnc2c(=O)[nH]1", 1720, 450)
  mol("Nc1cc[nH]c(=O)n1", 700, 1160)
  mol("Cc1c[nH]c(=O)[nH]c1=O", 1740, 1160)
  // 名称
  let tx(x, y, t, size: 13pt, fill: ink) = draw.content(P(x, y), text(size: size, fill: fill, weight: "bold", t))
  tx(530, 100, "ADENINE (A)")
  tx(1540, 90, "GUANINE (G)")
  tx(600, 1470, "CYTOSINE (C)")
  tx(1520, 1470, "THYMINE (T)")
  tx(120, 620, "PURINES")
  tx(130, 1260, "PYRIMIDINES")
  // 转换：蓝紫色双向箭头
  let bi(a, b, col, t: 3pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: (start: "stealth", end: "stealth", scale: 1.0, fill: col))
  bi((1090, 620), (1420, 620), pur, t: 3pt)
  tx(1080, 480, "TRANSITIONS", fill: pur)
  bi((990, 1250), (1420, 1250), pur, t: 3pt)
  // 颠换：红色箭头（竖直两支 + 交叉两支）
  bi((690, 640), (690, 920), coral, t: 3pt)
  bi((1720, 640), (1720, 920), coral, t: 3pt)
  bi((1010, 640), (1470, 960), coral, t: 3pt)
  bi((1460, 640), (1010, 960), coral, t: 3pt)
  tx(330, 800, "TRANSVERSIONS", fill: coral)
})
