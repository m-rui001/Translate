// =====================================================================
// 图 1.2  元学习的两类方法：支持模型选择 / 支持模型训练
// 原图：fig_1_2.png（728×415 px）。CeTZ 按原图像素坐标重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.5
#let u = W / 728
#let H = 415
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")

// 通用方框 + 文字
#let box(x1, y1, x2, y2, body, size: 10pt, weight: "regular") = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 0.8pt + black)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: size, weight: weight, body), anchor: "center")
}
// 箭头翼线（y 向下，用 P 翻转）
#let arrow(x1, y1, x2, y2, col: black) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: 0.9pt + col)
  let ang = calc.atan2(y1 - y2, x2 - x1)
  let a = 0.42
  let l = 12
  draw.line(P(x2, y2), P(x2 - l * calc.cos(ang - a), y2 - l * calc.sin(ang - a) * -1 * -1), stroke: 0.9pt + col)
}

#canvas({
  draw.rect(P(0, 0), P(728, 415), fill: white, stroke: none)
  // 顶部：Meta Learning 主框
  box(268, 28, 470, 100, [], size: 10pt)
  draw.content(P(369, 50), text(size: 11.5pt, weight: "bold")[元学习], anchor: "center")
  draw.content(P(369, 78), text(size: 7.6pt, style: "italic")[利用相关信息], anchor: "center")
  draw.content(P(369, 92), text(size: 7.6pt, style: "italic")[相关任务], anchor: "center")
  // 两条分支箭头
  let br(x1, y1, x2, y2, label, rot) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: 0.9pt + black)
    // 箭头头部（指向下方目标框）
    draw.line(P(x2, y2), P(x2 + 10, y2 - 8), stroke: 0.9pt + black)
    draw.line(P(x2, y2), P(x2 - 2, y2 - 10), stroke: 0.9pt + black)
    draw.content(P((x1 + x2) / 2 + label.dx, (y1 + y2) / 2 + label.dy), text(size: 10pt, rotate(rot)[#label.t]), anchor: "center")
  }
  draw.line(P(365, 102), P(168, 196), stroke: 0.9pt + black)
  draw.line(P(168, 196), P(180, 191), stroke: 0.9pt + black)
  draw.line(P(168, 196), P(178, 202), stroke: 0.9pt + black)
  draw.content(P(250, 145), text(size: 10pt, rotate(30deg)[搜索架构]), anchor: "center")
  draw.line(P(372, 102), P(565, 196), stroke: 0.9pt + black)
  draw.line(P(565, 196), P(553, 191), stroke: 0.9pt + black)
  draw.line(P(565, 196), P(555, 202), stroke: 0.9pt + black)
  draw.content(P(482, 145), text(size: 10pt, rotate(-30deg)[固定架构]), anchor: "center")
  // 左下框：Search Architecture 列表
  draw.rect(P(60, 204), P(272, 350), fill: white, stroke: 0.8pt + black)
  let item(x, y) = {
    draw.circle(P(x, y - 4), radius: 1.8 * u, fill: black, stroke: none)
  }
  item(78, 238)
  draw.content(P(92, 252), text(size: 9.4pt)[Architecture], anchor: "west")
  draw.content(P(92, 266), text(size: 9.4pt)[recommendation], anchor: "west")
  draw.circle(P(78, 286), radius: 1.8 * u, fill: black, stroke: none)
  draw.content(P(92, 290), text(size: 9.4pt)[热启动], anchor: "west")
  draw.content(P(92, 304), text(size: 9.4pt)[AutoML / NAS], anchor: "west")
  // 右下框：Fix Architecture 列表
  draw.rect(P(455, 204), P(668, 350), fill: white, stroke: 0.8pt + black)
  let itemr(x, y, t) = {
    draw.circle(P(x, y - 4), radius: 1.8 * u, fill: black, stroke: none)
    draw.content(P(x + 14, y), text(size: 9.4pt, t), anchor: "west")
  }
  itemr(473, 240, [迁移学习])
  itemr(473, 268, [少样本学习])
  itemr(473, 296, [])
  draw.content(P(501, 296), text(size: 9.4pt, style: "italic")["学会学习"], anchor: "west")
  // 底部说明
  draw.content(P(166, 382), text(size: 10.5pt, style: "italic")[改进模型选择], anchor: "center")
  draw.content(P(562, 382), text(size: 10.5pt, style: "italic")[改进模型训练], anchor: "center")
})
