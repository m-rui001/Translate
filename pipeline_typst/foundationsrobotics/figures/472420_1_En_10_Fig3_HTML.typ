// 图 10.3  Kinova Gen3 lite 机械臂的正视图与侧视图（各关节坐标系与连杆尺寸）
// 原图 1181×1042
#import "_kit.typ": *
#fig(1181, 1042, wcm: 13, h => {
  let (P, rect, circle, txt, ln, pl, arr, lines) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr, h.lines)
  let blk = rgb("#111111")
  let red = rgb("#e02020")
  let green = rgb("#2ca02c")
  let blue = rgb("#1f4fbf")
  // 关节坐标系：红 x、绿 y、蓝 z、蓝圆环原点
  let frame(x, y, sx, sy, sz, r: 22, green-dir: 1) = {
    arr((x, y), (x + sx, y), col: red, t: 1.6pt, scale: 0.45)
    arr((x, y), (x + green-dir * sy, y), col: green, t: 1.6pt, scale: 0.45)
    arr((x, y), (x, y - sz), col: blue, t: 1.6pt, scale: 0.45)
    circle(x, y, 7, fill: white, stroke: st(red, 1.8pt))
    circle(x, y, 3, fill: white, stroke: st(blue, 1.2pt))
  }
  // ---------- 正视图 ----------
  // 基座
  rect(342, 968, 442, 1028, fill: white, stroke: st(blk, 1.4pt))
  rect(378, 1000, 430, 1018, fill: white, stroke: st(blk, 1pt))
  // 立柱（Actuator 1）
  rect(352, 800, 436, 968, fill: white, stroke: st(blk, 1.4pt))
  ln((394, 800), (394, 968), stroke: st(blk, 1pt))
  // 下臂段（Actuator 2）
  rect(366, 700, 430, 800, fill: white, stroke: st(blk, 1.4pt))
  // 肘部至前臂（Actuator 3–4）
  rect(366, 560, 394, 700, fill: white, stroke: st(blk, 1.4pt))
  rect(348, 560, 430, 640, fill: white, stroke: st(blk, 1.4pt))
  // 前臂竖直段
  rect(350, 430, 392, 560, fill: white, stroke: st(blk, 1.4pt))
  // 腕部
  rect(348, 372, 434, 432, fill: white, stroke: st(blk, 1.4pt))
  circle(390, 402, 26, fill: white, stroke: st(blk, 1.2pt))
  // 末端执行器两指
  pl(((356, 372), (330, 292), (346, 286), (376, 360)), fill: white, stroke: st(blk, 1.4pt), close: true)
  pl(((426, 372), (452, 292), (436, 286), (406, 360)), fill: white, stroke: st(blk, 1.4pt), close: true)
  rect(374, 352, 414, 378, fill: white, stroke: st(blk, 1.2pt))
  // 正视图坐标原点 O1..O6
  frame(390, 980, 52, 78, 52)
  txt(390, 1012, [$O_1$], size: 14pt)
  frame(390, 800, 34, 60, 60, green-dir: 1)
  txt(392, 832, [$O_2$], size: 14pt)
  frame(372, 578, 46, 62, 80, green-dir: 1)
  txt(336, 574, [$O_3$], size: 14pt)
  frame(404, 578, 46, 62, 80, green-dir: 1)
  txt(424, 574, [$O_4$], size: 14pt)
  frame(392, 312, 70, 78, 86, green-dir: 1)
  txt(412, 340, [$O_5$], size: 14pt)
  // O6 在左侧外部（引线指向腕部）
  arr((310, 372), (386, 404), col: blk, t: 1.4pt, scale: 0.4)
  frame(308, 372, 76, 68, 86, green-dir: -1)
  txt(334, 410, [$O_6$], size: 14pt)
  // O_TOOL 在顶部
  frame(392, 62, 36, 78, 60, green-dir: 1)
  txt(430, 58, [$O_("工具")$], size: 13pt)
  // 正视图尺寸标注
  let dim(x, y0, y1, label, side: 1) = {
    arr((x, y0), (x, y1), col: blk, t: 1.2pt, scale: 0.4, both: true)
    ln((x - 10, y0), (x + 10, y0), stroke: st(blk, 1pt))
    ln((x - 10, y1), (x + 10, y1), stroke: st(blk, 1pt))
    txt(x, (y0 + y1) / 2, label, size: 12pt, anchor: if side > 0 { "west" } else { "east" })
  }
  let xoff = 30
  ln((392, 62), (530, 62), stroke: st(blk, 1pt))
  arr((518, 62), (518, 142), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((420, 142), (528, 142), stroke: st(blk, 1pt))
  txt(545, 106, [130], size: 13pt, anchor: "west")
  ln((392, 372), (530, 372), stroke: st(blk, 1pt))
  ln((392, 542), (530, 542), stroke: st(blk, 1pt))
  arr((518, 382), (518, 532), col: blk, t: 1.2pt, scale: 0.4, both: true)
  txt(545, 462, [140], size: 13pt, anchor: "west")
  ln((392, 552), (530, 552), stroke: st(blk, 1pt))
  ln((392, 792), (530, 792), stroke: st(blk, 1pt))
  arr((518, 562), (518, 782), col: blk, t: 1.2pt, scale: 0.4, both: true)
  txt(545, 678, [280], size: 13pt, anchor: "west")
  ln((392, 802), (530, 802), stroke: st(blk, 1pt))
  ln((392, 952), (530, 952), stroke: st(blk, 1pt))
  arr((518, 812), (518, 942), col: blk, t: 1.2pt, scale: 0.4, both: true)
  txt(545, 882, [115], size: 13pt, anchor: "west")
  ln((392, 962), (530, 962), stroke: st(blk, 1pt))
  ln((392, 1028), (530, 1028), stroke: st(blk, 1pt))
  arr((518, 972), (518, 1020), col: blk, t: 1.2pt, scale: 0.4, both: true)
  txt(545, 1000, [128.3], size: 13pt, anchor: "west")
  // 20 与 30 标注
  ln((330, 430), (330, 462), stroke: st(blk, 1pt))
  arr((330, 445), (366, 445), col: blk, t: 1.2pt, scale: 0.4, both: true)
  txt(318, 462, [20], size: 12pt)
  arr((330, 856), (366, 856), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((330, 824), (330, 880), stroke: st(blk, 1pt))
  txt(318, 890, [30], size: 12pt)
  // ---------- 执行器标签 ----------
  let lab(y, body) = txt(630, y, body, size: 19pt, anchor: "west")
  lab(203, [执行器 6])
  lab(305, [执行器 5])
  lab(384, [执行器 4])
  lab(558, [执行器 3])
  lab(788, [执行器 2])
  lab(894, [执行器 1])
  lab(986, [基座坐标系])
  // ---------- 侧视图 ----------
  // 基座
  rect(730, 952, 870, 1024, fill: white, stroke: st(blk, 1.4pt))
  // 立柱
  rect(752, 500, 862, 952, fill: white, stroke: st(blk, 1.4pt))
  ln((806, 500), (806, 952), stroke: st(blk, 1pt))
  // 顶部大臂
  rect(760, 300, 836, 510, fill: white, stroke: st(blk, 1.4pt))
  // 腕部
  rect(762, 215, 848, 315, fill: white, stroke: st(blk, 1.4pt))
  circle(806, 268, 26, fill: white, stroke: st(blk, 1.2pt))
  // 末端
  rect(794, 96, 826, 222, fill: white, stroke: st(blk, 1.4pt))
  pl(((798, 96), (790, 52), (812, 52), (818, 96)), fill: white, stroke: st(blk, 1.2pt), close: true)
  // 侧视图坐标系 O5、O6
  frame(862, 300, 46, 42, 62, green-dir: 1)
  txt(864, 338, [$O_5$], size: 14pt)
  frame(790, 326, 46, 42, 62, green-dir: -1)
  txt(814, 358, [$O_6$], size: 14pt)
  // 侧视图尺寸
  ln((760, 92), (900, 92), stroke: st(blk, 1pt))
  arr((880, 108), (946, 108), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((870, 104), (870, 202), stroke: st(blk, 1pt))
  txt(955, 130, [28.5], size: 13pt, anchor: "west")
  ln((760, 212), (900, 212), stroke: st(blk, 1pt))
  ln((760, 312), (900, 312), stroke: st(blk, 1pt))
  arr((752, 222), (752, 302), col: blk, t: 1.2pt, scale: 0.4, both: true)
  txt(735, 262, [105], size: 13pt, anchor: "east")
  ln((760, 332), (900, 332), stroke: st(blk, 1pt))
  ln((760, 432), (900, 432), stroke: st(blk, 1pt))
  arr((752, 342), (752, 422), col: blk, t: 1.2pt, scale: 0.4, both: true)
  txt(735, 382, [105], size: 13pt, anchor: "east")
  arr((900, 280), (946, 280), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((880, 276), (880, 372), stroke: st(blk, 1pt))
  txt(955, 330, [28.5], size: 13pt, anchor: "west")
  // ---------- 底部坐标轴图例 ----------
  let axes(x, y, sx, sy, sz, gdir) = {
    arr((x, y), (x + sx, y), col: red, t: 2pt, scale: 0.5)
    arr((x, y), (x + gdir * sy, y), col: green, t: 2pt, scale: 0.5)
    arr((x, y), (x, y - sz), col: blue, t: 2pt, scale: 0.5)
    circle(x, y, 8, fill: white, stroke: st(red, 1.8pt))
    circle(x, y, 4, fill: white, stroke: st(blue, 1.2pt))
  }
  axes(92, 1004, 62, 74, 70, -1)
  txt(18, 1008, [$x$], size: 16pt, fill: red)
  txt(176, 1008, [$y$], size: 16pt, fill: green)
  txt(56, 924, [$z$], size: 16pt, fill: blue)
  axes(1090, 962, 62, 74, 70, 1)
  txt(1026, 966, [$x$], size: 16pt, fill: red)
  txt(1170, 966, [$y$], size: 16pt, fill: green)
  txt(1122, 880, [$z$], size: 16pt, fill: blue)
})
