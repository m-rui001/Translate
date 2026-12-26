// 图 14.4  风险等级评估树（改编自 RIA TR R15.306，2016）
// 原图 1358×902
#import "_kit.typ": *
#fig(1358, 902, wcm: 14, h => {
  let (P, rect, txt, ln, pl, arr) = (h.P, h.rect, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let lw = st(blk, 1.05pt)
  let line-st = st(blk, 0.85pt)
  let ar(a, b) = arr(a, b, col: blk, t: 0.95pt, scale: 0.4)

  // 表头
  txt(100, 42, "伤害严重程度", size: 8.5pt)
  txt(430, 42, "暴露于危险", size: 8.5pt)
  txt(760, 42, "规避危险", size: 8.5pt)
  txt(1080, 42, "风险等级", size: 8.5pt)
  txt(1272, 22, "最低要求", size: 7.5pt)
  txt(1272, 52, "的缓解措施", size: 7.5pt)

  // 风险等级与缓解措施色块
  let rb(y0, y1, label, col, mt, txtfill: blk, mtsize: 5.8pt) = {
    rect(978, y0, 1182, y1, fill: col, stroke: st(blk, 0.8pt))
    txt(1080, (y0 + y1) / 2, label, size: 9pt, fill: txtfill, weight: "bold")
    rect(1196, y0, 1344, y1, fill: col, stroke: st(blk, 0.8pt))
    txt(1270, (y0 + y1) / 2, mt, size: mtsize, fill: txtfill)
  }
  rb(75, 180, "可忽略", rgb("#58b957"), "所有类别")
  rb(192, 425, "低", rgb("#e2df37"), "所有类别")
  rb(438, 528, "中等", rgb("#f7a128"), "SRP/CS 及以上")
  rb(540, 630, "高", rgb("#e53935"), "SRP/CS 及以上")
  rb(642, 710, "低", rgb("#e2df37"), "所有类别")
  rb(720, 825, "高", rgb("#e53935"), "SRP/CS 及以上")
  rb(835, 892, "极高", rgb("#222222"), "SRP/CS 及以上", txtfill: white)

  // 公共：分支干线和文字
  let stem(cx, cy, label) = {
    ln((200, cy), (232, cy), stroke: line-st)
    txt(22, cy, label, size: 8.5pt, anchor: "west")
  }
  let branch(y0, y1) = {
    ln((232, y0), (270, y1), stroke: line-st)
  }
  let expo(x, y, label) = {
    txt(x, y - 13, label, size: 7.5pt, anchor: "west")
  }
  let to-risk(x, y) = ar((x, y), (974, y))
  let hop(x1, y1, x2, y2) = ln((x1, y1), (x2, y2), stroke: line-st)

  // ============ S1 轻微 ============
  stem(200, 140, "S1 轻微")
  // E0 已阻止 -> 可忽略
  branch(140, 105)
  hop(270, 105, 590, 105)
  ln((590, 105), (940, 105), stroke: line-st)
  expo(300, 105, "E0 已阻止")
  to-risk(940, 118)
  ln((590, 105), (590, 118), stroke: line-st)
  // E1 低 -> A1 可能 / A2 不太可能 / A3 不可能
  branch(140, 160)
  hop(270, 160, 590, 160)
  expo(300, 160, "E1 低")
  hop(590, 160, 620, 160)
  hop(620, 160, 675, 130)
  hop(620, 160, 675, 170)
  hop(620, 160, 675, 210)
  expo(690, 130, "A1 可能")
  expo(690, 170, "A2 不太可能")
  expo(690, 210, "A3 不可能")
  // A1 -> 可忽略
  to-risk(675, 146)
  // A2 / A3 -> 低
  hop(675, 170, 925, 170)
  hop(675, 210, 925, 210)
  ln((925, 170), (925, 210), stroke: line-st)
  to-risk(925, 210)
  // E2 高 -> 低
  branch(140, 290)
  hop(270, 290, 974, 290)
  expo(300, 290, "E2 高")

  // ============ S2 中等 ============
  stem(200, 450, "S2 中等")
  // E0 已阻止 -> 低
  branch(450, 380)
  hop(270, 380, 974, 380)
  expo(300, 380, "E0 已阻止")
  // E1 低 -> 中等
  branch(450, 460)
  hop(270, 460, 974, 460)
  expo(300, 460, "E1 低")
  // E2 高 -> A1 可能 -> 中等；A2/A3 -> 高
  branch(450, 580)
  hop(270, 580, 620, 580)
  expo(300, 580, "E2 高")
  hop(620, 580, 675, 495)
  hop(620, 580, 675, 570)
  hop(620, 580, 675, 610)
  expo(690, 495, "A1 可能")
  expo(690, 570, "A2 不太可能")
  expo(690, 610, "A3 不可能")
  to-risk(675, 505)
  hop(675, 570, 925, 570)
  hop(675, 610, 925, 610)
  ln((925, 570), (925, 610), stroke: line-st)
  to-risk(925, 600)

  // ============ S3 严重 ============
  stem(200, 750, "S3 严重")
  // E0 已阻止 -> 低
  branch(750, 665)
  hop(270, 665, 974, 665)
  expo(300, 665, "E0 已阻止")
  // E1 低 -> 高
  branch(750, 735)
  hop(270, 735, 974, 735)
  expo(300, 735, "E1 低")
  // E2 高 -> A1/A2 -> 高；A3 -> 极高
  branch(750, 840)
  hop(270, 840, 600, 840)
  expo(300, 840, "E2 高")
  hop(600, 840, 650, 765)
  hop(600, 840, 650, 810)
  hop(600, 840, 650, 860)
  expo(665, 765, "A1 可能")
  expo(665, 810, "A2 不太可能")
  expo(665, 860, "A3 不可能")
  to-risk(650, 775)
  to-risk(650, 810)
  to-risk(650, 860)
})
