// 图 23.3　Lovell's Flat 有柄石锛（原图 948×340，照片矢量示意近似）
// 语义：灰色背景上横向放置的褐色木柄石锛，右下白色标签有馆藏号与地点。
#import "_kit_pp.typ": *

#fig(948, 340, wcm: 14.0, h => {
  let (rect, ellipse, pl, ln, txt, curve) = (h.rect, h.ellipse, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 948, 340, fill: rgb("#a9a7a4"))
  rect(0, 0, 948, 60, fill: rgb("#b7b5b2"))

  // 器物投影
  ellipse(470, 286, 380, 26, fill: rgb("#8d8b88"))

  // 木柄（左粗右细，略弯）
  let wood = rgb("#7d5c3c")
  let wood-d = rgb("#553a22")
  let wood-l = rgb("#a07c55")
  let handle = (
    (78, 108), (120, 72), (250, 66), (430, 86), (600, 104), (760, 122),
    (842, 142), (848, 168), (838, 196), (748, 200), (590, 176),
    (420, 158), (250, 142), (130, 146), (86, 132),
  )
  curve(handle, fill: wood, stroke: st(wood-d, 1.2pt), close: true)
  // 木纹与高光
  curve(((110, 100), (300, 90), (520, 110), (740, 142)), stroke: st(wood-l, 1.4pt))
  curve(((120, 120), (320, 122), (540, 140), (760, 178)), stroke: st(wood-d, 0.7pt))

  // 石锛刃部（左下斜出的深色石片）
  let stone = rgb("#4b4a46")
  let stone-l = rgb("#6f6d66")
  pl(((48, 152), (128, 140), (166, 206), (150, 262), (84, 252), (42, 204)),
     fill: stone, stroke: st(rgb("#2b2a27"), 1.2pt), close: true)
  pl(((60, 164), (120, 154), (146, 204), (130, 236), (80, 228)), fill: stone-l, stroke: none, close: true)
  pl(((150, 262), (166, 206), (180, 216), (168, 258)), fill: rgb("#3a3936"), stroke: st(rgb("#2b2a27"), 0.8pt), close: true)

  // 白色标签（右下）
  pl(((724, 260), (884, 252), (892, 316), (732, 324)), fill: rgb("#f2f1ee"), stroke: st(rgb("#bdbdb9"), 0.8pt), close: true)
  txt(812, 288, [D.25,6882], size: 12pt, fill: rgb("#333333"), weight: "regular", font: "Courier New")
  txt(808, 310, [Lovell's Flat], size: 7pt, fill: rgb("#444444"), font: "Courier New")
})
