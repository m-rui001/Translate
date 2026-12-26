// 图 14.3  风险评估程序（改编自 ISO 12100）以及后续的整合、验证与持续监控
// 原图 1364×1665
#import "_kit.typ": *
#fig(1364, 1665, wcm: 13, h => {
  let (P, rect, txt, ln, pl, arr) = (h.P, h.rect, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let lw = st(blk, 1.4pt)
  let red-d = st(rgb("#e02020"), 1.5pt, dash: "dashed")
  let blue-d = st(rgb("#7a86c8"), 1.4pt, dash: "dashed")

  // 流程框与判定菱形
  let box(x0, y0, x1, y1, body, size: 9.5pt) = {
    rect(x0, y0, x1, y1, fill: white, stroke: lw)
    txt((x0 + x1) / 2, (y0 + y1) / 2, body, size: size)
  }
  let diamond(cx, cy, hw, hh, top, bottom, size: 9.5pt, bottom-size: 8.5pt) = {
    pl(((cx, cy - hh), (cx + hw, cy), (cx, cy + hh), (cx - hw, cy)), fill: white, stroke: lw, close: true)
    txt(cx, cy - (if bottom == none { 0 } else { 10 }), top, size: size)
    if bottom != none { txt(cx, cy + 17, bottom, size: bottom-size) }
  }
  let arrow(a, b) = arr(a, b, col: blk, t: 1.1pt, scale: 0.45)

  // 红色虚线：风险评估范围
  rect(50, 120, 900, 1035, stroke: red-d)
  txt(475, 66, "风险评估", size: 11pt, fill: rgb("#c02020"), weight: "bold")

  // 蓝色虚线：风险分析范围
  rect(115, 172, 740, 565, stroke: blue-d)
  txt(82, 368, "风险分析", size: 9.5pt, fill: rgb("#3b4fa8"), angle: 90deg)

  // 主流程
  box(150, 190, 710, 270, "确定机器限制")
  arrow((430, 270), (430, 322))
  box(270, 325, 590, 400, "危险识别")
  arrow((430, 400), (430, 447))
  box(285, 450, 575, 522, "风险估计")
  arrow((430, 522), (430, 603))
  box(140, 606, 720, 684, "风险评价与充分的风险减缓")
  arrow((430, 684), (430, 722))

  diamond(430, 832, 290, 108, "风险等级是否", "已充分降低？")
  arrow((430, 940), (430, 1082))
  txt(455, 992, "是", size: 9pt, anchor: "west")

  box(165, 1085, 695, 1162, "集成与验证")
  arrow((430, 1162), (430, 1218))

  diamond(430, 1332, 290, 112, "是否已验证？", "（安全急停等）")
  arrow((430, 1444), (430, 1472))
  txt(455, 1458, "是", size: 9pt, anchor: "west")

  box(320, 1462, 540, 1534, "运行")
  arrow((540, 1498), (798, 1496))
  txt(690, 1468, "持续监测", size: 8.5pt)

  // 运行后判定
  diamond(1080, 1496, 280, 132, "", none)
  txt(1080, 1408, "是否按预期", size: 8.5pt)
  txt(1080, 1446, "运行？", size: 8.5pt)
  txt(1080, 1486, "（险兆、事故报告、", size: 7pt)
  txt(1080, 1520, "操作员反馈）", size: 7pt)

  // 三个“否”回路汇入顶部主干，再返回“确定机器限制”
  ln((430, 975), (870, 975), stroke: st(blk, 1.1pt))
  txt(650, 954, "否", size: 9pt)
  ln((720, 1332), (870, 1332), stroke: st(blk, 1.1pt))
  txt(770, 1311, "否", size: 9pt)
  ln((1080, 1364), (1080, 100), stroke: st(blk, 1.1pt))
  txt(1104, 1338, "否", size: 9pt, anchor: "west")
  ln((870, 1332), (870, 100), stroke: st(blk, 1.1pt))
  ln((430, 100), (1080, 100), stroke: st(blk, 1.1pt))
  arrow((430, 100), (430, 190))

  // 运行正常：回到“运行”
  ln((1080, 1628), (1080, 1644), stroke: st(blk, 1.1pt))
  ln((430, 1644), (1080, 1644), stroke: st(blk, 1.1pt))
  arr((430, 1644), (430, 1534), col: blk, t: 1.1pt, scale: 0.45)
  txt(880, 1620, "是", size: 9pt)
})
