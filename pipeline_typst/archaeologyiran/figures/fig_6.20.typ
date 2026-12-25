// =====================================================================
// 图 6.20 —— 三期建筑平面图（III6、III7、IV1）
// 原图：figures/fig_6.20.jpg（1055×443）
// 说明：灰色粗带为墙体，数字为房间编号，虚线为探方边界；下附 0–10 m 比例尺，
//       右上为指北针。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1055
#let H = 443
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let wallcol = rgb("#bdbdbd")
#let wst = (paint: rgb("#777777"), thickness: 0.5pt)
#let wall = (paint: wallcol, thickness: 5.2pt)
// 带深色描边的粗墙段（先画粗浅灰，再叠细线无意义；用双线近似）
#let wline(pts) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#8a8a8a"), thickness: 5.8pt))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: wallcol, thickness: 4.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：III6 =================
  // 虚线探方边界
  draw.line(P(300, 300), P(318, 445), stroke: (paint: rgb("#444444"), thickness: 0.5pt, dash: (4pt, 3pt)))
  // 房间 1/2/3 区（上部）
  wline(((66, 8), (98, 22)))
  wline(((56, 34), (86, 48)))
  wline(((58, 44), (62, 76)))
  wline(((60, 73), (94, 101)))
  wline(((94, 101), (152, 72)))
  wline(((152, 72), (180, 118)))
  wline(((64, 86), (180, 122)))
  // 中部大房间 4 与走廊 5/6/7
  wline(((96, 150), (182, 196)))
  wline(((182, 196), (236, 158)))
  wline(((236, 158), (274, 214)))
  wline(((96, 150), (90, 170)))
  wline(((96, 187), (112, 190)))
  wline(((112, 190), (116, 306)))
  wline(((116, 306), (74, 316)))
  wline(((74, 316), (68, 402)))
  // 右侧房间 8/11
  wline(((240, 190), (272, 222)))
  wline(((272, 222), (300, 202)))
  wline(((272, 222), (286, 240)))
  wline(((226, 286), (268, 286)))
  wline(((268, 286), (276, 250)))
  // 水平隔墙 9/10/12/13/14
  wline(((68, 250), (128, 240)))
  wline(((70, 290), (124, 282)))
  wline(((74, 332), (132, 322)))
  wline(((80, 390), (176, 372)))
  // 房间 15 半圆壁龛
  let arcp = ()
  for k in range(0, 13) {
    let a = 0.25 + k * 0.20
    arcp.push(P(222 + 30 * calc.cos(a), 330 + 26 * calc.sin(a)))
  }
  draw.line(..arcp, stroke: (paint: wallcol, thickness: 4.8pt))
  wline(((202, 300), (258, 294)))
  wline(((202, 300), (204, 328)))
  wline(((258, 294), (262, 318)))

  // 房间编号 III6
  for l in ((78, 30, "1"), (72, 52, "2"), (96, 118, "3"), (152, 170, "4"), (72, 150, "5"),
            (116, 205, "6"), (150, 250, "7"), (252, 220, "8"), (46, 260, "9"), (78, 282, "10"),
            (250, 280, "11"), (96, 310, "12"), (160, 330, "13"), (56, 372, "14"), (222, 352, "15"),
            (136, 398, "16")) {
    draw.content(P(l.at(0), l.at(1)), text(size: 7.6pt)[#l.at(2)], anchor: "center")
  }
  // 小圆（井/柱）
  draw.circle(P(152, 122), radius: 8 * u, stroke: (paint: rgb("#444444"), thickness: 0.5pt))

  // ================= 中：III7 =================
  draw.line(P(470, 20), P(510, 110), stroke: (paint: rgb("#444444"), thickness: 0.5pt, dash: (4pt, 3pt)))
  draw.line(P(378, 290), P(360, 420), stroke: (paint: rgb("#444444"), thickness: 0.5pt, dash: (4pt, 3pt)))
  // 外围与主要隔墙
  wline(((398, 62), (424, 96)))
  wline(((424, 96), (460, 74)))
  wline(((460, 74), (480, 118)))
  wline(((480, 118), (548, 92)))
  wline(((548, 92), (566, 132)))
  wline(((520, 150), (590, 170)))
  wline(((590, 170), (562, 120)))
  wline(((500, 112), (494, 148)))
  wline(((494, 148), (560, 126)))
  wline(((436, 128), (420, 250)))
  wline(((420, 250), (514, 294)))
  wline(((514, 294), (536, 268)))
  wline(((514, 294), (528, 340)))
  wline(((528, 340), (544, 300)))
  wline(((544, 300), (608, 324)))
  wline(((608, 324), (628, 258)))
  wline(((628, 258), (512, 224)))
  wline(((512, 224), (520, 160)))
  wline(((520, 160), (640, 196)))
  wline(((640, 196), (662, 160)))
  wline(((612, 240), (660, 222)))
  wline(((478, 256), (560, 242)))
  wline(((560, 242), (552, 270)))
  // 横向隔墙（房间 5-16）
  wline(((444, 182), (500, 172)))
  wline(((442, 200), (504, 190)))
  wline(((438, 238), (512, 222)))
  wline(((436, 270), (510, 254)))
  wline(((432, 300), (508, 286)))
  wline(((430, 330), (506, 316)))
  wline(((428, 362), (526, 344)))
  // 右侧 17 号小房间
  wline(((546, 320), (552, 380)))
  wline(((552, 380), (602, 402)))
  wline(((602, 402), (620, 346)))
  // 房间编号 III7
  for l in ((512, 102, "1"), (486, 142, "2"), (606, 118, "3"), (560, 160, "4"), (446, 196, "5"),
            (468, 212, "6"), (574, 240, "7"), (514, 250, "8"), (464, 266, "9"), (584, 286, "10"),
            (412, 282, "11"), (470, 292, "12"), (520, 300, "13"), (474, 338, "14"), (548, 334, "15"),
            (478, 378, "16"), (574, 372, "17")) {
    draw.content(P(l.at(0), l.at(1)), text(size: 7.6pt)[#l.at(2)], anchor: "center")
  }
  // 不规则石块轮廓
  draw.line(P(596, 246), P(604, 238), P(616, 244), P(618, 258), P(606, 264), P(594, 256), close: true, stroke: (paint: rgb("#666666"), thickness: 0.5pt))
  draw.line(P(588, 260), P(596, 256), P(606, 264), P(600, 272), close: true, stroke: (paint: rgb("#666666"), thickness: 0.5pt))

  // ================= 右：IV1 =================
  draw.line(P(760, 100), P(742, 300), stroke: (paint: rgb("#444444"), thickness: 0.5pt, dash: (4pt, 3pt)))
  draw.line(P(742, 300), P(730, 445), stroke: (paint: rgb("#444444"), thickness: 0.5pt, dash: (4pt, 3pt)))
  // 主体墙
  wline(((820, 90), (862, 122)))
  wline(((822, 90), (800, 132)))
  wline(((800, 132), (838, 160)))
  wline(((862, 122), (956, 106)))
  wline(((956, 106), (1002, 214)))
  wline(((1002, 214), (986, 250)))
  wline(((986, 250), (1002, 360)))
  wline(((1002, 360), (980, 372)))
  wline(((980, 372), (992, 250)))
  wline(((838, 160), (890, 246)))
  wline(((890, 246), (940, 230)))
  wline(((940, 230), (968, 290)))
  wline(((968, 290), (996, 280)))
  wline(((890, 246), (850, 260)))
  wline(((850, 260), (870, 300)))
  wline(((870, 300), (920, 290)))
  wline(((920, 290), (940, 360)))
  wline(((940, 360), (862, 372)))
  wline(((862, 372), (838, 330)))
  wline(((838, 330), (870, 300)))
  wline(((820, 360), (840, 392)))
  wline(((840, 392), (806, 420)))
  wline(((806, 420), (820, 440)))
  wline(((870, 400), (882, 430)))
  wline(((882, 430), (900, 422)))
  // 房间编号 IV1
  for l in ((868, 150, "1"), (808, 214, "2"), (948, 222, "3"), (814, 306, "4"), (944, 344, "5")) {
    draw.content(P(l.at(0), l.at(1)), text(size: 7.6pt)[#l.at(2)], anchor: "center")
  }
  // 小圆与石块
  draw.circle(P(888, 262), radius: 7 * u, stroke: (paint: rgb("#444444"), thickness: 0.5pt))
  draw.line(P(936, 238), P(944, 228), P(954, 236), P(948, 248), close: true, stroke: (paint: rgb("#666666"), thickness: 0.5pt))

  // ================= 指北针 =================
  draw.line(P(1020, 14), P(1034, 38), stroke: (paint: rgb("#111111"), thickness: 0.7pt))
  draw.line(P(1020, 14), P(1018, 38), stroke: (paint: rgb("#111111"), thickness: 0.7pt))
  draw.content(P(1028, 8), text(size: 8pt)[N], anchor: "center")

  // ================= 比例尺 =================
  let sx = 470
  let sy = 420
  draw.line(P(sx, sy), P(sx + 180, sy), stroke: (paint: rgb("#111111"), thickness: 0.8pt))
  draw.line(P(sx, sy - 5), P(sx, sy + 5), stroke: (paint: rgb("#111111"), thickness: 0.8pt))
  draw.line(P(sx + 90, sy - 4), P(sx + 90, sy + 4), stroke: (paint: rgb("#111111"), thickness: 0.8pt))
  draw.line(P(sx + 180, sy - 5), P(sx + 180, sy + 5), stroke: (paint: rgb("#111111"), thickness: 0.8pt))
  draw.content(P(sx, sy - 12), text(size: 8pt)[0], anchor: "center")
  draw.content(P(sx + 90, sy - 12), text(size: 8pt)[5], anchor: "center")
  draw.content(P(sx + 196, sy - 12), text(size: 8pt)[10 m], anchor: "center")

  // 面板编号
  draw.content(P(20, 430), text(size: 9pt)[III6], anchor: "west")
  draw.content(P(354, 430), text(size: 9pt)[III7], anchor: "west")
  draw.content(P(732, 430), text(size: 9pt)[IV1], anchor: "west")
})