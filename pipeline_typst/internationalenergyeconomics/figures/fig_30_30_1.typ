// =====================================================================
// 图 30.1 —— 电力系统数字化的概念框架（Definition / Impact / Wider issues）
// 原图：fig_30_30_1.png（881×595 px）
// 三层结构：Definition（定义与收益）、Impact（业务如常 vs 转型变革）、
// Wider issues（网络安全、隐私、人力、能耗等更广泛议题）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 881
#let H0 = 595
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-dash = rgb("#7F7F7F")
#let c-box = rgb("#B4C6E7")
#let c-call = rgb("#F2F2F2")

// 虚线圆角框
#let dash-box(x0, y0, x1, y1, r: 0.14) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: none, radius: r,
    stroke: (paint: c-dash, thickness: 2pt, dash: "dashed"))
}

// 向下实心三角形
#let tri-down(cx, top, w, hgt) = {
  draw.line(P(cx - w / 2, top), P(cx + w / 2, top), P(cx, top + hgt), close: true, fill: rgb("#2E4A7D"), stroke: none)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 第一层：Definition ============
  txt(15, 32, "定义", size: 10pt, anchor: "west", weight: "bold")
  dash-box(135, 12, 765, 158)

  txt(245, 38, "更易获取的数据", size: 8.5pt)
  txt(455, 38, "更优决策", size: 8.5pt)
  txt(620, 38, "自动化", size: 8.5pt)
  tri-down(445, 62, 74, 30)

  txt(285, 100, "效率提升", size: 8.5pt)
  txt(540, 100, "深度脱碳潜力", size: 8.5pt)
  txt(690, 100, "释放新的", size: 8.5pt)
  txt(690, 117, "价值来源", size: 8.5pt)
  tri-down(290, 126, 74, 28)
  tri-down(585, 126, 74, 28)

  // 右侧说明框
  draw.rect(P(782, 42), P(875, 155), fill: c-call, stroke: none)
  draw.line(P(782, 82), P(770, 92), P(782, 102), close: true, fill: c-call, stroke: none)
  txt(828, 75, "什么是", size: 9pt)
  txt(828, 93, "数字化？", size: 9pt)
  txt(828, 128, "（第2节）", size: 9pt)

  // 分隔线
  draw.line(P(5, 186), P(878, 186), stroke: (paint: luma(60), thickness: 1pt))

  // ============ 第二层：Impact ============
  txt(15, 210, "影响", size: 10pt, anchor: "west", weight: "bold")

  // 左框：Business-as-usual
  dash-box(152, 212, 430, 382)
  draw.rect(P(228, 280), P(356, 332), fill: c-box, stroke: none)
  txt(292, 298, "业务", size: 11pt)
  txt(292, 318, "常规", size: 11pt)
  txt(190, 292, "减少", size: 7.5pt)
  txt(190, 308, "运维成本", size: 7.5pt)
  txt(292, 238, "非计划", size: 7.5pt)
  txt(292, 254, "停运", size: 7.5pt)
  txt(386, 292, "扩展", size: 7.5pt)
  txt(386, 308, "寿命", size: 7.5pt)
  txt(292, 352, "电厂", size: 7.5pt)
  txt(292, 368, "效率", size: 7.5pt)

  // 右框：Transformational change
  dash-box(468, 212, 782, 382)
  draw.rect(P(525, 280), P(655, 332), fill: c-box, stroke: none)
  txt(590, 298, "变革性", size: 11pt)
  txt(590, 318, "变化", size: 11pt)
  txt(525, 238, "整合", size: 7.5pt)
  txt(525, 254, "可变可再生能源", size: 7.5pt)
  txt(712, 238, "智能需求", size: 7.5pt)
  txt(712, 254, "响应", size: 7.5pt)
  txt(507, 342, "智能", size: 7.5pt)
  txt(507, 358, "充电", size: 7.5pt)
  txt(507, 374, "电动汽车", size: 7.5pt)
  txt(716, 342, "直接关系", size: 7.5pt)
  txt(716, 358, "与客户", size: 7.5pt)

  // 灰色说明框（带顶部小三角指向）
  draw.rect(P(172, 398), P(420, 462), fill: c-call, stroke: none)
  draw.line(P(206, 398), P(214, 388), P(222, 398), close: true, fill: c-call, stroke: none)
  txt(296, 421, "更高效的能源供应", size: 9pt)
  txt(296, 446, "（第3节）", size: 9pt)

  draw.rect(P(510, 398), P(752, 462), fill: c-call, stroke: none)
  draw.line(P(548, 398), P(556, 388), P(564, 398), close: true, fill: c-call, stroke: none)
  txt(631, 416, "以客户为中心的综合能源", size: 9pt)
  txt(631, 434, "系统", size: 9pt)
  txt(631, 452, "（第4节）", size: 9pt)

  // 分隔线
  draw.line(P(5, 480), P(878, 480), stroke: (paint: luma(60), thickness: 1pt))

  // ============ 第三层：Wider issues ============
  txt(15, 508, "更广泛的问题", size: 10pt, anchor: "west", weight: "bold")
  dash-box(182, 490, 782, 586)

  txt(280, 520, "网络安全", size: 8.5pt)
  txt(400, 552, "隐私与数据", size: 8.5pt)
  txt(400, 569, "所有权", size: 8.5pt)
  txt(545, 535, "劳动力的", size: 8.5pt)
  txt(545, 552, "变化", size: 8.5pt)
  txt(685, 552, "能源利用带来的", size: 8.5pt)
  txt(685, 569, "数字化", size: 8.5pt)

  // 右侧说明框
  draw.rect(P(785, 495), P(874, 586), fill: c-call, stroke: none)
  draw.line(P(785, 528), P(773, 538), P(785, 548), close: true, fill: c-call, stroke: none)
  txt(830, 530, "风险、成本", size: 8.5pt)
  txt(830, 548, "与威胁", size: 8.5pt)
  txt(830, 574, "（第5节）", size: 8.5pt)
})
