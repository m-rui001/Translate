// =====================================================================
// 图 1.10 —— 从社会技术环境到可持续系统的设计框架与四类不确定性
// 原图：pipeline_typst/uncertaintyengineering/figures/fig01-10.png（937×520 px）
// 画面：左侧输入 g_s 进入优化框 min F(x) s.t. g(x)≤0，输出 x 进入嵌套的
// 系统 S1/部件 S2/材料 S3；右侧由 F 导出 F1 努力、F2 可用性、F3 可接受性，
// 并指向“可持续系统”；底部 F=Σ w_i F_i，F1 下接四类不确定性方框：
// 规范、模型、结构、数据不确定性。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 937
#set page(width: 14cm, height: 520 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 水平细箭头（带实心三角）
#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.0pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 10 * ux + 4.5 * uy, y1 - 10 * uy - 4.5 * ux),
            P(x1 - 10 * ux - 4.5 * uy, y1 - 10 * uy + 4.5 * ux),
            close: true, fill: ink, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(937, 520), fill: white, stroke: none)

  // 社会技术环境
  draw.content(P(105, 48), text(size: 10pt)[社会技术], anchor: "center")
  draw.content(P(105, 78), text(size: 10pt)[环境], anchor: "center")
  arr(290, 32, 205, 32)
  draw.content(P(310, 32), text(size: 11pt, style: "italic")[$g_s$], anchor: "center")

  // 优化框
  draw.rect(P(300, 115), P(490, 210), stroke: 1.1pt + ink)
  draw.content(P(395, 145), text(size: 10pt)[$op("min") F(x)$], anchor: "center")
  draw.content(P(395, 180), text(size: 10pt)[s.t. $g(x) <= 0$], anchor: "center")
  arr(495, 145, 555, 145)
  draw.content(P(520, 122), text(size: 11pt, style: "italic")[$x$], anchor: "center")

  // 嵌套系统框 S1 > S2 > S3
  draw.rect(P(560, 70), P(705, 235), stroke: 1.1pt + ink)
  draw.rect(P(585, 100), P(680, 205), stroke: 1.0pt + ink)
  draw.rect(P(610, 128), P(655, 180), stroke: 0.9pt + ink)
  draw.content(P(695, 92), text(size: 10pt)[系统 $S_1$], anchor: "center")
  draw.content(P(617, 120), text(size: 10pt)[部件 $S_2$], anchor: "center")
  draw.content(P(632, 196), text(size: 10pt)[材料 $S_3$], anchor: "center")
  // 剪刀图标（在 S3 外）
  draw.line(P(686, 150), P(706, 168), stroke: 1.0pt + ink)
  draw.line(P(686, 168), P(706, 150), stroke: 1.0pt + ink)
  draw.circle(P(681, 176), radius: 6 * u, stroke: 0.9pt + ink)
  draw.circle(P(681, 142), radius: 6 * u, stroke: 0.9pt + ink)

  // g, F 反馈箭头（上方向右）
  arr(400, 90, 560, 90)
  draw.content(P(430, 75), text(size: 10pt)[$g, F$], anchor: "center")

  // F1/F2/F3 框
  draw.rect(P(720, 70), P(800, 235), stroke: 1.1pt + ink)
  draw.content(P(760, 100), text(size: 10pt)[努力], anchor: "center")
  draw.content(P(760, 132), text(size: 10pt)[可用性], anchor: "center")
  draw.content(P(760, 168), text(size: 10pt)[可接受性], anchor: "center")
  draw.content(P(760, 205), text(size: 10pt)[$F_1$], anchor: "center")
  // 可持续系统
  draw.line(P(830, 118), P(890, 90), P(890, 175), P(830, 118), stroke: 1.1pt + ink)
  draw.content(P(870, 245), text(size: 10pt)[可持续系统], anchor: "center")
  arr(800, 160, 850, 130)
  arr(340, 208, 340, 280)

  // 公式 F = Σ w_i F_i
  draw.content(P(340, 325), text(size: 11pt)[$F = sum_i w_i F_i$。], anchor: "center")

  // 四类不确定性方框
  let boxes = (
    (30, 375, 250, "不确定性", "规范", ()),
    (270, 375, 480, "模型不确定性", "在基于模型的", ("设计、生产与运行",)),
    (500, 375, 690, "结构不确定性", "源于未探索的", ("设计空间",)),
    (710, 375, 915, "数据", "不确定性", ("关联的测量",)),
  )
  draw.line(P(340, 345), P(340, 360), stroke: 1.0pt + ink)
  draw.line(P(130, 360), P(820, 360), stroke: 1.0pt + ink)
  for b in boxes {
    let (x0, y0, x1, fill, l1, l2) = b
    draw.rect(P(x0, y0), P(x1, y0 + 110), stroke: 1.0pt + ink)
    draw.line(P((x0 + x1) / 2, 360), P((x0 + x1) / 2, y0), stroke: 1.0pt + ink)
    draw.content(P((x0 + x1) / 2, y0 + 35), text(size: 9pt)[#fill], anchor: "center")
    if l2.len() == 0 {
      draw.content(P((x0 + x1) / 2, y0 + 70), text(size: 9pt)[#l1], anchor: "center")
    } else {
      draw.content(P((x0 + x1) / 2, y0 + 62), text(size: 9pt)[#l1], anchor: "center")
      for (i, s) in l2.enumerate() {
        draw.content(P((x0 + x1) / 2, y0 + 86 + i * 18), text(size: 9pt)[#s], anchor: "center")
      }
    }
  }
})
