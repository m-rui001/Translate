// =====================================================================
// 图 3.8  RLHF 两步流程：步骤 1 训练奖励模型；步骤 2 优化策略
// 原图：fig_3_8.png（1018×396 px）。上排 3 个虚线框，下排 5 个虚线框。
// 神经网络图标用节点 + 连线示意（输入 2 黑节点、隐藏 3 白节点、输出 1 节点）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1018
#let H = 396
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "zh")
#let green-bg = rgb("#d6ecd2")
#let red-bg = rgb("#f4c7c3")

// 小型神经网络示意（两输入、三隐藏、一输出）
#let net(cx, cy, s: 1) = {
  let inpts = ((cx - 26 * s, cy - 18 * s), (cx - 26 * s, cy + 18 * s))
  let hid = ((cx - 8 * s, cy - 28 * s), (cx - 8 * s, cy), (cx - 8 * s, cy + 28 * s))
  let out = ((cx + 24 * s, cy),)
  for a in inpts { for b in hid {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.45pt + luma(90))
  } }
  for a in hid { for b in out {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.45pt + luma(90))
  } }
  for a in inpts { draw.circle(P(a.at(0), a.at(1)), radius: 5.2 * s * u, fill: black, stroke: 0.5pt + black) }
  for a in hid { draw.circle(P(a.at(0), a.at(1)), radius: 5.2 * s * u, fill: white, stroke: 0.8pt + black) }
  for a in out { draw.circle(P(a.at(0), a.at(1)), radius: 5.2 * s * u, fill: white, stroke: 0.8pt + black) }
}

#canvas({
  draw.rect(P(0, 0), P(1018, 396), fill: white, stroke: none)
  let dbox(x1, y1, x2, y2) = draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 0.9pt, dash: "dashed"), radius: 6pt)
  // 上排 3 个框
  dbox(4, 4, 304, 152)
  dbox(320, 4, 620, 152)
  dbox(632, 4, 1014, 152)
  // 框 1 文字与绿色提示框
  draw.content(P(154, 16), text(size: 6.4pt)[采样一个提示及若干模型输出。], anchor: "center")
  draw.rect(P(80, 30), P(250, 92), fill: green-bg, stroke: 0.6pt + luma(150))
  draw.content(P(165, 48), text(size: 8pt)[向 6 岁小孩解释 RL], anchor: "center")
  draw.content(P(165, 68), text(size: 8pt)[], anchor: "center")
  draw.content(P(24, 108), text(size: 6.4pt)[In RL, ...], anchor: "west")
  draw.content(P(150, 108), text(size: 6.4pt)[With punishment....], anchor: "west")
  draw.content(P(24, 128), text(size: 6.4pt)[In ML, ...], anchor: "west")
  draw.content(P(150, 128), text(size: 6.4pt)[Using rewards,...,], anchor: "west")
  // 框 2 排序
  draw.content(P(470, 18), text(size: 6.4pt)[标注员将输出从最好到最差排序], anchor: "center")
  let chips = ((366, [D]), (426, [C]), (486, [A]), (546, [B]))
  for (x, t) in chips {
    draw.circle(P(x, 76), radius: 14 * u, fill: red-bg, stroke: 0.7pt + luma(100))
    draw.content(P(x, 76), text(size: 8pt, t), anchor: "center")
  }
  draw.content(P(396, 76), text(size: 10pt)[$>$], anchor: "center")
  draw.content(P(456, 76), text(size: 10pt)[$>$], anchor: "center")
  draw.content(P(516, 76), text(size: 10pt)[$>$], anchor: "center")
  // 框 3 奖励模型训练
  draw.content(P(820, 18), text(size: 6.4pt)[用这些数据训练奖励模型], anchor: "center")
  net(822, 74, s: 1)
  let chips2 = ((680, [D]), (740, [C]), (800, [A]), (860, [B]))
  for (x, t) in chips2 {
    draw.circle(P(x, 116), radius: 13 * u, fill: red-bg, stroke: 0.7pt + luma(100))
    draw.content(P(x, 116), text(size: 8.5pt, t), anchor: "center")
  }
  for (x, t) in ((708, [>]), (768, [>]), (828, [>])) {
    draw.content(P(x, 116), text(size: 8pt, t), anchor: "center")
  }
  // 步骤 2 标题
  draw.content(P(4, 176), text(size: 8.4pt, weight: "bold")[第 2 步：用任意 RL 算法针对奖励模型优化策略。], anchor: "west")
  // 下排 5 个框
  dbox(4, 192, 182, 388)
  dbox(194, 192, 386, 388)
  dbox(398, 192, 606, 388)
  dbox(616, 192, 824, 388)
  dbox(832, 192, 1014, 388)
  draw.content(P(93, 202), text(size: 6.4pt)[采样新提示], anchor: "center")
  draw.content(P(93, 216), text(size: 6.4pt)[（来自数据集）], anchor: "center")
  draw.rect(P(34, 244), P(152, 306), fill: green-bg, stroke: 0.6pt + luma(150))
  draw.content(P(93, 264), text(size: 8pt)[写一个故事], anchor: "center")
  draw.content(P(93, 284), text(size: 8pt)[关于猫。], anchor: "center")
  // 框 2 初始化策略
  draw.content(P(290, 200), text(size: 6.4pt)[策略由监督学习策略初始化], anchor: "center")
  draw.content(P(290, 213), text(size: 6.4pt)[], anchor: "center")
  net(286, 264, s: 1.15)
  draw.content(P(290, 318), text(size: 6.4pt)[e.g. PPO], anchor: "center")
  // 框 3 生成输出
  draw.content(P(502, 200), text(size: 6.4pt)[策略生成输出], anchor: "center")
  draw.rect(P(428, 260), P(576, 296), fill: red-bg, stroke: 0.6pt + luma(150))
  draw.content(P(502, 278), text(size: 6.4pt)[从前……], anchor: "center")
  // 框 4 奖励模型
  draw.content(P(720, 200), text(size: 6.4pt)[奖励模型计算奖励], anchor: "center")
  net(716, 266, s: 1.15)
  draw.content(P(720, 318), text(size: 6.4pt)[RM], anchor: "center")
  // 框 5 奖励
  draw.content(P(923, 200), text(size: 6.4pt)[RL 优化奖励], anchor: "center")
  draw.content(P(923, 286), text(size: 12pt)[$r_k$], anchor: "center")
  // 底部回环箭头：从框 5 底部返回框 2 底部
  draw.line(P(923, 390), P(923, 394), P(290, 394), P(290, 390), stroke: 1.1pt + black, mark: (end: ">", fill: black, scale: 0.5))
})
