// 图 14.1　Rudolf Pöch 纪念卡片（原图 948×464，照片矢量示意近似）
// 语义：米色卡片左半为德文生平小传，右半为 Pöch 黑白肖像。
#import "_kit_pp.typ": *

#fig(948, 464, wcm: 14.0, h => {
  let (rect, ellipse, circle, pl, ln, txt, curve, lines) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.curve, h.lines)
  rect(0, 0, 948, 464, fill: rgb("#e3dcd2"))
  rect(0, 0, 565, 464, fill: rgb("#e6dfd5"))
  // 右侧肖像底色
  rect(565, 0, 948, 464, fill: rgb("#3a3833"))

  // 肖像（灰阶）
  let skin = rgb("#bdb7ad")
  let skin-d = rgb("#8f897f")
  let suit = rgb("#2b2a27")
  let suit-l = rgb("#45433e")
  let hair = rgb("#4a443c")
  // 肩部
  curve(((592, 464), (606, 380), (700, 336), (790, 330), (886, 360), (948, 410), (948, 464)), fill: suit, stroke: none, close: true)
  // 衬衫领
  pl(((748, 330), (792, 354), (800, 404), (770, 372)), fill: rgb("#e6e1d8"), stroke: none, close: true)
  pl(((792, 354), (842, 326), (842, 392), (800, 404)), fill: rgb("#d6cfc4"), stroke: none, close: true)
  // 领带/领结
  pl(((778, 376), (810, 372), (824, 420), (782, 430)), fill: rgb("#1f1e1c"), stroke: none, close: true)
  // 颈
  pl(((752, 276), (842, 270), (846, 336), (786, 358), (750, 324)), fill: skin-d, stroke: none, close: true)
  // 头部
  let face = ((690, 150), (722, 92), (782, 62), (848, 68), (896, 108), (912, 176), (900, 246), (862, 296), (808, 320), (756, 312), (712, 276), (688, 216))
  curve(face, fill: skin, stroke: none, close: true)
  // 头发
  curve(((686, 158), (700, 90), (770, 48), (850, 48), (904, 88), (920, 152), (908, 132), (860, 96), (794, 84), (736, 104), (704, 152)), fill: hair, stroke: none, close: true)
  // 五官（简化）
  curve(((718, 158), (744, 148), (768, 154)), stroke: st(rgb("#4a443c"), 2.4pt))
  curve(((808, 152), (834, 144), (860, 154)), stroke: st(rgb("#4a443c"), 2.4pt))
  ellipse(744, 174, 12, 6, fill: rgb("#2c2a26"), stroke: none)
  ellipse(834, 170, 12, 6, fill: rgb("#2c2a26"), stroke: none)
  curve(((792, 172), (782, 216), (770, 232), (796, 238)), stroke: st(skin-d, 2pt))
  // 胡须
  curve(((744, 246), (778, 236), (808, 238), (842, 248), (856, 270), (820, 272), (792, 262), (760, 274), (740, 270)), fill: rgb("#6d655a"), stroke: none, close: true)
  curve(((756, 284), (790, 290), (826, 284)), stroke: st(rgb("#5a5048"), 2.4pt))

  // 左侧文字
  let dark = rgb("#2a2620")
  txt(152, 40, [Rudolf PÖCH], size: 22pt, fill: dark, anchor: "west", weight: "bold", font: "Arial Narrow")
  txt(150, 52, [geb. 1870, gest. 1921], size: 9pt, fill: dark, anchor: "west")
  lines(150, 82, (
    [Dr med. et phil., Prof. f. Anthropologie und Ethno-],
    [logie, unternahm mehrere Forschungsreisen;],
    [1904–06 nach Neuguinea (Nachweis einer klein-],
    [wüchsigen Bevölkerung, erstmalige Ausgra-],
    [bungen an der SO-Küste) und Australien. Pöch],
    [sammelte ca. 3.700 Ethnographica.],
  ), size: 9.2pt, lh: 22, fill: dark, anchor: "west")
})
