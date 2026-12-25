// 图 10.13　由逻辑回归与大语言模型组成的混合系统架构
// 逻辑回归给出 Top-K 候选，连同原始活动文本填入 Prompt，由 LLM 选出最终类别。
#set page(width: 15cm, height: 15cm * 703 / 1168, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1168
#let H = 703
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)
#let fs = 8.8pt

#let boxed(x1, y1, x2, y2, body, fill: white, rad: 0pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: 0.9pt + luma(25), radius: rad)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs, fill: luma(15), body))
}
#let arr(a, b) = draw.line(a, b, stroke: 1.0pt + luma(20), mark: (end: "stealth"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部：输入与逻辑回归模型
  boxed(18, 20, 235, 102, [逻辑回归\ 模型], rad: 10pt)
  boxed(370, 15, 600, 100, [输入文本\ （活动描述）])
  arr(P(370, 58), P(235, 58))

  // 左侧：Top-K 选择
  boxed(18, 165, 232, 252, [Top-K 选择], rad: 10pt)
  arr(P(128, 102), P(128, 165))

  // 候选选项列表
  boxed(228, 310, 382, 372, [选项 1])
  boxed(228, 398, 382, 460, [选项 2])
  boxed(228, 487, 382, 549, [选项 3])
  boxed(228, 632, 382, 694, [选项 K])
  // 竖排省略号
  for k in range(3) {
    draw.circle(P(307, 568 + k * 11), radius: 1.7 * u, fill: luma(20), stroke: none)
  }

  // 主干线：Top-K 向下再向右分支到各选项
  draw.line(P(146, 252), P(146, 663), stroke: 1.0pt + luma(20))
  arr(P(146, 341), P(228, 341))
  arr(P(146, 429), P(228, 429))
  arr(P(146, 518), P(228, 518))
  arr(P(146, 663), P(228, 663))

  // Prompt 大框与标题栏
  draw.rect(P(528, 290), P(893, 676), fill: white, stroke: 1.0pt + luma(25))
  draw.line(P(528, 352), P(893, 352), stroke: 1.0pt + luma(25))
  draw.content(P(710, 321), text(size: 10pt, fill: luma(25))[提示词])

  // Prompt 正文（等宽字体）
  draw.content(P(548, 376), anchor: "north-west", text(size: 7.2pt, fill: luma(25))[
    哪个 NACE 代码 \
    最适合活动 \
    “ACTIVITY”？
  ])
  for (i, row) in ((0, [选项 1]), (1, [选项 2]), (2, [选项 3])) {
    let y = 482 + i * 33
    draw.content(P(548, y), anchor: "west", text(size: 7.2pt)[(#(i + 1))])
    draw.rect(P(588, y - 12), P(714, y + 12), fill: rgb("#d9d9d9"), stroke: 0.8pt + luma(20))
    draw.content(P(651, y), text(size: 7.2pt)[#row])
  }
  draw.content(P(548, 568), anchor: "west", text(size: 7.2pt)[...])
  draw.content(P(548, 600), anchor: "west", text(size: 7.2pt)[(K)])
  draw.rect(P(588, 588), P(714, 612), fill: rgb("#d9d9d9"), stroke: 0.8pt + luma(20))
  draw.content(P(651, 600), text(size: 7.2pt)[选项 K])
  draw.content(P(548, 642), anchor: "west", text(size: 7.2pt)[答案：])

  // 活动文本与选项汇入 Prompt 的箭头
  arr(P(487, 100), P(487, 400))
  arr(P(487, 400), P(528, 400))
  arr(P(382, 341), P(425, 341))
  arr(P(425, 341), P(425, 458))
  arr(P(425, 458), P(528, 458))
  arr(P(382, 429), P(425, 429))
  arr(P(425, 429), P(425, 480))
  arr(P(425, 480), P(528, 480))
  arr(P(382, 518), P(425, 518))
  arr(P(425, 518), P(425, 502))
  arr(P(425, 502), P(528, 502))
  arr(P(382, 663), P(462, 663))
  arr(P(462, 663), P(462, 579))
  arr(P(462, 579), P(528, 579))

  // 右侧：LLM → Answer → Predicted Class
  boxed(955, 325, 1140, 398, [大语言模型 \ （LLM）], rad: 10pt)
  arr(P(893, 498), P(912, 498))
  arr(P(912, 498), P(912, 361))
  arr(P(912, 361), P(955, 361))

  boxed(955, 450, 1140, 545, [答案： #box(fill: rgb("#d9d9d9"), inset: 2pt)[(X)]], rad: 10pt)
  arr(P(1048, 398), P(1048, 450))

  boxed(955, 580, 1140, 660, [预测\ 类别])
  // 自答案 (X) 向下折向左，再指向 Predicted Class
  draw.line(P(1097, 533), P(1097, 560), stroke: 1.0pt + luma(20))
  draw.line(P(1097, 560), P(1048, 560), stroke: 1.0pt + luma(20))
  arr(P(1048, 560), P(1048, 580))
})
