// 图 29.4　《Publishers' Weekly》1962 年 3 月 19 日广告（原图 827×1222，矢量重绘）
// 语义：整版书讯广告：大标题 THOR HEYERDAHL'S、立体书影《ARCHAEOLOGY OF EASTER ISLAND》、
//       两栏文字介绍与价目、兰德麦克奈利出版公司地址及页脚。
#import "_kit_pp.typ": *

#fig(827, 1222, wcm: 14.0, h => {
  let (rect, ellipse, circle, pl, ln, txt, lines) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.lines)
  rect(0, 0, 827, 1222, fill: rgb("#fdfdfb"))
  let black = rgb("#1b1b1b")
  let sans = "Arial"
  let serif = "Times New Roman"

  // ---------- 顶部大标题 ----------
  txt(414, 74, [THOR HEYERDAHL'S], size: 48pt, fill: black, anchor: "center", weight: "bold", font: "Arial Black")
  txt(414, 134, [famous bestsellers Kon-Tiki and Aku-Aku raised a storm of controversy over], size: 9.5pt, fill: black, anchor: "center", font: sans)
  txt(414, 154, [Polynesian race origins and “the secrets of Easter Island.” Now], size: 9.5pt, fill: black, anchor: "center", font: sans)
  txt(414, 174, [EASTER ISLAND is the official documentation for Aku-Aku as], size: 9.5pt, fill: black, anchor: "center", weight: "bold", font: sans)
  txt(414, 194, [AMERICAN INDIANS IN THE PACIFIC was for Kon-Tiki.], size: 9.5pt, fill: black, anchor: "center", weight: "bold", font: sans)

  // ---------- 书影（立体，书脊朝右） ----------
  // 右侧书页厚度
  pl(((486, 254), (512, 238), (512, 720), (488, 752)), fill: rgb("#b7b7b7"), stroke: st(rgb("#555555"), 0.8pt), close: true)
  for i in range(0, 16) {
    ln((490 + i * 1.4, 268 + i * 1.2), (490 + i * 1.4, 736 + i * 1.2), stroke: st(rgb("#7d7d7d"), 0.4pt))
  }
  // 封面（深色上半 + 黑白照片下半）
  pl(((116, 232), (486, 236), (486, 746), (126, 700)), fill: rgb("#1c1c1c"), stroke: st(rgb("#111111"), 1pt), close: true)
  // 书脊左侧窄条
  pl(((108, 240), (126, 232), (132, 700), (116, 708)), fill: rgb("#2c2c2c"), stroke: st(rgb("#111111"), 0.8pt), close: true)
  // 封面上方小字
  txt(300, 296, [REPORTS OF THE NORWEGIAN ARCHAEOLOGICAL], size: 4.2pt, fill: rgb("#e9e9e9"), font: sans)
  txt(300, 308, [EXPEDITION TO EASTER ISLAND AND THE EAST PACIFIC], size: 4.2pt, fill: rgb("#e9e9e9"), font: sans)
  // 书名
  txt(300, 366, [ARCHAEOLOGY OF], size: 19pt, fill: rgb("#f4f4f4"), font: serif, weight: "bold")
  txt(300, 412, [EASTER ISLAND], size: 20pt, fill: rgb("#f4f4f4"), font: serif, weight: "bold")
  txt(300, 448, [THOR HEYERDAHL AND EDWIN N. FERDON, JR.], size: 5pt, fill: rgb("#dddddd"), font: sans)
  txt(300, 462, [EDITORS], size: 4.4pt, fill: rgb("#cccccc"), font: sans)
  // 封面下方照片（摩艾石刻与人物）
  rect(128, 482, 484, 738, fill: rgb("#8a8a8a"))
  pl(((128, 600), (200, 520), (270, 540), (340, 620), (430, 600), (484, 660), (484, 738), (128, 738)), fill: rgb("#5e5e5e"), stroke: none, close: true)
  pl(((170, 520), (240, 500), (280, 580), (230, 640), (166, 610)), fill: rgb("#d6d6d6"), stroke: st(rgb("#444444"), 0.6pt), close: true)
  pl(((300, 560), (380, 540), (440, 610), (410, 690), (320, 670)), fill: rgb("#bdbdbd"), stroke: st(rgb("#444444"), 0.6pt), close: true)
  for (x, y, r) in ((150, 560, 18), (420, 630, 22), (380, 700, 16)) {
    circle(x, y, r, fill: rgb("#4b4b4b"), stroke: none)
  }

  // 右侧声明文字
  txt(534, 566, [], size: 8.5pt)
  lines(534, 546, (
    [Thor Heyerdahl is to be],
    [awarded the coveted VEGA],
    [MEDAL by the King of],
    [Sweden on April 24th for],
    [contributions to Geographical],
    [Science.],
  ), size: 8.7pt, lh: 18, fill: black, anchor: "west", font: sans, weight: "bold")

  // ---------- 中部小标题 ----------
  txt(414, 770, [ARCHAEOLOGY OF EASTER ISLAND], size: 13pt, fill: black, anchor: "center", weight: "bold", font: "Arial Narrow")

  // ---------- 左栏 ----------
  let left = (
    [Reports of the Norwegian Archaeological],
    [Expedition to Easter Island and the East],
    [Pacific: Thor Heyerdahl and Edwin N.],
    [Ferdon, editors with contributions by],
    [William Mulloy, Arne Skjølsvold, Carlyle],
    [S. Smith.],
  )
  lines(60, 796, left, size: 9.6pt, lh: 15, fill: black, anchor: "west", font: sans)
  let left2 = (
    [Here is the scientific report of the find-],
    [ings of Thor Heyerdahl and his team of],
    [archaeological experts when they system-],
    [atically studied the mysteries of Easter],
    [Island. This long-awaited work includes ten],
    [foldout maps, 96 pages of photographs],
    [and hundreds of maps and drawings. A],
  )
  lines(60, 900, left2, size: 9.6pt, lh: 15, fill: black, anchor: "west", font: sans)

  // ---------- 右栏 ----------
  lines(432, 794, (
    [“find” for the archaeologist — and for],
    [those intensely interested in the myster-],
    [ies of lost races.],
  ), size: 9.6pt, lh: 15, fill: black, anchor: "west", font: sans)
  txt(432, 848, [616 pages, 8½ by 11 inches], size: 9.6pt, fill: black, anchor: "west", font: sans)
  txt(760, 870, [April 15   \$25.00], size: 9.6pt, fill: black, anchor: "east", font: sans)
  // AKU-AKU
  txt(432, 888, [AKU-AKU], size: 9.6pt, fill: black, anchor: "west", weight: "bold", font: "Arial Narrow")
  txt(432, 904, [Book-of-the-Month Club Selection.], size: 9.6pt, fill: black, anchor: "west", font: sans)
  txt(432, 920, [62 full-color photographs.   \$6.95], size: 9.6pt, fill: black, anchor: "west", font: sans)
  // KON-TIKI
  txt(432, 938, [KON-TIKI], size: 9.6pt, fill: black, anchor: "west", weight: "bold", font: "Arial Narrow")
  txt(432, 954, [Book-of-the-Month Club Selection.], size: 9.6pt, fill: black, anchor: "west", font: sans)
  txt(432, 970, [80 photographs. \$5.95], size: 9.6pt, fill: black, anchor: "west", font: sans)
  txt(432, 986, [Color edition for children, \$4.95], size: 9.6pt, fill: black, anchor: "west", font: sans)
  // AMERICAN INDIANS IN THE PACIFIC
  txt(432, 1004, [AMERICAN INDIANS IN THE PACIFIC], size: 9.6pt, fill: black, anchor: "west", weight: "bold", font: "Arial Narrow")
  txt(432, 1020, [Photographs, 912 pages, 7″ x 10″, \$15.00], size: 9.6pt, fill: black, anchor: "west", font: sans)

  // ---------- 出版社行 ----------
  // 圆形标志（地球/罗盘）
  circle(82, 1072, 22, fill: none, stroke: st(black, 1.6pt))
  ln((62, 1072), (102, 1072), stroke: st(black, 1.2pt))
  ellipse(82, 1072, 9, 22, fill: none, stroke: st(black, 1.2pt))
  pl(((70, 1058), (94, 1086), (82, 1088), (82, 1080)), fill: black, stroke: none, close: true)
  txt(112, 1074, [RAND McNALLY & COMPANY, P.O. Box 7600, Chicago 80, Illinois], size: 12.5pt, fill: black, anchor: "west", weight: "bold", font: sans)

  // ---------- 页脚 ----------
  txt(28, 1206, [MARCH 19, 1962], size: 6.5pt, fill: black, anchor: "west", font: sans)
  txt(430, 1200, [PUBLISHERS' WEEKLY], size: 12pt, fill: rgb("#8a8a8a"), anchor: "center", font: "Segoe Script", angle: -2deg)
  txt(800, 1206, [13], size: 6.5pt, fill: black, anchor: "east", font: sans)
})
