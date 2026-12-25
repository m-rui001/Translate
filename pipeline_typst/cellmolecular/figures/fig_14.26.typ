// =====================================================================
// 图 14.26 —— 转座酶与整合酶序列比对（CeTZ 手工重绘）
// 原图：fig_14.26.png（1294×478 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1294
#let H = 478
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A1AE8")
#let mono = ("Courier New", "Noto Sans Mono", "Consolas")
#let seqline(x, y, segs) = {
  draw.content(P(x, y), text(font: mono, size: 7.81pt, fill: ink, {
    for s in segs {
      if s.at(1) { text(fill: blue, s.at(0)) } else { s.at(0) }
    }
  }), anchor: "west")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(647, 38), text(size: 10.42pt, weight: "bold", fill: ink)[比对转座酶序列的比较], anchor: "center")
  draw.content(P(647, 96), text(size: 10.42pt, weight: "bold", fill: ink)[含有整合酶序列的序列], anchor: "center")
  // Transposases 小标题
  draw.content(P(15, 155), text(size: 9.84pt, weight: "bold", style: "italic", fill: ink)[转座酶], anchor: "west")
  draw.content(P(15, 218), text(font: mono, size: 7.81pt, fill: ink)[IS共有序列], anchor: "west")
  draw.content(P(15, 272), text(font: mono, size: 7.81pt, fill: ink)[Mu噬菌体], anchor: "west")
  draw.content(P(15, 345), text(font: mono, size: 7.81pt, fill: ink)[Tc1 mariner)], anchor: "west")
  seqline(215, 218, (
    ("..t--", false), ("D", true), ("e--w-----/------t", false), ("D", true), ("d-r------------/-----------s------i", false), ("E", true), ("r", true), ("-n-l---", false),
  ))
  seqline(215, 272, (
    ("..t--", false), ("D", true), ("--------/------t", false), ("D", true), ("n-r------------/-------------------i", false), ("E", true), ("r", true), ("------", false),
  ))
  seqline(215, 345, (
    ("..t--", false), ("D", true), ("e--w-----/----------", false), ("D", true), ("n------------/-----------s------i", false), ("E", true), ("----l---", false),
  ))
  // Integrases 小标题
  draw.content(P(15, 420), text(size: 9.84pt, weight: "bold", style: "italic", fill: ink)[整合酶], anchor: "west")
  draw.content(P(15, 468), text(font: mono, size: 7.81pt, fill: ink)[COPIA], anchor: "west")
  draw.content(P(15, 532), text(font: mono, size: 7.81pt, fill: ink)[HIV-1], anchor: "west")
  seqline(230, 468, (
    ("...v-s", false), ("D", true), ("-------/---lyi", false), ("D", true), ("ngs-ft-------/------------s", false), ("E", true), ("rm-rti-e", false),
  ))
  seqline(230, 532, (
    ("...-qv", false), ("D", true), ("-------/---vht", false), ("D", true), ("ngr-y-------/-----------i", false), ("E", true), ("smnk-lk-", false),
  ))
})
