// =====================================================================
// 图 11.13 —— 褪黑素（Melatonin）的抗氧化/抗炎/DNA 修复/自由基清除作用
// 原图：fig_11.13.png（1246×289 px）
// CeTZ + typed-smiles（褪黑素骨架式），四周四个说明框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1246
#let H = 289
#let wcm = 16
#let u = wcm / W
// 键长：原图吲哚环一个键约 20 px
#let bond-px = 20
#let L = bond-px * u
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x / bond-px, -y / bond-px)
#let T(x, y, s, size: 12pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 中央浅蓝圆与深紫外圈
  draw.circle(P(620, 148), radius: 78 / bond-px, fill: rgb("#bfe2f2"), stroke: none)
  draw.circle(P(620, 148), radius: 108 / bond-px, fill: none, stroke: (paint: rgb("#3a1a4a"), thickness: 2pt))
  // 中心文字 Melatonin（上方居中）
  T(620, 21, [褪黑素], size: 14pt, weight: "bold")

  // 褪黑素结构式（SMILES: N-乙酰-5-甲氧基色胺）
  smiles-cetz(
    "COc1ccc2[nH]cc(CCNC(C)=O)c2c1",
    origin: P(600, 160), color: false, font-size: 12pt, bond-stroke: 1.2pt,
  )

  // 四个说明框（圆角矩形）
  let box(x0, y0, x1, y1, ..lines) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: rgb("#9a8ab0"), thickness: 1.4pt), radius: 0.12)
    let ts = lines.pos()
    let n = ts.len()
    let cx = (x0 + x1) / 2
    let cy = (y0 + y1) / 2
    for i in range(n) {
      T(cx, cy + (i - (n - 1) / 2) * 35, ts.at(i), size: 12.5pt)
    }
  }
  // 左上
  box(15, 34, 505, 88, [增强内源性 DNA 修复活性])
  // 右上
  box(735, 22, 1230, 96, [直接清除 ROS 与 RNS], [（作为自由基清除剂）])
  // 左下
  box(15, 198, 500, 278, [改善炎症反应，减少 NO 生成、], [脂质过氧化及炎症小体激活])
  // 右下
  box(740, 198, 1230, 278, [提高 SOD、GPx、GR 表达], [及 GSH 水平，减轻氧化应激])
})
