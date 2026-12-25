// 图 14.6  协作操作中的疼痛/伤害阈值（改编自 ISO/TS 15066）
// 原图 1358×721
#import "_kit.typ": *
#fig(1358, 721, wcm: 14, h => {
  let (P, rect, txt, ln, pl) = (h.P, h.rect, h.txt, h.ln, h.pl)
  let blk = rgb("#111111")
  let gray = rgb("#a6a6a6")
  let g = st(gray, 4pt)
  // 顶部标题
  txt(575, 22, "阈值", size: 30pt, weight: "bold")
  // 色块
  rect(0, 338, 325, 598, fill: rgb("#9ccf9f"), stroke: none)
  rect(325, 338, 1110, 598, fill: rgb("#f09a9a"), stroke: none)
  // 阈值折线
  let leader(x, y_bottom, x_top, y_top, x_text, y_text, label) = {
    ln((x, y_bottom), (x, y_top), stroke: g)
    ln((x, y_top), (x_top, y_text), stroke: g)
    txt(x_text + 18, y_text, label, size: 27pt, anchor: "west")
  }
  leader(112, 540, 220, 74, 218, 74, "touch sensation")
  leader(325, 520, 432, 124, 430, 124, "pain sensation (onset)")
  leader(540, 500, 650, 178, 648, 178, "minor injury")
  leader(760, 480, 862, 232, 860, 232, "reversible injury")
  leader(972, 472, 1078, 284, 1076, 284, "irreversible injury")
  // 区间文字
  txt(160, 570, "协作", size: 27pt)
  txt(715, 570, "不允许协作操作", size: 27pt)
  // 底部大箭头
  pl(((0, 608), (1134, 608), (1134, 574), (1248, 632), (1134, 690), (1134, 656), (0, 656)),
    fill: rgb("#d2d2d2"), stroke: st(rgb("#9a9a9a"), 4pt), close: true)
  txt(530, 634, "施加力或能量", size: 27pt, weight: "bold")
})
