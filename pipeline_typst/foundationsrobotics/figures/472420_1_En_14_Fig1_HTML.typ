// 图 14.1  机器安全标准金字塔（ISO 对应版本，改编自 Villani 等，2018）
// 原图 1181×853
#import "_kit.typ": *
#fig(1181, 853, wcm: 13, h => {
  let (P, rect, txt, ln, pl, arr) = (h.P, h.rect, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let blue = rgb("#2a3fa8")
  // 三层金字塔（A / B / C）
  // 顶层：红色
  pl(((620, 8), (455, 240), (785, 240)), fill: rgb("#e07b7b"), stroke: st(blk, 1.4pt), close: true)
  // 中层：黄色
  pl(((455, 240), (300, 500), (940, 500), (785, 240)), fill: rgb("#f2e08a"), stroke: st(blk, 1.4pt), close: true)
  // 底层：绿色
  pl(((300, 500), (150, 760), (1090, 760), (940, 500)), fill: rgb("#9fd6a6"), stroke: st(blk, 1.4pt), close: true)
  // 层内类型标签
  txt(620, 110, "类型 A", size: 24pt, weight: "bold")
  txt(620, 310, "类型 B", size: 24pt, weight: "bold")
  txt(760, 420, "类型 B", size: 24pt, weight: "bold")
  txt(640, 560, "类型 C", size: 24pt, weight: "bold")
  txt(760, 648, "类型 C", size: 24pt, weight: "bold")
  // 说明文字（旋转竖排）
  let vtext(x, y, s) = {
    txt(x, y, s, size: 16pt, angle: -90deg, anchor: "center")
  }
  vtext(78, 300, "基本安全")
  txt(110, 336, "标准", size: 16pt)
  vtext(160, 470, "generic safety")
  txt(190, 512, "标准", size: 16pt)
  vtext(280, 660, "machine safety")
  txt(315, 706, "标准", size: 16pt)
  // ISO 12100 框
  rect(520, 198, 700, 248, fill: white, stroke: st(blk, 1.4pt))
  txt(610, 223, "ISO 12100", size: 19pt)
  txt(610, 272, "基本安全", size: 17pt)
  // Type B 标准框
  rect(160, 528, 395, 575, fill: white, stroke: st(blk, 1.4pt))
  txt(277, 551, "ISO 13849-1", size: 17pt)
  txt(277, 598, "IEC 62061", size: 17pt)
  rect(560, 528, 760, 575, fill: white, stroke: st(blk, 1.4pt))
  txt(660, 551, "ISO 13857", size: 17pt)
  txt(660, 598, "IEC 62061", size: 17pt)
  rect(760, 528, 940, 575, fill: white, stroke: st(blk, 1.4pt))
  txt(850, 551, "ISO 13850", size: 17pt)
  txt(850, 598, "ISO 13851", size: 17pt)
  // Type C 标准框
  let cbox(x0, y0, x1, y1, s) = {
    rect(x0, y0, x1, y1, fill: white, stroke: st(blk, 1.4pt))
    txt((x0 + x1) / 2, (y0 + y1) / 2, s, size: 15pt)
  }
  cbox(10, 600, 215, 645, "ANSI/ITSDF B56.5")
  cbox(10, 730, 230, 778, "CAN/CSA-Z434-14")
  cbox(240, 730, 480, 778, "ANSI/RIA R15.06")
  cbox(240, 795, 480, 843, "ANSI/RIA R15.08")
  cbox(820, 600, 1030, 645, "ISO 10218-1/-2")
  cbox(820, 730, 1030, 778, "ISO/TS 15066")
  cbox(500, 795, 740, 843, "ISO 3691-4")
  // 蓝色标签（左侧）
  let blabel(x, y, rows) = {
    for (i, r) in rows.enumerate() {
      txt(x, y + i * 28, r, size: 19pt, fill: blue, anchor: "west")
    }
  }
  blabel(0, 536, ("类型 B", "generic", "safety", "标准"))
  blabel(0, 704, ("类型 C", "machine", "safety", "标准", "(product)"))
})
