// 图 36.2　《Uncovering Pacific Pasts》书封（原图 948×595，矢量重绘）
// 语义：左侧白底陶片线描与书名框，中间五幅藏品照片（石雕、木碗、棒、面具），
//       右侧白底红色书名与介绍文字，右下角澳大利亚国立大学出版社标识。
#import "_kit_pp.typ": *

#fig(948, 595, wcm: 14.0, h => {
  let (rect, ellipse, circle, pl, ln, txt, curve, lines) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.curve, h.lines)
  rect(0, 0, 948, 595, fill: white)

  // ---------- 左上：两件陶片线描 ----------
  // 左陶片
  pl(((58, 112), (72, 92), (102, 84), (124, 96), (136, 128), (160, 150), (164, 190), (144, 206), (112, 200), (86, 206), (62, 186), (54, 150)),
     fill: rgb("#fbfbfb"), stroke: st(rgb("#3a3a3a"), 0.9pt), close: true)
  for i in range(0, 4) {
    curve(((70, 116 + i * 18), (84, 104 + i * 18), (112, 108 + i * 18), (130, 124 + i * 18)), stroke: st(rgb("#666666"), 0.6pt))
  }
  for (x, y, r) in ((96, 178, 4), (120, 178, 4), (142, 162, 4)) {
    circle(x, y, r, fill: none, stroke: st(rgb("#555555"), 0.6pt))
  }
  // 右陶片（带锯齿纹）
  pl(((236, 56), (262, 42), (304, 48), (330, 70), (356, 108), (364, 150), (350, 172), (322, 196), (288, 198), (258, 182), (244, 150), (232, 114), (230, 84)),
     fill: rgb("#fbfbfb"), stroke: st(rgb("#3a3a3a"), 0.9pt), close: true)
  for i in range(0, 5) {
    let y = 70 + i * 22
    pl(((240 + i * 4, y), (266 + i * 3, y + 12), (292, y + 4), (320, y + 16), (352, y + 6)), stroke: st(rgb("#555555"), 0.7pt), close: false)
  }
  for i in range(0, 4) {
    curve(((246 + i * 26, 176), (254 + i * 26, 160), (262 + i * 26, 176)), stroke: st(rgb("#555555"), 0.7pt))
  }

  // 书名框
  rect(36, 110, 470, 196, fill: white, stroke: st(rgb("#aaaaaa"), 0.7pt))
  txt(252, 132, [揭开太平洋的过去], size: 17pt, fill: rgb("#1a1a1a"), anchor: "center", font: "Times New Roman")
  txt(252, 164, [考古学史], size: 12pt, fill: rgb("#2a2a2a"), anchor: "center", font: "Times New Roman")

  // ---------- 中上：石雕（深色背景） ----------
  rect(476, 8, 688, 170, fill: rgb("#1f1d1b"))
  curve(((500, 90), (512, 52), (560, 36), (630, 34), (664, 56), (670, 100), (640, 132), (570, 138), (512, 122)),
        fill: rgb("#8d7a63"), stroke: st(rgb("#4d4033"), 1pt), close: true)
  for i in range(0, 6) {
    curve(((520 + i * 24, 70 + i * 6), (536 + i * 24, 54 + i * 6), (552 + i * 24, 70 + i * 6)), stroke: st(rgb("#5a4a39"), 0.8pt))
  }
  curve(((508, 110), (560, 126), (630, 122), (666, 100)), stroke: st(rgb("#4d4033"), 1pt))

  // ---------- 中中：木碗（白色高光背景） ----------
  rect(476, 178, 688, 338, fill: rgb("#ececec"))
  ellipse(580, 258, 88, 54, fill: rgb("#6f5a44"), stroke: st(rgb("#4a3a2a"), 1pt))
  ellipse(576, 250, 66, 34, fill: rgb("#3f3024"), stroke: st(rgb("#2b2018"), 1pt))
  ellipse(580, 286, 78, 22, fill: rgb("#8a7359"), stroke: none)
  curve(((494, 260), (520, 296), (580, 310), (640, 296), (666, 250)), stroke: st(rgb("#4a3a2a"), 1.2pt))

  // ---------- 下左：木棒（深色背景） ----------
  rect(8, 346, 212, 588, fill: rgb("#242322"))
  pl(((74, 370), (98, 356), (116, 384), (126, 470), (142, 560), (112, 580), (84, 564), (74, 470), (66, 404)),
     fill: rgb("#7d6244"), stroke: st(rgb("#4a3824"), 1pt), close: true)
  curve(((92, 366), (108, 380), (114, 470), (128, 550)), stroke: st(rgb("#a48a68"), 3pt))
  // 浅色缠绕带
  rect(80, 396, 120, 410, fill: rgb("#b9a482"), stroke: st(rgb("#7a6648"), 0.6pt))

  // ---------- 下中：面具（灰色背景） ----------
  rect(218, 346, 492, 588, fill: rgb("#7f7f7f"))
  // 外环（椭圆环，红黑三角纹）
  ellipse(350, 448, 66, 92, fill: none, stroke: st(rgb("#5a3320"), 16pt))
  ellipse(350, 448, 66, 92, fill: none, stroke: st(rgb("#d8c8a4"), 3pt))
  for i in range(0, 16) {
    let a = (i * 22.5) * 1deg
    let x = 350 + 66 * calc.cos(a)
    let y = 448 + 92 * calc.sin(a)
    circle(x, y, 5, fill: rgb("#b5472c"), stroke: none)
  }
  // 颈柱
  rect(336, 460, 364, 572, fill: rgb("#d6c7a4"), stroke: st(rgb("#8a7654"), 0.8pt))
  pl(((344, 470), (356, 470), (360, 560), (340, 560)), fill: rgb("#8f7a58"), stroke: none, close: true)
  // 面具脸
  ellipse(350, 512, 34, 36, fill: rgb("#e3d5b4"), stroke: st(rgb("#3a2a1c"), 1pt))
  circle(334, 504, 9, fill: rgb("#d8d8d8"), stroke: st(rgb("#2a1a10"), 1.2pt))
  circle(366, 504, 9, fill: rgb("#d8d8d8"), stroke: st(rgb("#2a1a10"), 1.2pt))
  circle(334, 504, 3, fill: rgb("#1a110a"), stroke: none)
  circle(366, 504, 3, fill: rgb("#1a110a"), stroke: none)
  pl(((330, 520), (350, 526), (370, 520), (350, 552)), fill: rgb("#b83a2c"), stroke: st(rgb("#5a1e14"), 0.8pt), close: true)
  ellipse(350, 462, 22, 10, fill: rgb("#5a3320"), stroke: none)

  // ---------- 下右：高面具（浅色背景） ----------
  rect(498, 346, 688, 588, fill: rgb("#f3f2ef"))
  // 长颈/柱
  pl(((572, 368), (604, 366), (620, 520), (620, 566), (560, 566), (562, 520)), fill: rgb("#d9cfba"), stroke: st(rgb("#9a8a6c"), 0.8pt), close: true)
  // 面具头部
  ellipse(590, 520, 44, 40, fill: rgb("#e8e0cc"), stroke: st(rgb("#3a3226"), 1pt))
  // 黑红几何纹
  pl(((552, 486), (590, 470), (628, 486), (616, 506), (590, 494), (564, 506)), fill: rgb("#2a2620"), stroke: none, close: true)
  circle(574, 518, 9, fill: rgb("#f1eee6"), stroke: st(rgb("#1f1b16"), 1.4pt))
  circle(606, 518, 9, fill: rgb("#f1eee6"), stroke: st(rgb("#1f1b16"), 1.4pt))
  circle(574, 518, 3, fill: rgb("#1f1b16"), stroke: none)
  circle(606, 518, 3, fill: rgb("#1f1b16"), stroke: none)
  pl(((570, 538), (590, 532), (610, 538), (590, 560)), fill: rgb("#b03a2c"), stroke: st(rgb("#3a1a12"), 0.8pt), close: true)
  // 环绕的绳圈
  ellipse(590, 570, 60, 14, fill: none, stroke: st(rgb("#6d5a3c"), 2.2pt))

  // ---------- 右侧文字 ----------
  let red = rgb("#9e2a26")
  let blk = rgb("#222222")
  txt(696, 44, [揭开太平洋的过去], size: 12.5pt, fill: red, anchor: "west", weight: "bold", font: "Times New Roman")
  let p1 = (
    [器物承载着许多故事：],
    [它们由谁制作、谁使用、],
    [又由谁交易。],
    [《揭开太平洋的过去：],
    [大洋洲考古学史》探讨],
    [太平洋考古学发展核心的],
    [思想、人物与网络。],
  )
  lines(696, 68, p1, size: 6.6pt, lh: 11.5, fill: blk, anchor: "west", font: "Times New Roman")
  let p2 = (
    [澳大利亚国家博物馆与],
    [澳大利亚国立大学合作，],
    [展出来自巴布亚官方收藏的],
    [器物。这批藏品由澳属],
    [巴布亚领地政府官员于],
    [20 世纪初采集，],
    [由各类文化材料组成。],
  )
  lines(696, 182, p2, size: 6.6pt, lh: 11.5, fill: blk, anchor: "west", font: "Times New Roman")
  // 右下出版社标记
  txt(906, 548, [A.], size: 9pt, fill: red, anchor: "center", weight: "bold", font: "Times New Roman")
  txt(906, 570, [A.], size: 7pt, fill: rgb("#b56a64"), anchor: "center", font: "Times New Roman")
})
