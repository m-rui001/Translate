// =====================================================================
// 图 5.20 —— 制造系统自动化层级（层级 0～5）与系统功能演进
// 原图：figures/fig05-20.png（1000×636）
// 说明：顶部 6 列表头；虚线分列；右下方斜向灰阶带表示系统边界/功能复杂度上升，
//       边界曲线为语义近似示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 636
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 6.5pt, anchor: "center", fill: black, rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列边界
  let colx = (10, 176, 340, 504, 668, 832, 990)
  let cx(i) = (colx.at(i) + colx.at(i + 1)) / 2

  // ---------- 右下方斜向灰阶带（边界自左下上升）----------
  draw.line(
    P(160, 632), P(160, 600), P(400, 490), P(640, 330), P(800, 170), P(850, 96),
    P(990, 96), P(990, 632), close: true, fill: rgb("#b9b9b9"), stroke: none,
  )
  // 分带叠加：靠右越深
  draw.line(
    P(170, 632), P(420, 510), P(620, 400), P(780, 280), P(830, 180), P(860, 96),
    P(990, 96), P(990, 632), close: true, fill: rgb("#8f8f8f"), stroke: none,
  )
  draw.line(
    P(830, 96), P(990, 96), P(990, 632), P(700, 632), P(760, 480), P(800, 300), close: true,
    fill: rgb("#6f6f6f"), stroke: none,
  )
  // 顶部 6 列出界处留白中的浅灰过渡
  draw.line(P(668, 96), P(668, 632), P(790, 632), P(790, 180), P(674, 300), close: true,
    fill: rgb("#c9c9c9"), stroke: none)

  // ---------- 顶部表头 ----------
  let heads = (
    ([层级 0], [仅操作], [人员]), ([层级 1], [辅助], []), ([层级 2], [基本], [自动化]),
    ([层级 3], [高级], [自动化]), ([层级 4], [高], [自动化]), ([层级 5], [完全], [自动化]),
  )
  for i in range(6) {
    draw.rect(P(colx.at(i), 12), P(colx.at(i + 1), 96), fill: rgb("#9e9e9e"), stroke: st(0.7pt, rgb("#444444")))
    txt(cx(i), 28, heads.at(i).at(0), size: 8pt)
    if heads.at(i).at(1) != [] { txt(cx(i), 56, heads.at(i).at(1), size: 7pt) }
    if heads.at(i).at(2) != [] { txt(cx(i), 80, heads.at(i).at(2), size: 7pt) }
  }
  // 列分隔虚线
  for i in range(1, 6) {
    draw.line(P(colx.at(i), 96), P(colx.at(i), 632), stroke: (paint: black, thickness: 0.6pt, dash: (3pt, 2pt)))
  }

  // 左侧竖排“人员”
  txt(22, 360, [人员], size: 13pt, rot: 90deg)
  // 右上竖排“系统”
  txt(966, 142, [系统], size: 9pt, fill: white, rot: 90deg)

  // ---------- 各列下部：控制层级说明 ----------
  // 列 0
  txt(cx(0), 546, [开环], size: 7.5pt)
  txt(cx(0), 578, [机床  控制], size: 7.5pt)
  txt(cx(0), 606, [(驱动)], size: 7.5pt)
  // 列 1
  txt(cx(1), 540, [闭环], size: 7.5pt)
  txt(cx(1), 568, [机床], size: 7.5pt)
  txt(cx(1), 594, [控制], size: 7.5pt)
  txt(cx(1), 620, [(驱动)], size: 7.5pt)
  // 列 2
  txt(cx(2), 540, [闭环], size: 7.5pt)
  txt(cx(2), 570, [机床  与], size: 7.5pt)
  txt(cx(2), 604, [过程  控制], size: 7.5pt)
  // 列 3
  txt(cx(3), 540, [闭环], size: 7.5pt)
  txt(cx(3), 568, [机床  与], size: 7.5pt)
  txt(cx(3), 596, [过程  控制、], size: 7.5pt)
  txt(cx(3), 622, [质量控制], size: 7.5pt)
  // 列 4
  txt(cx(4), 540, [闭环], size: 7.5pt)
  txt(cx(4), 568, [机床  与], size: 7.5pt)
  txt(cx(4), 596, [过程  控制、], size: 7.5pt)
  txt(cx(4), 622, [质量控制], size: 7.5pt)
  // 列 5
  txt(cx(5), 534, [学习  闭环], size: 7.5pt, fill: white)
  txt(cx(5), 562, [机床  与], size: 7.5pt, fill: white)
  txt(cx(5), 590, [过程  控制、], size: 7.5pt, fill: white)
  txt(cx(5), 618, [质量控制], size: 7.5pt, fill: white)

  // ---------- 各列中部：过程参数/产品性能闭环 ----------
  // 列 2 中部
  for (yy, s) in ((392, [闭环]), (416, [控制 的]), (440, [过程]), (464, [参数]), (488, [(如力、]), (512, [润滑等)])) {
    txt(cx(2), yy, s, size: 7.5pt)
  }
  // 列 3 中部
  for (yy, s) in ((334, [闭环]), (358, [控制  所选]), (382, [产品]), (406, [性能]), (430, [+]), (454, [确定  的]), (478, [系统]), (502, [边界])) {
    txt(cx(3), yy, s, size: 7.5pt)
  }
  // 列 4 中部
  for (yy, s) in ((240, [闭环]), (264, [控制  所有]), (288, [相关产品]), (312, [性能]), (336, [消除  的]), (360, [定义的 误差]), (384, [模式]), (408, [+]), (432, [确定  的]), (456, [系统]), (480, [边界])) {
    txt(cx(4), yy, s, size: 7.5pt)
  }
  // 列 5 中部（白字）
  for (yy, s) in ((188, [闭环]), (212, [控制  所有]), (236, [相关产品]), (260, [性能  /]), (284, [消除  的]), (308, [定义的  与  未]), (332, [定义的 误差]), (356, [模式]), (380, [+]), (404, [扩展  的]), (428, [系统]), (452, [边界])) {
    txt(cx(5), yy, s, size: 7.5pt, fill: white)
  }
})
