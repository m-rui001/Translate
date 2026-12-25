// =====================================================================
// 图 6.23 —— PSMA-617 的化学结构组成：DOTA 螯合剂 + 连接子 + PSMA 靶向基团
// 原图：fig_6.23.png（934×596 px）
// 有机结构用 typed-smiles（SMILES→骨架式）绘制，背景三色椭圆与标签用 CeTZ。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 934
#let H = 596
#let wcm = 14
#let u = wcm / W
// 一个键长对应的像素数（分子较长，取 15 px 以适配版面）
#let bond-px = 15
#let L = bond-px * u
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let Pb(x, y) = (x / bond-px, -y / bond-px)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// PSMA-617 的 SMILES（PubChem CID 122706786 Canonical SMILES）
#let psma617 = "C1CC(CCC1CNC(=O)CN2CCN(CCN(CCN(CC2)CC(=O)O)CC(=O)O)CC(=O)O)C(=O)NC(CC3=CC4=CC=CC=C4C=C3)C(=O)NCCCCC(C(=O)O)NC(=O)NC(CCC(=O)O)C(=O)O"

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三个背景椭圆（对应三段结构）
  // DOTA 螯合剂（淡紫）
  let e1 = ()
  for i in range(80) {
    let a = i / 80 * 360deg
    e1.push(P(276 + 266 * calc.cos(a), 305 + 286 * calc.sin(a)))
  }
  draw.line(..e1, close: true, fill: rgb("#d9cde6"), stroke: (paint: rgb("#6a4a8e"), thickness: 1.8pt))
  // Linker（浅灰）
  let e2 = ()
  for i in range(80) {
    let a = i / 80 * 360deg
    e2.push(P(503 + 105 * calc.cos(a), 386 + 196 * calc.sin(a)))
  }
  draw.line(..e2, close: true, fill: rgb("#e8e8e8"), stroke: (paint: rgb("#333333"), thickness: 1.8pt))
  // PSMA 靶向基团（浅蓝）
  let e3 = ()
  for i in range(80) {
    let a = i / 80 * 360deg
    e3.push(P(738 + 188 * calc.cos(a), 372 + 162 * calc.sin(a)))
  }
  draw.line(..e3, close: true, fill: rgb("#dcecf8"), stroke: (paint: rgb("#2a5a9a"), thickness: 1.8pt))

  // 分子骨架（typed-smiles）
  smiles-cetz(psma617, origin: Pb(480, 292), color: false, font-size: 7pt, bond-stroke: 1.1pt)

  // 标题与三段标签
  T(520, 48, [PSMA-617], size: 14pt)
  T(276, 492, [DOTA 螯合剂], size: 12pt)
  T(503, 534, [连接子], size: 12pt)
  T(744, 488, [PSMA 靶向], size: 12pt)
  T(744, 510, [基团], size: 12pt)
})
