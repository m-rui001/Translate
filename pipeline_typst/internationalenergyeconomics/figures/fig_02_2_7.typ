// ============================================================
// 图 2.7：天然气项目融资、运输与销售的风险分担结构示意图
// 原图 880×590 px；分层方框 + 资金/容量/气量流向箭头 + 各类协议
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 10.73cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 880
#let H = 590

#canvas(length: 16cm / 880, {
  rect(0, 0, W, H, fill: white)
  let nv = rgb("#1f3864")
  let lb = rgb("#cfe2f3")
  let gr = rgb("#d9d9d9")
  let rd = rgb("#c00000")

  // ---- 顶部：项目结构 ----
  txt(492, 26, "项目结构安排", size: 11pt, fill: nv, weight: "bold")
  seg(236, 68, 760, 68, col: nv, w: 1.3pt)
  seg(236, 68, 236, 79, col: nv, w: 1.3pt)
  seg(760, 68, 760, 79, col: nv, w: 1.3pt)
  seg(498, 68, 498, 45, col: nv, w: 1.3pt)

  // ---- 右侧协议括号 ----
  let rbracket(y0, y1) = {
    seg(783, y0, 796, y0, col: nv, w: 1.3pt)
    seg(796, y0, 796, y1, col: nv, w: 1.3pt)
    seg(796, y1, 783, y1, col: nv, w: 1.3pt)
  }
  rbracket(87, 250)
  rbracket(262, 385)
  rbracket(398, 483)
  rtxt(825, 168, "财务", size: 9pt, fill: nv, weight: "bold")
  rtxt(850, 168, "协议", size: 9pt, fill: nv, weight: "bold")
  rtxt(825, 323, "天然气运输", size: 9pt, fill: nv, weight: "bold")
  rtxt(850, 323, "协议", size: 9pt, fill: nv, weight: "bold")
  rtxt(825, 441, "天然气销售", size: 9pt, fill: nv, weight: "bold")
  rtxt(850, 441, "协议", size: 9pt, fill: nv, weight: "bold")

  // ---- 左侧风险分类括号 ----
  seg(78, 170, 66, 170, col: nv, w: 1.3pt)
  seg(66, 170, 66, 455, col: nv, w: 1.3pt)
  seg(66, 455, 78, 455, col: nv, w: 1.3pt)
  seg(66, 312, 82, 312, col: nv, w: 1.3pt)
  rtxt(26, 312, "风险与风险缓释", size: 9.5pt, fill: nv, weight: "bold")

  // ---- 左列彩色风险框 ----
  rect(94, 87, 106, 71, fill: rd)
  txt(147, 112, "前期", size: 9pt, fill: white, weight: "bold")
  txt(147, 134, "投资", size: 9pt, fill: white, weight: "bold")
  rect(94, 166, 106, 58, fill: gr)
  txt(147, 181, "投资", size: 8.5pt, fill: nv, weight: "bold")
  txt(147, 194, "风险：", size: 8.5pt, fill: nv, weight: "bold")
  txt(147, 207, "债务/股权", size: 8pt, fill: nv, weight: "bold")
  txt(147, 219, "比率", size: 8pt, fill: nv, weight: "bold")
  rect(94, 277, 106, 65, fill: gr)
  txt(147, 293, "容量", size: 8.5pt, fill: nv, weight: "bold")
  txt(147, 306, "风险：", size: 8.5pt, fill: nv, weight: "bold")
  txt(147, 320, "照付不议", size: 8pt, fill: nv, weight: "bold")
  txt(147, 332, "条款", size: 8pt, fill: nv, weight: "bold")
  rect(94, 388, 106, 67, fill: gr)
  txt(147, 404, "数量风险：", size: 8.5pt, fill: nv, weight: "bold")
  txt(147, 418, "照付不议", size: 8pt, fill: nv, weight: "bold")
  txt(147, 431, "条款", size: 8pt, fill: nv, weight: "bold")

  // ---- 主流程各层 ----
  // 第 1 层：项目融资与股本
  rect(225, 87, 556, 71, fill: nv)
  seg(549, 87, 549, 158, col: white, w: 0.8pt)
  txt(386, 108, "外部项目融资", size: 10pt, fill: white, weight: "bold")
  txt(386, 133, "（银行、投资基金、贷款机构）", size: 8.5pt, fill: white)
  txt(665, 108, "股权", size: 10pt, fill: white, weight: "bold")
  txt(665, 133, "（项目开发商）", size: 8.5pt, fill: white)

  // 第 2 层：资金流
  rect(225, 166, 556, 38, fill: lb)
  txt(367, 186, "贷款", size: 7.5pt, fill: nv)
  arrow(399, 173, 399, 199, col: nv, w: 1pt, markscale: 0.32)
  arrow(455, 199, 455, 173, col: nv, w: 1pt, markscale: 0.32)
  txt(486, 186, "利息", size: 7.5pt, fill: nv)
  txt(602, 186, "投资", size: 7.5pt, fill: nv)
  arrow(667, 173, 667, 199, col: nv, w: 1pt, markscale: 0.32)
  arrow(719, 199, 719, 173, col: nv, w: 1pt, markscale: 0.32)
  txt(745, 186, "收入", size: 7.5pt, fill: nv)

  // 第 3 层：管网运营商
  rect(225, 215, 556, 55, fill: nv)
  txt(503, 233, "天然气输送系统", size: 10pt, fill: white, weight: "bold")
  txt(503, 254, "运营商", size: 10pt, fill: white, weight: "bold")

  // 第 4 层：容量与费率
  rect(225, 277, 556, 41, fill: lb)
  txt(435, 298, "容量", size: 7.5pt, fill: nv)
  arrow(494, 283, 494, 312, col: nv, w: 1pt, markscale: 0.32)
  arrow(522, 312, 522, 283, col: nv, w: 1pt, markscale: 0.32)
  txt(552, 298, "费率", size: 7.5pt, fill: nv)

  // 第 5 层：托运商
  rect(225, 327, 556, 38, fill: nv)
  txt(503, 347, "托运方", size: 10pt, fill: white, weight: "bold")

  // 第 6 层：售气与价格
  rect(225, 373, 556, 37, fill: lb)
  txt(442, 392, "商品气", size: 7.5pt, fill: nv)
  arrow(490, 379, 490, 407, col: nv, w: 1pt, markscale: 0.32)
  arrow(518, 407, 518, 379, col: nv, w: 1pt, markscale: 0.32)
  txt(548, 392, "价格", size: 7.5pt, fill: nv)

  // 第 7 层：买方
  rect(225, 423, 556, 56, fill: nv)
  txt(503, 452, "买方", size: 10pt, fill: white, weight: "bold")

  // ---- 底部：潜在市场风险 ----
  seg(236, 508, 762, 508, col: nv, w: 1.3pt)
  seg(236, 508, 236, 497, col: nv, w: 1.3pt)
  seg(762, 508, 762, 497, col: nv, w: 1.3pt)
  seg(500, 508, 500, 528, col: nv, w: 1.3pt)
  txt(500, 547, "基础市场风险", size: 10pt, fill: nv, weight: "bold")
})
