// ============================================================
// 图 7.4：FOAK 与 NOAK 核电隔夜建造成本瀑布图
// 原图 882×478 px；绿色总成本柱 + 各降本项 + 误差棒
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.67cm, margin: 0pt)
#set text(font: font, size: 7pt)
#let W = 882
#let H = 478

#canvas(length: 16cm / 882, {
  rect(0, 0, W, H, fill: white)
  let base = 301.0
  let red = rgb("#de1222")
  let yel = rgb("#f5b800")
  let dnv = rgb("#304a7c")
  let lgr = rgb("#bfd7b2")
  let grn = rgb("#2e8b57")
  let ebl = rgb("#5b9bd5")

  // 横向参考网格线
  for i in range(0, 11) {
    let y = 14 + i * 28.2
    seg(52, y, 870, y, col: rgb("#b4c4e4"), w: 0.6pt)
  }
  // 纵轴
  seg(52, 12, 52, base, col: rgb("#b4c4e4"), w: 0.8pt)
  rtxt(19, 158, "隔夜建设成本（美元/千瓦）", size: 7.6pt, fill: ink, weight: "bold")

  // 绿色总成本柱（FOAK、Post FOAK、NOAK）
  rect(90, 142, 37, base - 142, fill: grn)
  rect(447, 207, 36, base - 207, fill: grn)
  rect(810, 237, 36, base - 237, fill: grn)

  // 降本项色块（红=技术，黄=交付，深蓝=监管，浅绿=政策）
  let blocks = (
    (161, 37, 141, 163, red),
    (234, 35, 157, 173, yel),
    (298, 38, 175, 187, dnv),
    (383, 32, 191, 205, lgr),
    (521, 37, 205, 215, red),
    (594, 35, 214, 222, yel),
    (658, 38, 220, 228, dnv),
    (741, 29, 232, 237, lgr),
  )
  for (x, w, y0, y1, col) in blocks {
    rect(x, y0, w, y1 - y0, fill: col)
  }

  // 误差棒（SMR 与先进堆）
  let errbar(x, ytop, ybot) = {
    seg(x, ytop, x, ybot, col: ebl, w: 1.2pt)
    seg(x - 7, ytop, x + 7, ytop, col: ebl, w: 1.2pt)
    seg(x - 7, ybot, x + 7, ybot, col: ebl, w: 1.2pt)
  }
  errbar(108, 45, 205)
  errbar(465, 118, 232)
  errbar(828, 158, 261)

  // 底部竖向分隔线
  let seps = (90, 128, 151, 458, 496, 800, 846)
  for x in seps { seg(x, 314, x, 398, col: rgb("#9a9a9a"), w: 0.7pt) }
  // 柱名
  txt(108, 337, "首堆", size: 8pt, fill: ink, weight: "bold")
  txt(108, 351, "反应堆", size: 8pt, fill: ink, weight: "bold")
  txt(465, 337, "后期", size: 8pt, fill: ink, weight: "bold")
  txt(465, 351, "首堆", size: 8pt, fill: ink, weight: "bold")
  txt(465, 365, "反应堆", size: 8pt, fill: ink, weight: "bold")
  txt(830, 337, "成熟批量", size: 8pt, fill: ink, weight: "bold")
  txt(828, 351, "反应堆", size: 8pt, fill: ink, weight: "bold")
  // 降本项标签（斜体）
  txt(178, 336, "设计", size: 6.3pt, fill: ink, style: "italic")
  txt(178, 348, "成熟度", size: 6.3pt, fill: ink, style: "italic")
  txt(252, 336, "有效", size: 6.3pt, fill: ink, style: "italic")
  txt(252, 347, "项目", size: 6.3pt, fill: ink, style: "italic")
  txt(252, 358, "管理", size: 6.3pt, fill: ink, style: "italic")
  txt(318, 336, "监管", size: 6.3pt, fill: ink, style: "italic")
  txt(318, 347, "稳定性与", size: 6.3pt, fill: ink, style: "italic")
  txt(318, 358, "可预测性", size: 6.3pt, fill: ink, style: "italic")
  txt(400, 336, "多机组与", size: 6.3pt, fill: ink, style: "italic")
  txt(400, 348, "系列效应", size: 6.3pt, fill: ink, style: "italic")
  txt(540, 336, "设计", size: 6.3pt, fill: ink, style: "italic")
  txt(540, 348, "优化", size: 6.3pt, fill: ink, style: "italic")
  txt(606, 336, "技术与", size: 6.3pt, fill: ink, style: "italic")
  txt(606, 348, "流程", size: 6.3pt, fill: ink, style: "italic")
  txt(606, 360, "创新", size: 6.3pt, fill: ink, style: "italic")
  txt(682, 336, "重新审视", size: 6.3pt, fill: ink, style: "italic")
  txt(682, 348, "监管", size: 6.3pt, fill: ink, style: "italic")
  txt(682, 360, "相互作用", size: 6.3pt, fill: ink, style: "italic")
  txt(758, 336, "统一协调：", size: 6.3pt, fill: ink, style: "italic")
  txt(758, 348, "许可、规范", size: 6.3pt, fill: ink, style: "italic")
  txt(758, 360, "与标准", size: 6.3pt, fill: ink, style: "italic")
  // 分组说明
  txt(295, 384, "新建核电应有成本", size: 7.6pt, fill: ink, style: "italic")
  txt(669, 384, "新建核电可实现成本", size: 7.6pt, fill: ink, style: "italic")

  // 图例
  rect(251, 420, 10, 10, fill: red)
  txt(267, 426, "技术", size: 7.2pt, fill: ink, anchor: "west")
  rect(251, 440, 10, 10, fill: yel)
  txt(267, 446, "交付", size: 7.2pt, fill: ink, anchor: "west")
  rect(375, 420, 10, 10, fill: dnv)
  txt(391, 426, "监管", size: 7.2pt, fill: ink, anchor: "west")
  rect(375, 440, 10, 10, fill: lgr)
  txt(391, 446, "政策", size: 7.2pt, fill: ink, anchor: "west")
  errbar(497, 421, 447)
  txt(514, 435, "小型堆与先进反应堆", size: 7.2pt, fill: ink, anchor: "west")
})
