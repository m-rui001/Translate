// =====================================================================
// 图 5.8 —— 不确定性工程的“模型/流程/方法”三行 × 四阶段矩阵图
// 原图：figures/fig05-08.png（825×488）
// 说明：中间灰色人字带为流程四步；上行为模型，下行为方法。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 825
#let H = 488
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), size: 11.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 多行文字：按原图逐行实测的 (中心 x, 中心 y, 内容) 排布，行距约 27–34px
#let block(lines, size: 11.5pt) = {
  for (x, y, content) in lines {
    txt(x, y, content, size: size)
  }
}
#let bandcol = rgb("#d9d9d9")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列边界（原图仅 4 条竖线：x=51/218/405/596，无右边框）
  let xs = (51, 218, 405, 596)
  for x0 in xs {
    draw.line(P(x0, 9), P(x0, 142), stroke: st(1pt, black))
    draw.line(P(x0, 279), P(x0, 478), stroke: st(1pt, black))
  }

  // 中间流程人字带（y 142–279；外轮廓为右端带尖角的长条，内部用三道“>”形折线分列）
  let y0 = 142
  let y1 = 279
  let ym = (y0 + y1) / 2
  let band = ((50, y0), (786, y0), (813, ym), (786, y1), (50, y1))
  let bpts = ()
  for (px, py) in band { bpts.push(P(px, py)) }
  draw.line(..bpts, close: true, fill: bandcol, stroke: st(1pt, black))
  for x0 in (218, 405, 596) {
    draw.line(P(x0, y0), P(x0 + 27, ym), P(x0, y1), stroke: st(1pt, black))
  }

  // 行标签（竖排：整体逆时针旋转 90°，自下而上读）
  draw.content(P(22, 67), text(size: 12pt, rotate(-90deg, reflow: true)[模型]), anchor: "center", padding: 0pt)
  draw.content(P(22, 209), text(size: 12pt, rotate(-90deg, reflow: true)[流程]), anchor: "center", padding: 0pt)
  draw.content(P(22, 371), text(size: 12pt, rotate(-90deg, reflow: true)[方法]), anchor: "center", padding: 0pt)

  // 模型行文字
  block((
    (134, 30.5, [目标分析]), (88, 58.5, [模型]), (101.5, 93.5, [生命周期]), (88, 121.5, [模型]),
    (273, 66.5, [模型#h(8pt)的]), (270, 93, [技术]), (278, 121.5, [过程]),
    (496, 58, [敏感性矩阵]), (471, 93, [效应链]), (443, 121.5, [模型]),
    (654, 50.5, [风险模型]), (681.5, 85.5, [组合图]), (674, 121.5, [评分模型]),
  ))

  // 流程行文字
  block((
    (136.5, 183, [环境]), (133.5, 214.5, [与目标]), (133.5, 244.5, [分析]),
    (323.5, 183.5, [识别]), (324.5, 214, [不确定性与]), (323.5, 244.5, [原因]),
    (514, 183, [确定]), (515.5, 214, [不确定性]), (514, 243.5, [效应]),
    (705.5, 168.5, [评估]), (705.5, 198, [不确定性]), (709, 230, [与风险/]), (705.5, 260, [决策]),
  ))

  // 方法行文字
  block((
    (120.5, 305.5, [环境]), (100, 332.5, [分析]), (134, 367.5, [质量功能]), (117, 396, [展开]),
    (302, 305.5, [危险#h(19pt)分析]), (311, 340.5, [过程分析]), (269, 375.5, [故障树]), (267, 403.5, [分析]),
    (463.5, 305.5, [事件树]), (454, 332.5, [分析]), (475, 367.5, [蒙特#h(9pt)卡罗]),
    (463, 395.5, [模拟]), (462, 430, [敏感性]), (455, 458.5, [分析]),
    (693.5, 305.5, [失效模式#h(15pt)与]), (681.5, 332.5, [影响分析]), (665.5, 367.5, [风险分析]),
    (668.5, 403, [决策树]), (645, 430.5, [分析]),
  ))
})
