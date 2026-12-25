// =====================================================================
// 图 22.8 —— 电力市场时间尺度与市场类型（衍生品→日前→日内→实时）
// 原图：fig_22_22_8.png（882×238 px）
// 说明：横向流程，四类市场以 ">" 相连，下方为各自时间尺度与功能；
//       第一列与其余列之间、第三列与第四列之间用竖直虚线分隔。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 882
#let H0 = 238
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 顶部两条横线（表头上下边界）
  draw.line(P(26, 14), P(860, 14), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(26, 52), P(860, 52), stroke: (paint: black, thickness: 1.2pt))

  // 四个市场表头与连接符
  txt(100, 34, "衍生品", size: 10.5pt)
  txt(185, 34, ">", size: 13pt, weight: "bold")
  txt(295, 34, "日前", size: 10.5pt)
  txt(410, 34, ">", size: 13pt, weight: "bold")
  txt(535, 34, "日内（欧盟）", size: 10.5pt)
  txt(622, 34, ">", size: 13pt, weight: "bold")
  txt(762, 26, "平衡（欧盟）/ ", size: 8.5pt, anchor: "center")
  txt(762, 43, "实时市场（美国）", size: 8.5pt, anchor: "center")

  // 两条竖直虚线分隔
  draw.line(P(190, 76), P(190, 230), stroke: (paint: rgb("#7F7F7F"), thickness: 0.9pt, dash: "dashed"))
  draw.line(P(628, 76), P(628, 230), stroke: (paint: rgb("#7F7F7F"), thickness: 0.9pt, dash: "dashed"))

  // 第一列：衍生品
  txt(100, 108, "中长期", size: 8pt)
  txt(100, 128, "（年/月/周）", size: 8pt)
  txt(100, 165, "预期满足", size: 8pt)
  txt(100, 185, "供应需求，", size: 8pt)
  txt(100, 205, "优化", size: 8pt)
  txt(100, 225, "生产手段", size: 8pt)

  // 第二列：日前市场
  txt(298, 108, "短期", size: 8pt)
  txt(298, 128, "（提前一天", size: 8pt)
  txt(298, 148, "交割前）", size: 8pt)
  txt(298, 185, "生产与消费", size: 8pt)
  txt(298, 205, "的平衡", size: 8pt)

  // 第三列：日内市场
  txt(540, 108, "超短期", size: 8pt)
  txt(540, 128, "（提前数小时", size: 8pt)
  txt(540, 148, "交割前）", size: 8pt)
  txt(540, 185, "生产与消费", size: 8pt)
  txt(540, 205, "的平衡", size: 8pt)

  // 第四列：平衡/实时市场
  txt(755, 108, "实时", size: 8pt)
  txt(755, 128, "（分钟）", size: 8pt)
  txt(755, 165, "系统安全", size: 8pt)
})
