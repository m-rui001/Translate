// 图 8.4  芳基哌嗪 2 以 HBr 盐形式在储存过程中转化为溴代哌嗪 3（Moran 2001）
// 反应式：2·HBr --O2 (air), DMSO--> 3 + H2O；骨架式用 typed-smiles 生成
#set page(width: 15cm, height: 4.00cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 15
#let PXW = 1409
#let PXH = 376
#let u = W / PXW
#let BOND = 47          // 原图一个键长约 55 px
#let L = BOND * u       // 一个键长对应的画布长度（cm）
// 以键长为单位的像素坐标（左上原点，y 向下）
#let Q(x, y) = (x / BOND, -y / BOND)

#context canvas(length: L * 1cm, {
  import draw: *
  // 白色满幅底板
  rect(Q(0, 0), Q(PXW, PXH), fill: white, stroke: none)

  // 左：芳基哌嗪 2（3,4-二甲氧基苄基 + 3-甲氧基苯基哌嗪）
  smiles-cetz(
    "{MeO}c1ccc(CN2CCN(c3cccc({OMe})c3)CC2)cc1{MeO}",
    origin: Q(245, 158), color: false, font: "Arial",
    font-size: 9pt, bond-stroke: 1.15pt, rotation: 30deg,
  )
  // HBr 盐标记
  content(Q(420, 183), anchor: "west", text(size: 9pt)[.HBr])

  // 反应箭头
  let y0 = 186
  line(Q(570, y0), Q(738, y0), stroke: (paint: black, thickness: 1.1pt))
  line(Q(738, y0), Q(722, y0 - 9), stroke: (paint: black, thickness: 1.1pt))
  line(Q(738, y0), Q(722, y0 + 9), stroke: (paint: black, thickness: 1.1pt))
  // 反应条件
  content(Q(636, 146), text(size: 9.5pt)[O#sub[2]（空气）])
  content(Q(636, 214), text(size: 9.5pt)[DMSO])

  // 右：溴代哌嗪 3（4-溴-3-甲氧基苯基）
  smiles-cetz(
    "{MeO}c1ccc(CN2CCN(c3cc({OMe})c(Br)cc3)CC2)cc1{MeO}",
    origin: Q(1090, 158), color: false, font: "Arial",
    font-size: 9pt, bond-stroke: 1.15pt, rotation: 30deg,
  )
  // 副产物水
  content(Q(1345, 177), text(size: 10pt)[#sym.plus H#sub[2]O])
})
