// 图 2.61 —— 古人类谱系分化与现存人群的时空树：尼安德特人、丹尼索瓦人及未知古人类的渐渗
// 原图 960×1086
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 960
#let H = 1086
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let teal = rgb("#12a89a")
  let lteal = rgb("#8fd8cf")
  let orange = rgb("#e08a5a")
  let grey = rgb("#c8c8c8")
  // 左侧时间箭头
  let ax = 165
  pl(((130, 950), (130, 50), (110, 130), (150, 130), (165, 60), (200, 130), (180, 130), (180, 950)), fill: teal, stroke: none)
  // 更准确：箭头三角形
  rect(118, 120, 212, 950, fill: teal, stroke: none)
  pl(((105, 160), (165, 20), (225, 160)), fill: teal, stroke: none, close: true)
  for (y, lab) in ((885, "Present day"), (780, "50"), (680, "100"), (580, "150"), (470, "200"), (370, "450"), (250, "650")) {
    txt(165, y, lab, size: 10pt, fill: white, weight: "bold")
  }
  txt(60, 820, "Kyr", size: 9pt, anchor: "west")
  // 左侧说明文字
  txt(95, 290, "Divergence\nof Hominin\nlineages", size: 9pt, anchor: "east")
  txt(95, 430, "Origin of\nmodern humans", size: 9pt, anchor: "east")
  txt(95, 580, "Population\ndivergence", size: 9pt, anchor: "east")
  txt(95, 720, "Out of Africa", size: 9pt, anchor: "east")
  // 时间刻度波浪断线
  for y in (280, 395, 470, 560, 660) {
    ln((230, y), (255, y), stroke: st(teal, 2pt))
  }
  // 树干与分支（青色粗线）
  let br = (x1, y1, x2, y2) => ln((x1, y1), (x2, y2), stroke: st(teal, 11pt))
  br(250, 30, 250, 950)
  br(250, 52, 700, 52); br(700, 52, 700, 130)
  br(250, 130, 480, 130); br(480, 130, 480, 300)
  br(250, 300, 410, 300); br(410, 300, 410, 560)
  br(480, 430, 580, 430); br(580, 430, 580, 560)
  br(480, 560, 640, 560); br(640, 560, 640, 950)
  br(640, 430, 700, 430); br(700, 430, 700, 950)
  // 现代人分支（浅青到青色）
  br(250, 680, 380, 680); br(380, 680, 380, 950)
  br(280, 720, 300, 950)
  // 渐渗（橙色/灰色条与箭头）
  // 尼安德特人→欧亚
  rect(520, 620, 532, 790, fill: orange, stroke: none)
  arr((520, 740), (420, 740), col: orange, t: 2pt, scale: 0.7)
  // 丹尼索瓦人→东亚/大洋洲
  rect(650, 700, 662, 900, fill: orange, stroke: none)
  arr((650, 760), (560, 760), col: orange, t: 2pt, scale: 0.7)
  rect(660, 560, 672, 900, fill: orange, stroke: none)
  // 未知古人类→大洋洲
  ln((800, 320), (800, 700), stroke: st(grey, 9pt))
  arr((800, 700), (760, 700), col: teal, t: 2pt, scale: 0.7)
  txt(805, 400, "Unknown\nHominin", size: 8pt, anchor: "west")
  // 向上的灰色箭头（丹尼索瓦→未知）
  arr((700, 250), (790, 250), col: grey, t: 2pt, scale: 0.7)
  // 标签
  txt(470, 270, "Neanderthal", size: 9pt, anchor: "east")
  txt(690, 270, "Denisovan", size: 9pt, anchor: "east")
  // 头骨简化轮廓
  circle(500, 350, 28, fill: rgb("#dddddd"), stroke: st(ink, 1pt))
  circle(488, 345, 9, fill: white, stroke: st(ink, 0.8pt))
  pl(((540, 330), (560, 335), (562, 375), (545, 392), (535, 370)), fill: rgb("#bbbbbb"), stroke: st(ink, 1pt), close: true)
  rect(688, 330, 722, 370, fill: rgb("#555555"), stroke: st(ink, 1pt))
  rect(700, 336, 710, 346, fill: white, stroke: none)
  // 底部人群名称
  for (x, lab) in ((300, "Africa"), (520, "Europe and\nwestern Asia"), (690, "East\nAsia"), (800, "America"), (900, "Oceania")) {
    txt(x, 1000, lab, size: 9pt)
  }
  // 渐渗标签
  txt(640, 790, "Altai", size: 8pt, anchor: "east")
  txt(510, 800, "El Sidrón\nand Vindija", size: 8pt, anchor: "east")
  // 插图框
  rect(330, 700, 480, 950, fill: white, stroke: st(ink, 1pt))
  txt(405, 840, "Ancestral\nEuropean", size: 7pt)
  txt(360, 830, "ANE", size: 6pt); txt(400, 830, "WHG", size: 6pt); txt(440, 830, "EEF", size: 6pt)
  pl(((350, 700), (350, 730), (390, 730), (390, 700)), stroke: st(teal, 5pt))
  pl(((390, 700), (390, 720), (430, 720), (430, 700)), stroke: st(teal, 5pt))
  arr((350, 780), (460, 780), col: teal, t: 2pt, scale: 0.6)
  arr((460, 800), (350, 800), col: teal, t: 2pt, scale: 0.6)
  arr((350, 820), (460, 820), col: teal, t: 2pt, scale: 0.6)
})
