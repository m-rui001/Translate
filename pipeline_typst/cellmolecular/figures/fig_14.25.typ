// =====================================================================
// 图 14.25 —— 细菌、噬菌体与真核转座酶序列比对（CeTZ 手工重绘）
// 原图：fig_14.25.png（1205×437 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1205
#let H = 437
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A1AE8")
#let mono = ("Courier New", "Noto Sans Mono", "Consolas")
// 构造带蓝色保守残基的比对行：seg 为 (字符, 是否蓝色) 序列
#let seqline(x, y, segs) = {
  draw.content(P(x, y), text(font: mono, size: 7.81pt, fill: ink, {
    for s in segs {
      if s.at(1) { text(fill: blue, s.at(0)) } else { s.at(0) }
    }
  }), anchor: "west")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(602, 35), text(size: 8.86pt, weight: "bold", fill: ink)[来自……的比对转座酶序列比较], anchor: "center")
  draw.content(P(602, 98), text(size: 8.86pt, weight: "bold", fill: ink)[一种细菌、一种噬菌体和一种真核生物], anchor: "center")
  draw.content(P(15, 190), text(font: mono, size: 7.81pt, fill: ink)[IS共有序列], anchor: "west")
  draw.content(P(15, 250), text(font: mono, size: 7.81pt, fill: ink)[Mu噬菌体], anchor: "west")
  draw.content(P(15, 325), text(font: mono, size: 7.81pt, fill: ink)[Tc1 mariner], anchor: "west")
  // IS consensus
  seqline(190, 190, (
    ("..t--", false), ("D", true), ("e--w-----/------t", false), ("D", true), ("d-r------------/-----------s------i", false), ("E", true), ("r", true), ("-n-l---", false),
  ))
  // Mu phage
  seqline(190, 250, (
    ("..t--", false), ("D", true), ("--------/------t", false), ("D", true), ("n-r------------/-------------------i", false), ("E", true), ("r", true), ("------", false),
  ))
  // Tc1 mariner
  seqline(190, 325, (
    ("..t--", false), ("D", true), ("e--w-----/----------", false), ("D", true), ("n------------/-----------s------i", false), ("E", true), ("----l---", false),
  ))
  draw.content(P(602, 410), text(size: 8.86pt, weight: "bold", fill: ink)[字母表示进化上保守的氨基酸], anchor: "center")
})
