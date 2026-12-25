// 图 14.3  风险评估程序（改编自 ISO 12100）以及后续的整合、验证与持续监控
// 原图 1364×1665
#import "_kit.typ": *
#fig(1364, 1665, wcm: 13, h => {
  let (P, rect, txt, ln, pl, arr) = (h.P, h.rect, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let lw = st(blk, 2.6pt)
  let box(x0, y0, x1, y1, rows, size: 22pt) = {
    rect(x0, y0, x1, y1, fill: white, stroke: lw)
    for (i, r) in rows.enumerate() {
      txt((x0 + x1) / 2, (y0 + y1) / 2 + (i - (rows.len() - 1) / 2) * 30, r, size: size)
    }
  }
  let diamond(cx, cy, hw, hh, rows, size: 22pt) = {
    pl(((cx, cy - hh), (cx + hw, cy), (cx, cy + hh), (cx - hw, cy)), fill: white, stroke: lw, close: true)
    for (i, r) in rows.enumerate() {
      txt(cx, cy + (i - (rows.len() - 1) / 2) * 30, r, size: size)
    }
  }
  let a(a, b) = arr(a, b, col: blk, t: 2.4pt, scale: 0.6)
  // 红色虚线框：风险评估
  let red-d = st(rgb("#e02020"), 4pt, dash: "dashed")
  ln((2, 45), (908, 45), stroke: red-d)
  ln((2, 45), (2, 1004), stroke: red-d)
  ln((2, 1004), (908, 1004), stroke: red-d)
  ln((908, 45), (908, 1004), stroke: red-d)
  txt(454, 18, "RISK ASSESSMENT", size: 28pt, fill: rgb("#d02020"))
  // 蓝色虚线框：风险分析
  let blue-d = st(rgb("#7a86c8"), 4pt, dash: "dashed")
  ln((80, 160), (735, 160), stroke: blue-d)
  ln((80, 160), (80, 560), stroke: blue-d)
  ln((80, 560), (735, 560), stroke: blue-d)
  ln((735, 160), (735, 560), stroke: blue-d)
  // 风险分析标题（旋转竖排）
  for (i, ch) in ("RISK ANALYSIS").clusters().enumerate() {
    txt(55, 290 + i * 33, ch, size: 25pt, fill: rgb("#2a40a8"), weight: "bold")
  }
  // 节点框
  box(115, 193, 692, 268, ("Determination of the limits of the machinery",), size: 21pt)
  box(245, 335, 565, 400, ("Hazard identification",), size: 21pt)
  box(280, 472, 530, 518, ("Risk estimation",), size: 21pt)
  box(115, 592, 692, 655, ("Risk evaluation and adequate risk reduction",), size: 21pt)
  diamond(405, 775, 285, 82, ("Has the risk level been", "adequately reduced?"), size: 22pt)
  box(228, 1032, 585, 1098, ("Integration and validation",), size: 21pt)
  diamond(405, 1285, 265, 82, ("Validated?", "(safety e-stops, etc.)"), size: 22pt)
  box(322, 1408, 498, 1462, ("Operation",), size: 21pt)
  diamond(1060, 1400, 345, 105, ("Operates as expected?", "(close calls, incident reports,", "operators' feedback)"), size: 21pt)
  // 主流程箭头
  a((405, 112), (405, 193))
  a((405, 268), (405, 335))
  a((405, 400), (405, 472))
  a((405, 518), (405, 592))
  a((405, 655), (405, 693))
  a((405, 857), (405, 1032))
  a((405, 1098), (405, 1203))
  a((405, 1367), (405, 1408))
  // 回环：未充分降低 / 未验证 -> 返回顶部
  ln((405, 857), (855, 857), stroke: lw)
  ln((855, 857), (855, 112), stroke: lw)
  ln((855, 112), (405, 112), stroke: lw)
  ln((405, 1367), (855, 1367), stroke: lw)
  ln((855, 1367), (855, 112), stroke: lw)
  // 运行 -> 是否按预期运行
  a((498, 1435), (715, 1435))
  // 运行状态反馈回环
  ln((1060, 1505), (1060, 1600), stroke: lw)
  ln((1060, 1600), (405, 1600), stroke: lw)
  ln((405, 1600), (405, 1462), stroke: lw)
  a((405, 1480), (405, 1462))
  // 未按预期运行 -> 返回顶部
  ln((1060, 1295), (1080, 1295), stroke: lw)
  ln((1080, 1295), (1080, 112), stroke: lw)
  ln((1080, 112), (855, 112), stroke: lw)
  // 标签
  txt(360, 978, "是", size: 24pt)
  txt(660, 922, "否", size: 24pt)
  txt(690, 1262, "否", size: 24pt)
  txt(1100, 1280, "否", size: 24pt)
  txt(650, 1478, "连续", size: 22pt)
  txt(650, 1512, "监测", size: 22pt)
  txt(930, 1575, "是", size: 24pt)
})
