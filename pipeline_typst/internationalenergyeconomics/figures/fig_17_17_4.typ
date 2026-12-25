// ============================================================
// 图 17.4：能源项目全生命周期现金流与融资方式示意
// 原图 870×449 px
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.26cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 870
#let H = 449

#canvas(length: 16cm / 870, {
  rect(0, 0, W, H, fill: white)
  let bl = rgb("#2e4a7d")
  let grn = rgb("#2e8b57")
  let red = rgb("#d02020")
  let org = rgb("#e46c0a")
  // 左侧纵向渐变箭头（现金流）
  let grad = ("#2e8b57", "#4a8b4c", "#668c41", "#828d36", "#9e8e2b", "#ba8f20", "#d69015", "#e08a17", "#e47b1a", "#e46c1e", "#db5a20", "#c00000")
  for i in range(0, 12) {
    rect(84, 36 + i * 31, 16, 32, fill: rgb(grad.at(i)))
  }
  arrow(92, 35, 92, 5, col: grn, w: 1.2pt, markscale: 0.5)
  arrow(92, 410, 92, 436, col: red, w: 1.2pt, markscale: 0.5)
  txt(16, 52, "现金流", size: 9pt, fill: grn, style: "italic")
  // 时间横轴
  draw.line((76, -328), (856, -328), (856, -324), (870, -332), (856, -340), (856, -336), (76, -336), close: true, fill: rgb("#5b7aa8"), stroke: none)
  txt(843, 318, "时间", size: 9pt, fill: bl, style: "italic")

  // 生命周期阶段框
  let phase(x0, x1, label) = {
    rect(x0, 330, x1 - x0, 20, fill: white, stroke: (paint: bl, thickness: 0.8pt))
    txt((x0 + x1) / 2, 340, label, size: 7pt, fill: bl, weight: "bold")
    seg(x0, 352, x1, 352, col: bl, w: 0.7pt, dash: "dashed")
  }
  phase(90, 292, "勘探与评价")
  phase(292, 694, "开发与生产")
  phase(694, 850, "退役")

  // 累计现金流：红色虚线（前期为负）
  let redpts = ((92, 336), (120, 350), (160, 372), (210, 386), (255, 390), (285, 375), (310, 350), (335, 328))
  pline(redpts.map(p => (p.at(0), p.at(1))), col: red, w: 1.8pt, dash: "dashed")
  txt(150, 415, "累计现金流", size: 9pt, fill: red, style: "italic")

  // 累计现金流：绿色虚线（开发期上升后缓慢下降）
  let grnpts = ((300, 330), (340, 315), (380, 290), (430, 255), (480, 215), (520, 150), (550, 70), (580, 40), (610, 45), (660, 70), (720, 95), (780, 105), (850, 110))
  pline(grnpts, col: grn, w: 1.8pt, dash: "dotted")
  txt(690, 45, "累计现金流", size: 9pt, fill: grn, style: "italic")

  // 椭圆：Private Equity / IPO（橙）
  ellipse(183, 238, 82, 45, fill: rgb("#f4c2b0").transparentize(35%))
  txt(183, 232, "私募股权", size: 8pt, fill: ink)
  txt(183, 250, "IPO", size: 8pt, fill: ink)
  // 蓝色椭圆：Organic Funding / Infrastructure Funds
  ellipse(322, 150, 38, 62, fill: rgb("#b4c7e7").transparentize(20%))
  rtxt(322, 150, "内部资金", size: 7.2pt, fill: ink, angle: 55deg)
  ellipse(388, 175, 29, 55, fill: rgb("#b4c7e7").transparentize(20%))
  rtxt(388, 175, "基础设施基金", size: 7.2pt, fill: ink, angle: 70deg)
  // 倾斜蓝色条：Acquisitions and divestments
  let barpts = ((432, 120), (452, 124), (457, 262), (437, 258))
  let bc = barpts.map(p => (p.at(0), -p.at(1)))
  draw.line(..bc, close: true, fill: rgb("#b4c7e7"), stroke: (paint: rgb("#8faadc"), thickness: 0.8pt))
  rtxt(447, 190, "并购与剥离", size: 7pt, fill: bl, angle: 80deg, weight: "bold")
  // 大橙色椭圆：债务类融资
  ellipse(600, 210, 95, 82, fill: rgb("#f4c2b0").transparentize(35%))
  let dst = ("债券", "基于储量的贷款", "公共融资", "夹层")
  for (i, s) in dst.enumerate() { txt(600, 158 + i * 28, s, size: 7.8pt, fill: org) }
  // 绿色文字与箭头
  txt(360, 58, "现金流", size: 7.2pt, fill: grn, style: "italic")
  txt(360, 70, "来自运营与", size: 7.2pt, fill: grn, style: "italic")
  txt(360, 82, "剥离", size: 7.2pt, fill: grn, style: "italic")
  arrow(430, 88, 350, 100, col: grn, w: 0.9pt, markscale: 0.32)
  rtxt(305, 255, "经营现金流", size: 7pt, fill: grn, style: "italic", angle: 65deg)
  arrow(348, 262, 380, 222, col: grn, w: 0.9pt, markscale: 0.32)
  arrow(372, 212, 432, 202, col: org, w: 0.9pt, markscale: 0.32)
  arrow(432, 226, 372, 242, col: org, w: 0.9pt, markscale: 0.32)
  arrow(360, 118, 428, 160, col: org, w: 0.9pt, markscale: 0.32)
  arrow(428, 172, 360, 140, col: org, w: 0.9pt, markscale: 0.32)
})
