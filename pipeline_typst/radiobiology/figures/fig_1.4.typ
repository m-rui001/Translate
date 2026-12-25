// =====================================================================
// 图 1.4 —— 菲利普·爱德华·安东·冯·伦纳德（Philipp Eduard Anton von Lenard，
// 1862—1947），德国物理学家，阴极射线与光电效应研究。
// 原图：fig_1.4.png 与 fig_1.3.png 相同（为重复扫描页）；
// 按图题重绘为独立的灰度肖像，页面尺寸保持 934×1440。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 1440
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let oval(cx, cy, rx, ry, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(48) {
    let a = i / 48 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: rgb("#555555"), th: 1pt) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th))
#let R(x1, y1, x2, y2, fill: none, stroke: none, th: 1pt) = draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 画框与底纹
  R(40, 50, 894, 1290, fill: rgb("#ececec"), stroke: rgb("#b4b4b4"), th: 2pt)
  oval(467, 580, 310, 360, fill: rgb("#dadada"))
  oval(467, 500, 230, 250, fill: rgb("#e2e2e2"))
  R(58, 68, 876, 1272, fill: none, stroke: rgb("#c8c8c8"), th: 1pt)

  // 肩部与深色西装
  fpg(P(110, 1290), P(136, 1160), P(216, 1052), P(338, 994), P(467, 960), P(596, 994), P(718, 1052), P(798, 1160), P(824, 1290), fill: rgb("#2c2c2c"))
  // 西装翻领
  fpg(P(338, 994), P(467, 1082), P(404, 1290), P(246, 1290), P(286, 1080), fill: rgb("#202020"))
  fpg(P(596, 994), P(467, 1082), P(530, 1290), P(688, 1290), P(648, 1080), fill: rgb("#202020"))
  // 衬衫
  fpg(P(338, 994), P(467, 1042), P(596, 994), P(602, 1082), P(467, 1184), P(332, 1082), fill: rgb("#f4f4f4"))
  // 衬衫领
  fpg(P(354, 992), P(432, 1002), P(467, 1074), P(388, 1084), fill: rgb("#ffffff"), stroke: rgb("#c8c8c8"), th: 1.5pt)
  fpg(P(580, 992), P(502, 1002), P(467, 1074), P(546, 1084), fill: rgb("#ffffff"), stroke: rgb("#c8c8c8"), th: 1.5pt)
  // 领带
  fpg(P(467, 1084), P(503, 1102), P(516, 1218), P(467, 1282), P(418, 1218), P(431, 1102), fill: rgb("#666666"), stroke: rgb("#444444"), th: 1.5pt)
  fpg(P(440, 1068), P(494, 1068), P(503, 1102), P(467, 1116), P(431, 1102), fill: rgb("#555555"), stroke: rgb("#3c3c3c"), th: 1.5pt)
  for k in range(4) {
    L(438 + k * 5, 1130 + k * 32, 500 - k * 3, 1120 + k * 32, fill: rgb("#7a7a7a"), th: 2pt)
  }

  // 颈部
  fpg(P(400, 850), P(534, 850), P(544, 996), P(467, 1046), P(390, 996), fill: rgb("#bdbdbd"), stroke: rgb("#9d9d9d"), th: 1.5pt)
  // 下巴阴影
  fpg(P(402, 870), P(467, 930), P(532, 870), P(524, 952), P(467, 998), P(410, 952), fill: rgb("#a8a8a8"))

  // 耳朵
  oval(280, 566, 30, 62, fill: rgb("#c4c4c4"), stroke: rgb("#a2a2a2"), th: 1.5pt)
  oval(654, 566, 30, 62, fill: rgb("#c4c4c4"), stroke: rgb("#a2a2a2"), th: 1.5pt)
  oval(282, 566, 13, 33, fill: rgb("#b0b0b0"))
  oval(652, 566, 13, 33, fill: rgb("#b0b0b0"))

  // 头部
  oval(467, 566, 186, 244, fill: rgb("#cecece"), stroke: rgb("#b0b0b0"), th: 2pt)
  // 额头与颧部明暗
  oval(467, 468, 122, 66, fill: rgb("#d8d8d8"))
  oval(362, 664, 44, 36, fill: rgb("#c6c6c6"))
  oval(572, 664, 44, 36, fill: rgb("#c6c6c6"))
  oval(467, 786, 72, 46, fill: rgb("#c4c4c4"))

  // 白发
  oval(467, 386, 204, 142, fill: rgb("#ececec"), stroke: rgb("#c8c8c8"), th: 2pt)
  oval(292, 474, 46, 100, fill: rgb("#e6e6e6"), stroke: rgb("#c4c4c4"), th: 1.5pt)
  oval(642, 474, 46, 100, fill: rgb("#e6e6e6"), stroke: rgb("#c4c4c4"), th: 1.5pt)
  // 发丝
  for k in range(7) {
    L(340 + k * 34, 300 + k * 6, 300 + k * 36, 390 + k * 5, fill: rgb("#d8d8d8"), th: 1.8pt)
  }
  for k in range(4) {
    L(330 + k * 12, 410, 316 + k * 10, 510, fill: rgb("#d0d0d0"), th: 1.5pt)
    L(604 - k * 12, 410, 618 - k * 10, 510, fill: rgb("#d0d0d0"), th: 1.5pt)
  }
  // 额纹
  L(382, 486, 458, 482, fill: rgb("#b9b9b9"), th: 1.5pt)
  L(476, 482, 552, 486, fill: rgb("#b9b9b9"), th: 1.5pt)
  L(396, 506, 456, 502, fill: rgb("#bebebe"), th: 1.2pt)
  L(478, 502, 538, 506, fill: rgb("#bebebe"), th: 1.2pt)

  // 眉毛
  L(366, 536, 446, 524, fill: rgb("#8a8a8a"), th: 4.5pt)
  L(488, 524, 568, 536, fill: rgb("#8a8a8a"), th: 4.5pt)

  // 眼睛
  oval(410, 566, 42, 22, fill: rgb("#f6f6f6"), stroke: rgb("#7a7a7a"), th: 1.8pt)
  oval(524, 566, 42, 22, fill: rgb("#f6f6f6"), stroke: rgb("#7a7a7a"), th: 1.8pt)
  oval(414, 566, 15, 15, fill: rgb("#555555"))
  oval(528, 566, 15, 15, fill: rgb("#555555"))
  oval(414, 566, 7, 7, fill: rgb("#1c1c1c"))
  oval(528, 566, 7, 7, fill: rgb("#1c1c1c"))
  L(366, 552, 446, 548, fill: rgb("#8a8a8a"), th: 2pt)
  L(488, 548, 568, 552, fill: rgb("#8a8a8a"), th: 2pt)
  // 眼袋
  L(382, 596, 446, 600, fill: rgb("#b6b6b6"), th: 1.2pt)
  L(488, 600, 552, 596, fill: rgb("#b6b6b6"), th: 1.2pt)

  // 鼻
  L(467, 560, 460, 648, fill: rgb("#b0b0b0"), th: 2.2pt)
  L(460, 648, 440, 664, fill: rgb("#a8a8a8"), th: 1.8pt)
  L(460, 648, 490, 662, fill: rgb("#a8a8a8"), th: 1.8pt)
  fpg(P(440, 664), P(462, 678), P(492, 664), P(474, 670), fill: rgb("#a0a0a0"))

  // 白色大胡子
  fpg(P(344, 704), P(378, 676), P(432, 680), P(467, 666), P(502, 680), P(556, 676), P(590, 704), P(574, 734), P(512, 720), P(467, 712), P(422, 720), P(360, 734), fill: rgb("#d8d8d8"), stroke: rgb("#adadad"), th: 2pt)
  for k in range(6) {
    L(382 + k * 26, 688 + k * 2, 370 + k * 28, 722, fill: rgb("#c4c4c4"), th: 1.4pt)
  }
  // 嘴与下唇
  L(430, 742, 504, 742, fill: rgb("#7a7a7a"), th: 2.5pt)
  oval(467, 758, 36, 12, fill: rgb("#bcbcbc"))
  L(438, 770, 496, 770, fill: rgb("#a8a8a8"), th: 1.5pt)

  // 下颌轮廓线
  L(300, 640, 330, 740, fill: rgb("#b4b4b4"), th: 1.8pt)
  L(634, 640, 604, 740, fill: rgb("#b4b4b4"), th: 1.8pt)
  L(330, 740, 410, 836, fill: rgb("#b4b4b4"), th: 1.8pt)
  L(604, 740, 524, 836, fill: rgb("#b4b4b4"), th: 1.8pt)
  L(410, 836, 467, 856, fill: rgb("#b0b0b0"), th: 1.5pt)
  L(524, 836, 467, 856, fill: rgb("#b0b0b0"), th: 1.5pt)

  // 姓名与生卒年
  T(467, 1348, [菲利普·爱德华·安东·冯·伦纳德], size: 24pt, weight: "bold")
  T(467, 1396, [（1862—1947）· 德国物理学家], size: 17pt, fill: rgb("#3a3a3a"))
})
